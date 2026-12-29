---
name: daily-4pm-github-backup
description: Every day at 4 PM all R:\PersonalProject work is pushed to GitHub account RVarlekar; folders with no repo get a new PRIVATE repo (public until 2026-12-28)
metadata:
  node_type: memory
  type: feedback
  modified: 2026-12-07T08:37:19.837Z
  originSessionId: df05c99a-4d09-4595-897d-d1b24250d917
---

User rule (set 2026-12-07, visibility changed the same day ~14:00): at 4 PM daily, all work in every project under
R:\PersonalProject is checked and uploaded to GitHub user **RVarlekar** only, never the active gh account
FS-RahulKumarVarlekar. A folder with no GitHub repo gets `git init` and a **private** repo since 2026-12-28 (user said yes to private; before that public, user: "if not have on github so
init for git and push as public it's all"). Existing repos keep their visibility.

**Why:** user wants an automatic daily backup of everything they worked on, in their personal GitHub.

**How to apply:** Windows task "Claude Auto-Push GitHub 4PM" -> `{{USERPROFILE}}\.claude\auto-push\auto-push.ps1`;
`config.json` key `newRepoVisibility: "private"` (script defaults to private if missing; backups `*.bak-20261207`). Also in
global `~/.claude/CLAUDE.md`. Manual pushes: `gh auth token --user RVarlekar`; never force-push; keep secrets and >95 MB
files out. Public means irreversible exposure: scan new folders for secrets before their first push and never publish
office/shared code (F: projects). Discussions repo: [[session-discussions-repo]]. Deadline rule: [[daily-5pm-push-merge]].
