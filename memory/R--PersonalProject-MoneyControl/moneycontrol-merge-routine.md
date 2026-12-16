---
name: moneycontrol-merge-routine
description: "How PRs into main-dev get merged on this PC: worktree setup, the RVarlekar token, testing the merged result first"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 5234a3c4-976b-48f4-a8e1-48c0b3dc23da
  modified: 2026-12-14T11:30:50.110Z
---

When the owner says "merge #N": first merge the latest `origin/main-dev` into the PR branch, without conflicts, then push with `scripts\push.ps1`. Its pre-push hook runs the full check, about 15 minutes. Merge with `gh pr merge --merge` only after the check passes and main-dev has not moved since. Finally confirm that `origin/main-dev` has the same tree as the tested commit.

**Why:** main-dev usually moves between the PR and the merge (other agents merge too), and the owner's rule is tests passing on the merged result.

**How to apply:**
- In a new worktree under `R:\PersonalProject\mc-wt\`, link `.venv` as a junction to the main checkout's `.venv`. `check.ps1` needs a `.venv` in the worktree, and the folder is git-ignored.
- Without a frontend build in a worktree, the Playwright UI tests (`test_ui_smoke.py`) fail. Since #48 the check scripts build the frontend first.
- Use `$env:GH_TOKEN = (gh auth token --user RVarlekar)` for gh and push.
- Commit as the repo's usual author (FS-RahulKumarVarlekar). Do not override `user.name`.
