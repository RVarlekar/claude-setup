---
name: projects-map
description: "Where the user's AI/trading projects live and how they connect (central Ollama, teacher-student, R&D brain, labs)"
metadata:
  node_type: memory
  type: project
  originSessionId: df05c99a-4d09-4595-897d-d1b24250d917
  modified: 2026-12-07T08:37:39.701Z
---

Snapshot 2026-12-07 (full write-up: README.md of `R:\PersonalProject\claude_session_backup`, see [[session-discussions-repo]]):
- **Central Ollama** `R:\ollama` (git, no remote): app, models, modelfiles, `brain\AGENTS.md` + memory for all local
  agents, launchers `scripts\claude-local.ps1` / `aider-local.ps1` / `ollama-start.ps1`. CPU-only.
- **Teacher-student** = Claude teaches/grades, Ollama is the student (user corrected the reverse wording). In R&D
  (`brain think`, daily 22:00, qwen3:8b, user's answer final) and CodexArix editor (`/grade`, lessons, 20-task eval).
- **R&D trading brain** `R:\R&D`: collector Thu 20:30, Claude research run Thu 22:30, web app 127.0.0.1:8765,
  PostgreSQL trading_brain, idea lab `brain lab` on Upstox NSE data (I0001 momentum failed on drawdown).
- **MoneyControl** `R:\PersonalProject\MoneyControl` (RVarlekar/MoneyControl) and its NSE research lab worktree
  `MoneyControl-lab` (branch research/nse): own SQLite DB, design/blind/sealed periods. E001-E007 none passed; E008-E016 (stops/trailing) 5/9 passed design but
  all trail Nifty buy-and-hold. User rule 2026-12-07: lab works in the DAY, task "MoneyControl NSE lab" Mon-Fri 09:00, must
  finish before 16:00 (lab/day_shift.ps1: no new run after 15:25, stopped at 15:45), not at night.
- Open: unify the two labs (data source and log) - user has not decided.
