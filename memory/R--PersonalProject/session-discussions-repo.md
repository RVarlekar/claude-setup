---
name: session-discussions-repo
description: "All project discussions go to R:\\PersonalProject\\claude_session_backup (branch discussions) -> public repo RVarlekar/claude_session_backup, updated daily"
metadata:
  node_type: memory
  type: project
  originSessionId: df05c99a-4d09-4595-897d-d1b24250d917
  modified: 2026-12-07T08:37:24.982Z
---

User asked (2026-12-07): upload the old Claude session exports plus every later project discussion to GitHub (RVarlekar,
new branch) and keep updating that one discussions repo, without being reminded.

- Repo folder `R:\PersonalProject\claude_session_backup`, branch `discussions`, becomes public `RVarlekar/claude_session_backup`
  at the 16:00 auto-push ([[daily-4pm-github-backup]]).
- `tools/sync_sessions.py` writes readable, redacted Markdown per session to `sessions/<project>/` + `sessions/INDEX.md`.
  Only R:\PersonalProject*, R:\R&D, R:\ollama sessions; never F: (office/shared repos), temp/scratch, automated teacher calls.
- Task "Claude Session Sync 1550" runs it daily at 15:50. README.md holds the cross-project review ([[projects-map]]).
- Two raw files with fake test keys are git-ignored (GitHub push protection would refuse them).

**How to apply:** after a notable discussion, it lands automatically; if the user asks to "update the discussion repo" run
the sync script then the auto-push (or commit + push that repo). Never add raw transcripts with real secrets.
