---
name: no-extra-console-windows
description: MoneyControl — never spawn separate cmd/console windows; run everything inline in the PowerShell/Bash tool
metadata:
  node_type: memory
  type: feedback
  originSessionId: e7c27eab-1dde-45bf-a8a8-eee9b00c8b2b
  modified: 2026-12-15T07:16:43.428Z
---

Every command runs inline in the built-in PowerShell (or Bash) tool. No `cmd /c`, `cmd.exe`, `start`,
`Start-Process` or `wt`: they open extra cmd windows, which caused many problems (user, 15 Dec 2026).

**Why:** past sessions used `cmd /c mklink /J` and `cmd /c npm ...` in worktrees, and the extra windows broke runs.

**How to apply:** use `New-Item -ItemType Junction` for junctions, call `npm.cmd`/`npx.cmd` and
`.venv\Scripts\python.exe` directly, and use `run_in_background` for servers. Enforced with deny rules in
`.claude/settings.local.json` and written in `CLAUDE.local.md` (both local only, not in git), in both
MoneyControl and MoneyControl-lab (lab added same day at the user's request).
