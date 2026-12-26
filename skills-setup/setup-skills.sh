#!/usr/bin/env bash
# Copies reviewed skill folders from GitHub, each pinned to the reviewed commit.
# Default: 11 small skills (about 560 tokens). Heavier ones only when named:
#   archify  ui-ux-pro-max  writing-for-agents
# No plugins, hooks or settings changes. An existing skill folder is skipped, never overwritten.
# Usage: bash setup-skills.sh [extra-skill ...]
# Project skills only (see PLAN.md): bash setup-skills.sh --project /path/to/repo
# Other folder: SKILLS_TARGET=/path bash setup-skills.sh
set -eu
TARGET="${SKILLS_TARGET:-$HOME/.claude/skills}"
PROJECT=""
if [ "${1:-}" = "--project" ]; then
  [ $# -eq 2 ] || { echo "usage: bash setup-skills.sh --project /path/to/repo"; exit 1; }
  [ -e "$2/.git" ] || { echo "not the top folder of a git repository: $2"; exit 1; }
  PROJECT="$(cd "$2" && pwd)"; TARGET="$PROJECT/.claude/skills"; shift 2
fi
for x in "$@"; do case "$x" in archify|ui-ux-pro-max|writing-for-agents) ;; *) echo "unknown extra skill: $x"; exit 1;; esac; done
want() { case " $EXTRA " in *" $1 "*) return 0;; *) return 1;; esac; }
EXTRA="$*"
command -v git >/dev/null || { echo "git is not installed"; exit 1; }
mkdir -p "$TARGET"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
n=0
get() { # repo commit path...
  repo="$1"; commit="$2"; shift 2
  n=$((n+1)); d="$TMP/$n"
  git init -q "$d"
  git -C "$d" config core.autocrlf false
  git -C "$d" remote add origin "https://github.com/$repo"
  git -C "$d" sparse-checkout set "$@"
  git -C "$d" fetch -q --depth 1 --filter=blob:none origin "$commit"
  git -C "$d" -c advice.detachedHead=false checkout -q FETCH_HEAD
  for p in "$@"; do
    name="${p##*/}"
    [ -f "$d/$p/SKILL.md" ] || { echo "ERROR: $p has no SKILL.md"; exit 1; }
    if [ -e "$TARGET/$name" ]; then echo "skipped (already there): $name"
    else cp -R "$d/$p" "$TARGET/$name"; echo "added: $name"; fi
  done
}
if [ -n "$PROJECT" ]; then
  get tradingview/lightweight-charts f095ffc364579ae2b218aa84649c341411bc7bac .github/skills/lightweight-charts
  get aperiodic-io/quant-skills 38c54aa5597a3edd5321ba0e85bf2592dfc6ff08 plugins/quant-foundations/skills/lookahead-audit
  get HimanshuJ16/Algo-Trading-Skills 925e831b1fbd0bdb7e72200536b97d7e9d191c38 skills/order-placement-idempotency
  # keep the copied skills out of this repository's commits (local setting, nothing is committed)
  ex="$(cd "$PROJECT" && git rev-parse --git-path info/exclude)"
  case "$ex" in /*|?:*) ;; *) ex="$PROJECT/$ex";; esac
  mkdir -p "$(dirname "$ex")"; touch "$ex"
  for name in lightweight-charts lookahead-audit order-placement-idempotency; do
    grep -qxF "/.claude/skills/$name/" "$ex" || printf '\n/.claude/skills/%s/\n' "$name" >> "$ex"
  done
  echo "Done: $TARGET"; exit 0
fi
if want archify; then get tt-a1i/archify 61a8366a3cb50b2c6c69a0b9570adce324bcce15 archify; fi
get obra/superpowers 522986dabe61efd8bee711a6ffe30df679cf6195 skills/verification-before-completion skills/receiving-code-review
get mattpocock/skills 688f28b1fffc493a91d0d92f4a41ec1a8a853194 skills/productivity/handoff skills/productivity/grilling skills/productivity/grill-me
get product-on-purpose/thinking-framework-skills b3d13f735f1632c70ca43863cc4c15c4538a3d28 skills/think-draft-blind-verification skills/think-evidence-vs-inference-sort
get phuryn/pm-skills 9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef pm-execution/skills/strategy-red-team
get getsentry/skills 6bc9c0e69772c3511c424a063e78f396566927dd skills/prompt-optimizer
get tjboudreaux/cc-thinking-skills 7b8fece345dfaa11773be7152ccd194589cb5437 skills/thinking-pre-mortem skills/thinking-scientific-method
if want writing-for-agents; then get mattpocock/skills 688f28b1fffc493a91d0d92f4a41ec1a8a853194 skills/productivity/writing-for-agents; fi
if want ui-ux-pro-max; then get nextlevelbuilder/ui-ux-pro-max-skill 05005b894a4aea3a95158811623df70d3e7ce00d .claude/skills/ui-ux-pro-max; fi
echo "Done: $TARGET"
