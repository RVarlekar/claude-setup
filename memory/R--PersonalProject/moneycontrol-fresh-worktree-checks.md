---
name: moneycontrol-fresh-worktree-checks
description: "A new MoneyControl git worktree needs a .venv junction and a built frontend/dist before scripts/check.ps1, or the 4 UI smoke tests time out"
metadata:
  node_type: memory
  type: project
  originSessionId: 95f3cabd-0961-41c7-a584-3954faa2c0e4
  modified: 2026-12-12T03:45:59.645Z
---

Found 12 Dec 2026: in a fresh worktree `scripts/check.ps1` failed first with "No .venv found", then with 4 Playwright
timeouts in `tests/test_ui_smoke.py`. The cause was not load: pytest runs before the frontend build, so `frontend/dist`
did not exist yet while the UI tests ran. Earlier status notes blamed "load" for the same 4 failures.

**Why:** a misread cause leads to re-running or loosening tests instead of fixing setup.

**How to apply:** after `git worktree add`, create `.venv` as a junction to `R:\PersonalProject\MoneyControl\.venv`, run
`npm ci` and `npm run build` in `frontend/` once, then run the checks / `scripts\push.ps1`.
Related: [[moneycontrol-branch-roles]].
