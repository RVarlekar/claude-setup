# Copies reviewed skill folders from GitHub, each pinned to the reviewed commit.
# Default: 11 small skills (about 560 tokens). Heavier ones only with -Extra:
#   archify, ui-ux-pro-max, writing-for-agents
# With -Project <repo folder>: only the 3 project skills, into <repo>\.claude\skills (see PLAN.md).
# No plugins, hooks or settings changes. An existing skill folder is skipped, never overwritten.
param(
  [string]$Target = (Join-Path $HOME '.claude\skills'),
  [string]$Extra = '',   # comma separated
  [string]$Project = ''  # a git repository folder
)
$ErrorActionPreference = 'Stop'
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'git is not installed' }
$repos = @(
  @{ Repo='tt-a1i/archify'; Commit='61a8366a3cb50b2c6c69a0b9570adce324bcce15'; Paths=@('archify') },
  @{ Repo='obra/superpowers'; Commit='522986dabe61efd8bee711a6ffe30df679cf6195'; Paths=@('skills/verification-before-completion','skills/receiving-code-review') },
  @{ Repo='mattpocock/skills'; Commit='688f28b1fffc493a91d0d92f4a41ec1a8a853194'; Paths=@('skills/productivity/handoff','skills/productivity/grilling','skills/productivity/grill-me','skills/productivity/writing-for-agents') },
  @{ Repo='product-on-purpose/thinking-framework-skills'; Commit='b3d13f735f1632c70ca43863cc4c15c4538a3d28'; Paths=@('skills/think-draft-blind-verification','skills/think-evidence-vs-inference-sort') },
  @{ Repo='phuryn/pm-skills'; Commit='9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef'; Paths=@('pm-execution/skills/strategy-red-team') },
  @{ Repo='getsentry/skills'; Commit='6bc9c0e69772c3511c424a063e78f396566927dd'; Paths=@('skills/prompt-optimizer') },
  @{ Repo='tjboudreaux/cc-thinking-skills'; Commit='7b8fece345dfaa11773be7152ccd194589cb5437'; Paths=@('skills/thinking-pre-mortem','skills/thinking-scientific-method') },
  @{ Repo='nextlevelbuilder/ui-ux-pro-max-skill'; Commit='05005b894a4aea3a95158811623df70d3e7ce00d'; Paths=@('.claude/skills/ui-ux-pro-max') }
)
if ($Project) {
  if ($Extra) { throw 'use -Extra and -Project in separate runs' }
  $Project = (Resolve-Path $Project).ProviderPath
  if (-not (Test-Path (Join-Path $Project '.git'))) { throw "not the top folder of a git repository: $Project" }
  $Target = Join-Path $Project '.claude\skills'
  $repos = @(
    @{ Repo='tradingview/lightweight-charts'; Commit='f095ffc364579ae2b218aa84649c341411bc7bac'; Paths=@('.github/skills/lightweight-charts') },
    @{ Repo='aperiodic-io/quant-skills'; Commit='38c54aa5597a3edd5321ba0e85bf2592dfc6ff08'; Paths=@('plugins/quant-foundations/skills/lookahead-audit') },
    @{ Repo='HimanshuJ16/Algo-Trading-Skills'; Commit='925e831b1fbd0bdb7e72200536b97d7e9d191c38'; Paths=@('skills/order-placement-idempotency') }
  )
}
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
  if ($Project) {
    # keep the copied skills out of this repository's commits (local setting, nothing is committed)
    $ex = "$(& git '-C' $Project rev-parse --git-path info/exclude)"
    if ($LASTEXITCODE -ne 0) { throw 'git failed: rev-parse' }
    if (-not [IO.Path]::IsPathRooted($ex)) { $ex = Join-Path $Project $ex }
    New-Item -ItemType Directory -Force (Split-Path $ex) | Out-Null
    $have = @(if (Test-Path $ex) { [IO.File]::ReadAllLines($ex) })
    foreach ($r in $repos) {
      $line = '/.claude/skills/' + (Split-Path $r.Paths[0] -Leaf) + '/'
      if ($have -notcontains $line) { [IO.File]::AppendAllText($ex, "`n$line`n") }
    }
  }
  Write-Output "Done: $Target"
} finally { Remove-Item $tmp -Recurse -Force -Confirm:$false }
