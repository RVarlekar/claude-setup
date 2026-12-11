#Requires -Version 5.1
<#
  THIS PC -> repo. Copies the Claude rules, memory and helper files listed in manifest.json
  into this repo, exports the listed Windows scheduled tasks, and writes projects/repos.json
  (which projects/worktrees exist under R:\PersonalProject, so install.ps1 can clone them).

  Runs automatically at the start of the daily 16:00 auto-push (config.json -> setupSync),
  which then commits and pushes this repo like every other project. Safe to run by hand.

  The user's home folder is stored as {{USERPROFILE}} so the files work for any Windows user name.
  A file that looks like it holds a secret is NOT copied and the script exits 1.
  Usage:  sync.ps1 [-ClaudeHome <path>]
#>
param([string]$ClaudeHome = (Join-Path $env:USERPROFILE '.claude'))

$ErrorActionPreference = 'Stop'
$Repo = $PSScriptRoot
$m = Get-Content (Join-Path $Repo 'manifest.json') -Raw | ConvertFrom-Json
$utf8 = New-Object System.Text.UTF8Encoding($false)
$SecretRegex = '-----BEGIN [A-Z ]*PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{20,}|sk-ant-[A-Za-z0-9_-]{20,}|sk-[A-Za-z0-9]{32,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{35}|"accessToken"|"refreshToken"'
$script:Failed = $false
$script:Changed = 0

$userProfile = $env:USERPROFILE.TrimEnd('\')
function ConvertTo-Portable([string]$t) {
    $t = $t.Replace($userProfile.Replace('\', '\\'), '{{USERPROFILE_JSON}}')
    $t = $t.Replace($userProfile.Replace('\', '/'), '{{USERPROFILE_FWD}}')
    return $t.Replace($userProfile, '{{USERPROFILE}}')
}

function Save-Text([string]$text, [string]$dest, [string]$label) {
    if ($text -match $SecretRegex) { Write-Warning "SKIPPED (looks like a secret): $label"; $script:Failed = $true; return }
    New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
    if ((Test-Path $dest) -and ([IO.File]::ReadAllText($dest) -ceq $text)) { return }
    [IO.File]::WriteAllText($dest, $text, $utf8); $script:Changed++
    Write-Host "updated  $label"
}

function Copy-Portable([string]$src, [string]$dest, [string]$label) {
    if (-not (Test-Path $src)) { Write-Warning "missing on this PC: $src"; return }
    Save-Text (ConvertTo-Portable ([IO.File]::ReadAllText($src))) $dest $label
}

# 1. files under ~/.claude
foreach ($rel in $m.homeFiles) {
    $src = Join-Path $ClaudeHome $rel
    $strip = @($m.stripJsonKeys.$rel)
    if ($strip.Count -and $strip[0] -and (Test-Path $src)) {
        # private notes inside a JSON file (e.g. which folder holds a password) stay on this PC
        $j = Get-Content $src -Raw | ConvertFrom-Json
        foreach ($pat in $strip) { $j.PSObject.Properties | Where-Object { $_.Name -like $pat } | ForEach-Object { $j.PSObject.Properties.Remove($_.Name) } }
        Save-Text (ConvertTo-Portable (($j | ConvertTo-Json -Depth 10) + "`n")) (Join-Path $Repo "home\$rel") "home/$rel"
        continue
    }
    Copy-Portable $src (Join-Path $Repo "home\$rel") "home/$rel"
}

# 2. memory folders (mirrored: a memory deleted on this PC is deleted here too)
foreach ($key in $m.memoryProjects) {
    $src = Join-Path $ClaudeHome "projects\$key\memory"
    $dst = Join-Path $Repo "memory\$key"
    if (-not (Test-Path $src)) { Write-Warning "missing on this PC: $src"; continue }
    $names = @()
    foreach ($f in Get-ChildItem $src -File -Filter *.md) {
        $names += $f.Name
        Copy-Portable $f.FullName (Join-Path $dst $f.Name) "memory/$key/$($f.Name)"
    }
    if (Test-Path $dst) {
        Get-ChildItem $dst -File | Where-Object { $names -notcontains $_.Name } |
            ForEach-Object { Remove-Item $_.FullName; $script:Changed++; Write-Host "removed  memory/$key/$($_.Name)" }
    }
}

# 3. Windows scheduled tasks (user SID and author become placeholders)
foreach ($t in $m.windowsTasks) {
    $task = Get-ScheduledTask -TaskName $t -ErrorAction SilentlyContinue
    if (-not $task) { Write-Warning "task not found: $t"; continue }
    $xml = Export-ScheduledTask -TaskName $t -TaskPath $task.TaskPath
    $xml = $xml -replace '<UserId>S-1-5-[0-9-]+</UserId>', '<UserId>{{USER_SID}}</UserId>'
    $xml = $xml -replace '<Author>[^<]*</Author>', '<Author>{{USER}}</Author>'
    $xml = $xml -replace '<UserId>[^<]*\\[^<]*</UserId>', '<UserId>{{USER}}</UserId>'   # DOMAIN\user in logon triggers
    $xml = $xml -replace '<Date>[^<]*</Date>', ''
    Save-Text (ConvertTo-Portable $xml) (Join-Path $Repo "windows-tasks\$t.xml") "windows-tasks/$t.xml"
}

# 4. local-only files inside projects (ignored by their own repo)
foreach ($p in $m.projectLocalFiles.PSObject.Properties) {
    foreach ($rel in $p.Value) {
        $root = $m.roots[0]
        Copy-Portable (Join-Path $root "$($p.Name)\$rel") (Join-Path $Repo "projects\$($p.Name)\$rel") "projects/$($p.Name)/$rel"
    }
}

# 5. projects/repos.json: own GitHub projects and worktrees, for install.ps1
$exclude = @()
$apCfg = Join-Path $ClaudeHome 'auto-push\config.json'
if (Test-Path $apCfg) { $exclude = @((Get-Content $apCfg -Raw | ConvertFrom-Json).exclude) }
$repos = @()
foreach ($root in $m.roots) {
    foreach ($d in Get-ChildItem $root -Directory -Force | Sort-Object Name) {
        if ($exclude -contains $d.Name) { continue }
        if (-not (Test-Path (Join-Path $d.FullName '.git'))) { continue }
        $url = (& git -C $d.FullName remote get-url origin 2>$null | Select-Object -First 1)
        if ($url -notmatch "github\.com[:/]$($m.githubUser)/(?<r>[^/\s]+?)(\.git)?/?$") { continue }
        $branch = (& git -C $d.FullName symbolic-ref --short -q HEAD 2>$null | Select-Object -First 1)
        $common = (& git -C $d.FullName rev-parse --path-format=absolute --git-common-dir 2>$null | Select-Object -First 1)
        $mainDir = Split-Path ($common -replace '/', '\')
        $entry = [ordered]@{
            folder = $d.Name
            url    = "https://github.com/$($m.githubUser)/$($Matches.r).git"
            branch = $branch
        }
        if ((Test-Path (Join-Path $d.FullName '.git') -PathType Leaf) -and ($mainDir -ine $d.FullName)) {
            $entry.worktreeOf = Split-Path $mainDir -Leaf
        }
        $repos += [pscustomobject]$entry
    }
}
Save-Text ((ConvertTo-Json -InputObject @($repos) -Depth 3) + "`n") (Join-Path $Repo 'projects\repos.json') 'projects/repos.json'

Write-Host ("sync done: {0} file(s) changed" -f $script:Changed)
if ($script:Failed) { exit 1 }
