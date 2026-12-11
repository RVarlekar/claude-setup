---
name: claude-setup-repo
description: Rules/memory/tasks that live outside git are backed up in R:\PersonalProject\claude-setup (public); new PC = install.ps1
metadata:
  node_type: memory
  type: project
  originSessionId: 25e3c72b-0066-45ee-abd1-7a5bc15fcdea
  modified: 2026-12-11T07:25:20.005Z
---

On 11 Dec 2026 the owner asked that every rule and agent file kept outside git (~/.claude/CLAUDE.md, memory, auto-push, Windows tasks, ignored project-local files) also be on GitHub, so that a new PC sets itself up from scratch. This is done by `R:\PersonalProject\claude-setup` (RVarlekar/claude-setup, public):
- `manifest.json` is the allowlist of what gets copied.
- `sync.ps1` copies the files into the repo. The 16:00 auto-push runs it first, via config.json `setupSync`.
- `install.ps1` restores everything on a new PC and clones the projects from projects/repos.json.

**Why:** these files were only on this PC. A new machine would have started without the rules.

**How to apply:**
- Whenever you create a new global rule file, scheduled task, memory folder for an R: project, or local-only project rule file, add it to manifest.json.
- Never add office work (Powerhouse Tracker, F:\ projects) or secrets to it.

Related: [[daily-4pm-github-backup]], [[session-discussions-repo]].
