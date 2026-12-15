# Local to this NSE research-lab worktree (not in git). The rules live in lab/CLAUDE.md:
@lab/CLAUDE.md

## No extra console windows
Run every command inside the built-in shell (the PowerShell tool, or Bash when POSIX is needed). Never open a
separate cmd/console window.
- Do not use `cmd /c`, `cmd.exe`, `start`, `Start-Process` or `wt`. These are blocked in `.claude/settings.local.json`.
- Junctions: `New-Item -ItemType Junction -Path <link> -Target <dir>`, not `cmd /c mklink /J`.
- npm/npx: `npm.cmd ...` / `npx.cmd ...` directly in PowerShell, not `cmd /c npm ...`.
- Python/pytest: `& .venv\Scripts\python.exe -m ...` directly.
- Long-running jobs: the tool's `run_in_background`, never a new window.
