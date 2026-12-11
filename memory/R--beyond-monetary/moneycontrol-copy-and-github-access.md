---
name: moneycontrol-copy-and-github-access
description: BM = new name for MoneyControl; R:\beyond_monetary\MoneyControl is the working copy (PersonalProject = backup); gh on RVarlekar; r5-fixes real-money hardening pushed but not on main
metadata:
  node_type: memory
  type: project
  originSessionId: e4c2c3dd-bff3-4730-8d54-dc5f22ff5eb2
  modified: 2026-12-03T03:12:46.247Z
---

**Decisions taken 2 Dec 2026:**
- "Beyond Monetary" (BM) is the owner's new name for MoneyControl. The rename is not done yet: repo, app title, Railway services and folder layout are undecided.
- `R:\beyond_monetary\MoneyControl` is the working copy.
- `R:\PersonalProject\MoneyControl` is the original. It is kept untouched as a backup; the owner decides later when it can go.

**State after setup and cleanup, 2-3 Dec 2026:**
- **GitHub access.** `gh` is on the RVarlekar account. FS-RahulKumarVarlekar can't see the private `RVarlekar/MoneyControl`.
- **Main synced.** Local `main` equals `origin/main` 4197f2d. GitHub had no commits after 30 Nov.
- **Working tree.** Since 3 Dec the BM copy has `main` checked out (4197f2d, equal to GitHub).
- **Cleaned up.** The dead worktree entries and the copied `.claude/worktrees` folders are removed from the BM copy, which is now 162 MB.
- **Everything is on GitHub.** Every local commit is on GitHub.
- **Pushed as backups (3 Dec).** `r5-fixes`, `agent-work` and `claude/intelligent-kowalevski-d03b20` were pushed as backup branches, not merged.
- **Deleted in the BM copy.** `train-ai` and `claude/angry-merkle-ff2e3a`; both are still in the backup repo.

**Key open item:**
- `r5-fixes` holds 30 commits of real-money Kill Switch / Close all hardening, none of it on main. It must be ported, with A2A review, before any real money (earliest planned 7 Dec).
- `intelligent-kowalevski` is probably superseded by the risk engine's stops.
- `agent-work` is a parked feature.

**Why:** reading local branches gave a status about three days out of date. Safety work had existed only on this PC.

**How to apply:**
- Work in the BM copy.
- Read `origin/main` or fetch before judging status.
- Don't assume `r5-fixes` landed.
- Notes: the side-session notes file `MoneyControl_status_2026-12-02.md`, sections 7-9.
