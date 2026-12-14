---
name: moneycontrol-branch-roles
description: MoneyControl since 11 Dec 2026 - main = production (Railway live), main-dev = staging; all work, tests and lab go to main-dev; main only with owner's yes
metadata:
  type: project
---

Owner's decision of 11 Dec 2026 (recorded in AGENTS.md on main 339e4cb / main-dev):
- **`main` = production.** Railway (`mellow-flow`) builds the live services from main, so every merge redeploys and restarts them.
- **`main-dev` = staging.**
- The old `production` branch is retired and frozen at bc65f63.

On 12 Dec 2026 the owner repeated the rule in Hindi:
- All work, tests and lab testing go to main-dev ("हमारी अब स्टेजिंग ब्रांच है"), so production is not affected.

**Why:** feature work merged straight into main kept redeploying the live server, see [[moneycontrol-no-market-hours-deploy]].

**How to apply:**
- Make feature branches from `origin/main-dev`, open PRs into main-dev and merge them there after the local-tests tick. This is allowed at any time of day.
- Merge `main-dev` → `main` only with the owner's explicit yes for that merge, on a weekday after 15:45 IST (or a holiday), with live not armed. That is AGENTS.md and CODING_AGENT_INSTRUCTIONS §5.6.
- The lab (`research/nse`) merges `origin/main-dev`, not main.
- The daily 17:00 rule ([[daily-5pm-push-merge]]) means merged into **main-dev** for MoneyControl.
- Data age (owner, 12 Dec 2026): lab and main-dev testing use data up to the last finished trading day (T-1). Today's candle is
  never stored while the market is open, and that is fine: do not wait for 15:30. This is written in AGENTS.md, lab/CLAUDE.md and lab/day_shift.ps1.
