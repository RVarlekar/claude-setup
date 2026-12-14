# local-ci.ps1 - runs a repository's checks on this PC for every open pull request, each in its own clean
# git worktree, and posts the result to GitHub as a commit status. No GitHub Actions minutes are used.
#
#   powershell -File local-ci.ps1 -RepoPath <main checkout> [-GhUser <account>] [-Context local-ci]
#                                 [-CheckScript scripts\check.ps1] [-WorkRoot D:\local-ci] [-DryRun] [-Pr 12]
#
# One pass: list open, non-draft PRs -> skip heads that already have this status context -> for each head:
#   post "pending" -> fetch head -> git worktree add (detached) -> link warm caches -> run the check script
#   -> post success/failure with the duration -> remove the worktree.
# The main checkout is the cache: its .venv is linked into the worktree, and frontend\node_modules too when
# package-lock.json is identical. Nothing from the main checkout is changed. .env is never copied: the checks
# run without secrets.
param(
  [Parameter(Mandatory = $true)][string]$RepoPath,
  [string]$GhUser = "",
  [string]$Context = "local-ci",
  [string]$CheckScript = "scripts\check.ps1",
  # run before the check script, inside the worktree (cmd syntax). A fresh worktree has no build output, so
  # tests that serve the built frontend need it built first, the same order as the GitHub workflow.
  [string]$BeforeCheck = "if exist frontend\package.json (cd frontend && npm run build)",
  [string]$WorkRoot = "D:\local-ci",
  [int]$TimeoutMinutes = 45,   # the MoneyControl suite alone is ~17 min (Dec 2026)
  [int]$Pr = 0,
  [switch]$DryRun,
  [switch]$Force   # run again even if this head already has a result
)
$ErrorActionPreference = "Continue"   # native tools write progress to stderr
if ($GhUser) { $env:GH_TOKEN = (gh auth token --user $GhUser).Trim() }
$RepoPath = (Resolve-Path $RepoPath).Path
$repo = (git -C $RepoPath remote get-url origin) -replace '^.*github\.com[/:]', '' -replace '\.git$', ''
if ($WorkRoot -match " ") { throw "WorkRoot must not contain spaces" }
$wtRoot = Join-Path $WorkRoot "wt"; $logRoot = Join-Path $WorkRoot "logs"
New-Item -ItemType Directory -Force -Path $wtRoot, $logRoot | Out-Null
$lock = Join-Path $WorkRoot "run.lock"
if (Test-Path $lock) {
  $age = (Get-Date) - (Get-Item $lock).LastWriteTime
  $owner = (Get-Content $lock -ErrorAction SilentlyContinue | Select-Object -First 1) -as [int]
  $alive = $owner -and (Get-Process -Id $owner -ErrorAction SilentlyContinue)
  if ($alive -and $age.TotalMinutes -lt ($TimeoutMinutes * 4)) { Write-Host "Another run is active (PID $owner, lock $([int]$age.TotalMinutes) min old). Exiting."; exit 0 }
}
Set-Content $lock $PID

# Stop a process and everything it started. Process.Kill() alone leaves pytest running as an orphan, which
# keeps the worktree's files locked and slows down the next PR's run.
function Stop-Tree($procId) { cmd /c "taskkill /T /F /PID $procId" 2>&1 | Out-Null }
# The checks run with unbuffered Python output (so a hang still leaves a readable log) and pytest's built-in
# faulthandler: a test running longer than 5 minutes gets its stack written to the .err log.
$env:PYTHONUNBUFFERED = "1"
$env:PYTEST_ADDOPTS = "-o faulthandler_timeout=300 --durations=15"

function Write-Log($msg) { $line = "$(Get-Date -Format s)  $msg"; Write-Host $line; Add-Content (Join-Path $logRoot "local-ci.log") $line }
function Set-Status($sha, $state, $desc) {
  if ($DryRun) { Write-Log "  [dry-run] status $Context=$state on $($sha.Substring(0,7)): $desc"; return }
  if ($desc.Length -gt 140) { $desc = $desc.Substring(0, 140) }
  gh api "repos/$repo/statuses/$sha" -f state=$state -f context=$Context -f description=$desc | Out-Null
  Write-Log "  status $Context=$state on $($sha.Substring(0,7)): $desc"
}
function Get-FileHashOrNone($p) { if (Test-Path $p) { (Get-FileHash $p -Algorithm SHA256).Hash } else { "none" } }

