# Copies reviewed skill folders from GitHub, each pinned to the reviewed commit.
# Default: 5 small skills (few tokens). Heavier ones only with -Extra:
#   archify, ui-ux-pro-max, writing-for-agents
# No plugins, hooks or settings changes. An existing skill folder is skipped, never overwritten.
param(
  [string]$Target = (Join-Path $HOME '.claude\skills'),
  [string]$Extra = ''   # comma separated
)
$ErrorActionPreference = 'Stop'
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'git is not installed' }
$repos = @(
  @{ Repo='tt-a1i/archify'; Commit='61a8366a3cb50b2c6c69a0b9570adce324bcce15'; Paths=@('archify') },
  @{ Repo='obra/superpowers'; Commit='522986dabe61efd8bee711a6ffe30df679cf6195'; Paths=@('skills/verification-before-completion','skills/receiving-code-review') },
  @{ Repo='mattpocock/skills'; Commit='688f28b1fffc493a91d0d92f4a41ec1a8a853194'; Paths=@('skills/productivity/handoff','skills/productivity/grilling','skills/productivity/grill-me','skills/productivity/writing-for-agents') },
  @{ Repo='nextlevelbuilder/ui-ux-pro-max-skill'; Commit='05005b894a4aea3a95158811623df70d3e7ce00d'; Paths=@('.claude/skills/ui-ux-pro-max') }
)
$optional = 'archify','ui-ux-pro-max','writing-for-agents'
$extras = @($Extra -split '[,\s]+' | Where-Object { $_ })
foreach ($x in $extras) { if ($optional -notcontains $x) { throw "unknown extra skill: $x" } }
function Invoke-Git { & git @args; if ($LASTEXITCODE -ne 0) { throw "git failed: $args" } }
New-Item -ItemType Directory -Force $Target | Out-Null
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('skills-' + [guid]::NewGuid().ToString('N').Substring(0,8))
New-Item -ItemType Directory $tmp | Out-Null
try {
  $n = 0
  foreach ($r in $repos) {
    $paths = @($r.Paths | Where-Object { $leaf = Split-Path $_ -Leaf; ($optional -notcontains $leaf) -or ($extras -contains $leaf) })
    if ($paths.Count -eq 0) { continue }
    $n++; $d = Join-Path $tmp $n
    Invoke-Git init -q $d
    Invoke-Git '-C' $d config core.longpaths true
    Invoke-Git '-C' $d config core.autocrlf false
    Invoke-Git '-C' $d remote add origin "https://github.com/$($r.Repo)"
    Invoke-Git '-C' $d sparse-checkout set @paths
    Invoke-Git '-C' $d fetch -q --depth 1 '--filter=blob:none' origin $r.Commit
    Invoke-Git '-C' $d '-c' 'advice.detachedHead=false' checkout -q FETCH_HEAD
    foreach ($p in $paths) {
      $src = Join-Path $d $p; $name = Split-Path $p -Leaf; $dst = Join-Path $Target $name
      if (-not (Test-Path (Join-Path $src 'SKILL.md'))) { throw "$p has no SKILL.md" }
      if (Test-Path $dst) { Write-Output "skipped (already there): $name" }
      else { Copy-Item $src $dst -Recurse; Write-Output "added: $name" }
    }
  }
  Write-Output "Done: $Target"
} finally { Remove-Item $tmp -Recurse -Force -Confirm:$false }
