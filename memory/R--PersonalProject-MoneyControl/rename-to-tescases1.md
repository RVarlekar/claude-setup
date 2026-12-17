---
name: rename-to-tescases1
description: Project rename MoneyControl -> tesCases1 (16 Dec 2026): two-step plan, PR #73 state, what is kept and why
metadata:
  type: project
  modified: 2026-12-16T11:19:35.109Z
---

Owner asked (16 Dec 2026) to rename the whole project to **tesCases1**: no "MoneyControl" anywhere, but nothing
running (GitHub pushes, Railway, lab, tasks) may break. Owner chose the **two-step plan**.

- Step 1 = PR #73 (`chore/rename-tescases1` -> `main-dev`, head 29860a7, full check green). Brand text, paths, docs,
  logger names `tescases1.*`, container user `tescases1` (uid 1000), package `tescases1-frontend`.
- Folder rename: `R:\PersonalProject\mc-wt\rename-folder-to-tesCases1.ps1` (owner runs it with VS Code closed; repairs
  worktrees, copies this memory folder, claude-setup manifest, Local CI task). **Merge PR #73 only after the folder
  is renamed** (lab scripts in it point at R:\PersonalProject\tesCases1\.venv). Owner said: merge after rename.
- Step 2 (needs owner's yes, touches live/main): code reads `TESCASES1_*` with the old `MONEYCONTROL_*` still accepted
  (careful: `.env` is loaded in several places and the settings page writes it), then rename Railway vars/services,
  GitHub repo (reconnect Railway at the same time), DB/log names, login cookie, Ollama model name; then drop old names.
- Never rename: `moneycontrol.com` (third-party site), the two-step Fernet salt (would need re-encryption), the restore
  guard's local DB name `moneycontrol` until that DB itself is renamed.

**Why:** owner wants the new name everywhere, but this is real-money code: production identifiers move only in
step 2 with an explicit yes.
**How to apply:** finish step 1 first (folder, then merge #73), then plan step 2 as its own PR. See [[plan21-limits-arming-progress]] for the main-dev/main rules.