# Remove a CI worktree folder. The cache links are unlinked first, so removal never reaches the main checkout's
# .venv or node_modules. A folder git no longer knows (half deleted by an earlier run) is deleted directly, but
# only when no link of any kind is left inside it. Returns $true when the folder is gone.
function Remove-Worktree($d) {
  if (-not (Test-Path $d)) { return $true }
  foreach ($j in @((Join-Path $d ".venv"), (Join-Path $d "frontend\node_modules"))) {
    if ((Test-Path $j) -and ((Get-Item $j -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) { cmd /c rmdir "$j" | Out-Null }
  }
  git -C $RepoPath worktree remove --force $d 2>&1 | Out-Null
  if (Test-Path $d) {
    $links = cmd /c "dir /s /b /aL `"$d`" 2>nul"   # /aL lists links without following them
    if ($links) { Write-Log "  $d still holds a link ($(@($links)[0])): not deleted"; return $false }
    cmd /c "rd /s /q `"$d`" 2>nul" | Out-Null
  }
  git -C $RepoPath worktree prune 2>&1 | Out-Null
  return -not (Test-Path $d)
}

try {
  # worktrees left behind by a crashed or killed run (this run holds the lock, so none of them is ours)
  Get-ChildItem $wtRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    if (Remove-Worktree $_.FullName) { Write-Log "stale worktree $($_.Name) removed" }
    else { Write-Log "stale worktree $($_.Name) could not be removed (files still in use?)" }
  }

  $prs = gh pr list -R $repo --state open --json number,headRefOid,isDraft,title | ConvertFrom-Json
  if ($Pr) { $prs = @($prs | Where-Object { $_.number -eq $Pr }) }
  Write-Log "repo ${repo}: $(@($prs).Count) open PR(s) to look at"
  foreach ($p in $prs) {
    $sha = $p.headRefOid; $n = $p.number
    if ($p.isDraft) { Write-Log "PR ${n}: draft, skipped"; continue }
    $existing = (gh api "repos/$repo/commits/$sha/statuses" | ConvertFrom-Json | ForEach-Object { $_ } | Where-Object { $_.context -eq $Context } | Select-Object -First 1).state
    if (-not $Force -and $existing -in @("success", "failure", "error")) { Write-Log "PR ${n} $($sha.Substring(0,7)): already $existing, skipped"; continue }

    $dir = Join-Path $wtRoot "pr-$n-$($sha.Substring(0,7))"
    $log = Join-Path $logRoot "pr-$n-$($sha.Substring(0,7)).log"
    Write-Log "PR ${n} $($sha.Substring(0,7)): $($p.title)"
    Set-Status $sha "pending" "running on the local machine"
    $start = Get-Date
    try {
      git -C $RepoPath fetch --quiet origin "pull/$n/head" 2>&1 | Out-Null
      if (-not (Remove-Worktree $dir)) { throw "an old folder for this head could not be removed (files in use?)" }
      git -C $RepoPath worktree add --detach $dir $sha 2>&1 | Out-Null
      if (-not (Test-Path $dir) -or (git -C $dir rev-parse HEAD 2>$null) -ne $sha) { throw "worktree was not created" }

      # warm caches from the main checkout (read-only use)
      $venv = Join-Path $RepoPath ".venv"
      if (Test-Path $venv) { cmd /c mklink /J (Join-Path $dir ".venv") $venv | Out-Null }
      $mainNm = Join-Path $RepoPath "frontend\node_modules"
      if ((Test-Path $mainNm) -and ((Get-FileHashOrNone (Join-Path $RepoPath "frontend\package-lock.json")) -eq (Get-FileHashOrNone (Join-Path $dir "frontend\package-lock.json")))) {
        cmd /c mklink /J (Join-Path $dir "frontend\node_modules") $mainNm | Out-Null
        $cache = "warm cache"
      } else { $cache = "fresh npm ci" }

      if ($cache -eq "fresh npm ci" -and (Test-Path (Join-Path $dir "frontend\package.json"))) {
        cmd /c "cd /d $dir\frontend && npm ci" *> "$log.setup" ; if ($LASTEXITCODE -ne 0) { throw "npm ci failed" }
      }
      if ($BeforeCheck) {
        cmd /c "cd /d $dir && $BeforeCheck" *> "$log.before"
        if ($LASTEXITCODE -ne 0) { throw "before-check step failed (see $log.before)" }
      }
      $script = Join-Path $dir $CheckScript
      if (-not (Test-Path $script)) { throw "check script $CheckScript not found in this commit" }
      $proc = Start-Process powershell -ArgumentList @("-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "`"$script`"") `
        -WorkingDirectory $dir -RedirectStandardOutput $log -RedirectStandardError "$log.err" -PassThru -WindowStyle Hidden
      $null = $proc.Handle   # PowerShell 5.1: without the cached handle, ExitCode stays empty after a timed wait
      if (-not $proc.WaitForExit($TimeoutMinutes * 60 * 1000)) {
        Stop-Tree $proc.Id
        $last = (Get-Content $log -Tail 1 -ErrorAction SilentlyContinue)
        throw "timed out after $TimeoutMinutes min$(if ($last) { ", last output: $last" })"
      }
      $proc.WaitForExit()
      $code = $proc.ExitCode
      if ($null -eq $code) { throw "could not read the check script exit code" }
      $mins = [math]::Round(((Get-Date) - $start).TotalMinutes, 1)
      $summary = (Get-Content $log -Tail 1)
      if ($code -eq 0) { Set-Status $sha "success" "passed in $mins min ($cache)" }
      else { Set-Status $sha "failure" "failed in $mins min: $summary" }
    } catch {
      Set-Status $sha "error" "local CI error: $($_.Exception.Message)"
    } finally {
      if ($proc -and -not $proc.HasExited) { Stop-Tree $proc.Id }
      $proc = $null
      if (-not (Remove-Worktree $dir)) { Write-Log "  worktree $dir could not be removed; the next pass retries" }
    }
  }
} finally { Remove-Item $lock -ErrorAction SilentlyContinue }
