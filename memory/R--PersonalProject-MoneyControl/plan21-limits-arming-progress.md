---
name: plan21-limits-arming-progress
description: "Risk engine status: plan 21 (B01 #47, B05 #49, B08 #55, B19a #57) plus B06 #65, B19b #69, B07 #70, B18b #71, B15b+B14 #72 all in main-dev by 16 Dec 2026; main still 339e4cb; first live release decided for Sat 19 Dec (DL-2026-12-16-03)"
metadata:
  node_type: memory
  type: project
  originSessionId: 5234a3c4-976b-48f4-a8e1-48c0b3dc23da
  modified: 2026-12-16T10:57:47.085Z
---

By 2026-12-16 every risk-engine step built so far is merged into main-dev (each with a full check on the merged tree and the owner's written yes for real-money code): plan 21 steps B01 #47, B05 #49, B08 #55, B19a #57; B06 #65; audit fixes #67 (its item 4 dropped because #58's `offer_again` already re-offers 09:15-09:20 ideas); B19b #69; B07 #70; B18 part B #71; B15 part B + B14 #72. main-dev d12925a, then docs.

`main` (production) is still 339e4cb. On 16 Dec the owner said "after 15:45 release without asking", but the release was stopped at 15:47 because OFFICE_TASK_QUEUE "Waiting for the owner 1" needs a Railway production DB backup first, and none existed (last data\backups 8 Dec; no DPAPI secrets saved, so Claude cannot take it). Later the same day the owner decided **first live release = Saturday 19 Dec**, full main-dev with that day's green check (DL-2026-12-16-03); 21–23 Dec fixes only; no release 24 Dec–3 Jan.

**Why:** real money; a release redeploys the live servers, so it must not happen while armed or without a backup.

**How to apply:**
- Before any release: backup present (owner runs `scripts\restore_from_railway.ps1 -SaveSecrets` then `lab\railway_lab.ps1`), `/api/health` on both live servers shows mode paper, fast-forward only, push via `scripts\push.ps1` with `MONEYCONTROL_RELEASE_COMMIT=<full sha>`.
- Open question from 16 Dec: the US server's `/api/health` showed `broker: alpaca` (mode paper); ask the owner before treating it as "not armed".
- After release the owner must set `TELEGRAM_BOT_TOKEN` / `TELEGRAM_CHAT_ID`; arming needs 10 stored Rehearsal passes (#72).

Related: [[moneycontrol-merge-routine]]
