# Global rules (all projects)

## Daily 4 PM GitHub backup — applies to every project
- A Windows scheduled task **"Claude Auto-Push GitHub 4PM"** runs every day at 16:00:
  `{{USERPROFILE}}\.claude\auto-push\auto-push.ps1` (config: `config.json` next to it,
  logs: `auto-push\logs\`, last result: `auto-push\last-summary.txt`).
  It checks every project under `R:\PersonalProject`, commits pending work and pushes it.
- **GitHub account for all R:\PersonalProject work = `RVarlekar`** (never `FS-RahulKumarVarlekar`,
  even though that is the active `gh` account). Use `gh auth token --user RVarlekar` / `GH_TOKEN` for gh calls.
- If a project has no repo on RVarlekar, `git init` it and create a **private** repo `RVarlekar/<folder-name>`
  (my decision, 2026-12-28; it was public before; `config.json` -> `newRepoVisibility`). Existing repos keep their visibility.
  Public is irreversible: scan a new folder for secrets before its first push, and never publish office/shared code.
- Before pushing: never commit secrets (.env, keys, tokens), no files > 95 MB, never force-push.
  If a push is rejected, push to `auto-backup/<branch>/<date>` instead of overwriting.
- When I ask to "upload / push / backup" or at the end of a work session around 4 PM, follow the same rules
  (or just run `auto-push.ps1`; use `-DryRun` to preview).
- New project folder? Nothing to do — the script picks it up automatically. Third-party clones and folders listed
  in `config.json` -> `exclude` are skipped.

## Daily 5 PM deadline: resolved, merged, pushed — applies to every project
- By **17:00** every day: the day's work is finished, A2A review findings are resolved, tests pass, the work is merged
  into `main` **without conflicts** and the final push is done. Plan the day backwards from 17:00 (code and A2A done
  by ~16:15, then tests, merge, push).
- Merge into `main` only if the merge is conflict-free and the tests pass on the merged result. Never force-push and
  never "resolve" a conflict by silently dropping work: if something cannot merge cleanly by 17:00, push the branch
  as it is and tell me what blocks it.
- Real-money code (MoneyControl live/Paytm, anything that deploys from `main`): ask me before merging it.
- **MoneyControl (since 11 Dec 2026): `main` = production, `main-dev` = staging.** All work, tests and lab testing are
  merged into `main-dev` (that is the 17:00 target there). `main` gets `main-dev` only with my explicit yes, on weekdays
  after 15:45 IST and with live not armed (AGENTS.md in the repo).

## Rules and memory backup: claude-setup repo
- `R:\PersonalProject\claude-setup` (GitHub `RVarlekar/claude-setup`, PUBLIC) holds this file, settings.json,
  the auto-push script/config, Claude memory (R:\PersonalProject, R:\R&D, R:\beyond_monetary), the Windows tasks and
  ignored project-local files (MoneyControl-lab CLAUDE.local.md + .claude/settings.local.json). `sync.ps1` copies
  them in (run by the 16:00 auto-push); `install.ps1` sets up a new PC from scratch (README there).
- New global rule file, scheduled task or local-only project rule? Add it to `manifest.json` there.
  Never add office/shared work (Powerhouse Tracker, F:\ projects) or secrets: the repo is public.

## Discussions repo — keep it updated without being asked
- Every project discussion is kept in `R:\PersonalProject\claude_session_backup` (branch `discussions`, GitHub
  `RVarlekar/claude_session_backup`). Task "Claude Session Sync 1550" runs `tools/sync_sessions.py` at 15:50 daily
  (readable, redacted Markdown in `sessions/`); the 16:00 auto-push publishes it.
