#Requires -Version 5.1
<#
  NEW PC (or repair) -> sets everything up from this repo:
    1. ~/.claude rules: global CLAUDE.md, settings.json, auto-push script + config, scheduled-task prompts
    2. Claude memory for R:\PersonalProject, R:\R&D, R:\beyond_monetary
    3. clones every own project from projects/repos.json into R:\PersonalProject (missing ones only),
       recreates the worktrees (MoneyControl-lab, codexarix-main, ...), turns on the repos' git hooks
       (.githooks -> local-tests) and makes git push as RVarlekar through gh
    4. local-only project files (MoneyControl-lab CLAUDE.local.md + .claude/settings.local.json)
    5. the Windows scheduled tasks (4 PM auto-push, 15:50 session sync, lab day shift, TradingBrain)
  Existing files that differ are backed up first to ~/.claude/backups/claude-setup-<time>/.
  Nothing is deleted and nothing is pushed.

  Before: install Git, GitHub CLI (gh auth login as RVarlekar), Python, Node; R: drive present.
  Usage:  install.ps1 [-DryRun] [-SkipClone] [-SkipTasks]
#>
param(
    [switch]$DryRun,
    [switch]$SkipClone,
    [switch]$SkipTasks,
    [string]$ClaudeHome = (Join-Path $env:USERPROFILE '.claude')
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandArgumentPassing = 'Legacy'   # same native-argument rules on PowerShell 7 as on 5.1
$Repo = $PSScriptRoot
$m = Get-Content (Join-Path $Repo 'manifest.json') -Raw | ConvertFrom-Json
$utf8 = New-Object System.Text.UTF8Encoding($false)
$userProfile = $env:USERPROFILE.TrimEnd('\')
$backupDir = Join-Path $ClaudeHome ('backups\claude-setup-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
$root = $m.roots[0]

function Write-Step([string]$s) { Write-Host "`n== $s" -ForegroundColor Cyan }
function Write-Do([string]$s) { Write-Host ($(if ($DryRun) { '[dry] ' } else { '' }) + $s) }

function ConvertFrom-Portable([string]$t) {
    $t = $t.Replace('{{USERPROFILE_JSON}}', $userProfile.Replace('\', '\\'))
    $t = $t.Replace('{{USERPROFILE_FWD}}', $userProfile.Replace('\', '/'))
    return $t.Replace('{{USERPROFILE}}', $userProfile)
}

# copy one repo file to its place on this PC; back up a different existing file first
function Install-File([string]$src, [string]$dest) {
    $text = ConvertFrom-Portable ([IO.File]::ReadAllText($src))
    if (Test-Path $dest) {
        if ([IO.File]::ReadAllText($dest) -ceq $text) { return }
        $rel = ($dest -replace '^[A-Za-z]:\\', '') -replace '[\\/:]', '_'
        Write-Do "backup   $dest"
        if (-not $DryRun) { New-Item -ItemType Directory -Force $backupDir | Out-Null; Copy-Item $dest (Join-Path $backupDir $rel) }
    }
    Write-Do "write    $dest"
    if (-not $DryRun) { New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null; [IO.File]::WriteAllText($dest, $text, $utf8) }
}

# ---- 0. tools
Write-Step 'Tools'
foreach ($tool in 'git', 'gh', 'python', 'node') {
    $c = Get-Command $tool -ErrorAction SilentlyContinue
    if ($c) { Write-Host "ok       $tool ($($c.Source))" } else { Write-Warning "$tool not found - install it (needed by the projects)" }
}
$haveGh = [bool](Get-Command gh -ErrorAction SilentlyContinue)
if ($haveGh) {
    & gh auth token --user $m.githubUser *> $null
    if ($LASTEXITCODE -ne 0) { Write-Warning "gh has no login for $($m.githubUser): run  gh auth login  (as $($m.githubUser)), then run this again"; $haveGh = $false }
}

# ---- 1 + 2. ~/.claude files and memory
Write-Step 'Claude rules (~/.claude)'
foreach ($rel in $m.homeFiles) {
    $src = Join-Path $Repo "home\$rel"
    if (-not (Test-Path $src)) { continue }
    $dest = Join-Path $ClaudeHome $rel
    $strip = @($m.stripJsonKeys.$rel)
    if ($strip.Count -and $strip[0] -and (Test-Path $dest)) {
        # keep this PC's private notes that sync.ps1 left out of the repo copy
        $repoJson = Get-Content $src -Raw | ConvertFrom-Json
        $local = Get-Content $dest -Raw | ConvertFrom-Json
        foreach ($pat in $strip) {
            $local.PSObject.Properties | Where-Object { $_.Name -like $pat } |
                ForEach-Object { $repoJson | Add-Member -NotePropertyName $_.Name -NotePropertyValue $_.Value -Force }
        }
        $tmp = [IO.Path]::GetTempFileName()
        [IO.File]::WriteAllText($tmp, (($repoJson | ConvertTo-Json -Depth 10) + "`n"), $utf8)
        if ((ConvertTo-Json -InputObject $local -Depth 10 -Compress) -eq (ConvertTo-Json -InputObject (ConvertFrom-Json ([IO.File]::ReadAllText($tmp)))  -Depth 10 -Compress)) { Remove-Item $tmp; continue }
        Install-File $tmp $dest; Remove-Item $tmp; continue
    }
    Install-File $src $dest
}
Write-Step 'Claude memory'
foreach ($key in $m.memoryProjects) {
    $dir = Join-Path $Repo "memory\$key"
    if (-not (Test-Path $dir)) { continue }
    foreach ($f in Get-ChildItem $dir -File) { Install-File $f.FullName (Join-Path $ClaudeHome "projects\$key\memory\$($f.Name)") }
}

# ---- 3. projects
Write-Step "Projects in $root"
$repos = @((Get-Content (Join-Path $Repo 'projects\repos.json') -Raw | ConvertFrom-Json) | ForEach-Object { $_ })   # unroll: PS 5.1 returns the array as one item
if (-not (Test-Path $root)) { Write-Do "mkdir    $root"; if (-not $DryRun) { New-Item -ItemType Directory -Force $root | Out-Null } }
# no double quotes inside: Windows PowerShell does not pass them to git intact
$helper = '!f(){ test $1 = get && echo username=' + $m.githubUser + ' && echo password=$(gh auth token --user ' + $m.githubUser + '); }; f'
# main clones first, then the worktrees that hang off them
foreach ($r in @($repos | Where-Object { -not $_.worktreeOf }) + @($repos | Where-Object { $_.worktreeOf })) {
    $path = Join-Path $root $r.folder
    if (-not (Test-Path $path)) {
        if ($SkipClone) { Write-Host "missing  $($r.folder) (skipped: -SkipClone)"; continue }
        if ($r.worktreeOf) {
            $main = Join-Path $root $r.worktreeOf
            if (-not (Test-Path $main) -or -not $r.branch) { Write-Warning "cannot add worktree $($r.folder): $($r.worktreeOf) missing or no branch"; continue }
            Write-Do "worktree $($r.folder)  ($($r.worktreeOf) @ $($r.branch))"
            if (-not $DryRun) {
                & git -C $main fetch -q origin
                & git -C $main worktree add $path $r.branch
                if ($LASTEXITCODE -ne 0) { Write-Warning "worktree add failed for $($r.folder) (branch $($r.branch) may be gone)"; continue }
            }
        } else {
            Write-Do "clone    $($r.url) -> $($r.folder)"
            if (-not $DryRun) {
                $ba = @(); if ($r.branch) { $ba = @('-b', $r.branch) }
                & git clone @ba $r.url $path
                if ($LASTEXITCODE -ne 0) { Write-Warning "clone failed: $($r.url)"; continue }
            }
        }
    }
    if ($DryRun -and -not (Test-Path $path)) { continue }
    # repo-local settings that git does not carry: test hooks and the push account
    if ((Test-Path (Join-Path $path '.githooks')) -and -not $r.worktreeOf) {
        $cur = (& git -C $path config --local core.hooksPath 2>$null)
        if ($cur -ne '.githooks') { Write-Do "hooks    $($r.folder): core.hooksPath=.githooks"; if (-not $DryRun) { & git -C $path config core.hooksPath .githooks } }
    }
    if ($haveGh -and -not $r.worktreeOf) {
        $cur = @(& git -C $path config --local --get-all credential.https://github.com.helper 2>$null)
        if ($cur -notcontains $helper) {
            Write-Do "push-as  $($r.folder): $($m.githubUser) via gh"
            if (-not $DryRun) {
                # an empty first entry drops the global helper (which would push as the other account)
                & git -C $path config --local --replace-all credential.https://github.com.helper '""'
                & git -C $path config --local --add credential.https://github.com.helper $helper
            }
        }
    }
}

# ---- 4. local-only project files
Write-Step 'Local-only project files'
foreach ($p in $m.projectLocalFiles.PSObject.Properties) {
    $proj = Join-Path $root $p.Name
    if (-not (Test-Path $proj)) { Write-Warning "$($p.Name) not on this PC - its local files are skipped"; continue }
    foreach ($rel in $p.Value) {
        $src = Join-Path $Repo "projects\$($p.Name)\$rel"
        if (Test-Path $src) { Install-File $src (Join-Path $proj $rel) }
    }
}

# ---- 5. Windows scheduled tasks
Write-Step 'Windows scheduled tasks'
if ($SkipTasks) { Write-Host 'skipped (-SkipTasks)' }
else {
    $sid = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $who = [Security.Principal.WindowsIdentity]::GetCurrent().Name
    foreach ($f in Get-ChildItem (Join-Path $Repo 'windows-tasks') -Filter *.xml) {
        $name = $f.BaseName
        $xml = (ConvertFrom-Portable ([IO.File]::ReadAllText($f.FullName))).Replace('{{USER_SID}}', $sid).Replace('{{USER}}', $who)
        $doc = [xml]$xml
        foreach ($a in $doc.Task.Actions.Exec) {
            if ($a.Command -match '^[A-Za-z]:\\' -and -not (Test-Path $a.Command)) {
                Write-Warning "$name runs $($a.Command), which is not on this PC: fix the path in Task Scheduler after installing it"
            }
        }
        Write-Do "task     $name"
        if (-not $DryRun) { Register-ScheduledTask -TaskName $name -Xml $xml -Force | Out-Null }
    }
}

Write-Host "`nDone." -ForegroundColor Green
if (Test-Path $backupDir) { Write-Host "Replaced files were backed up to $backupDir" }
Write-Host 'Next: per project, follow its README (Python venv, npm ci, .env from the owner - never from git).'
