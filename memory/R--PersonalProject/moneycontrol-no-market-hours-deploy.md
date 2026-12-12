---
name: moneycontrol-no-market-hours-deploy
description: Never push MoneyControl main (Railway deploy = restart) on NSE weekdays 09:00-15:45 IST - the Paytm live feed dies until the next login
metadata:
  node_type: memory
  type: project
  originSessionId: df05c99a-4d09-4595-897d-d1b24250d917
  modified: 2026-12-08T05:05:36.760Z
---

Incident 2026-12-07: Claude pushed MoneyControl `main` at 14:43 IST -> Railway redeployed -> the in-memory Paytm access token
(backend/data/live.py set_session_token: "gone at the next restart") was lost -> no live prices 14:42-18:51 IST -> the 15:15
square-off had no prices: 1,782 of 3,569 league ideas closed "expired: no price at the square-off" (0 on 1-4 Dec), and the
paper J&KBANK position was squared off 3.5 h late (18:51 IST). Two more deploys that day (15:24, 16:34) restarted it again.

**Why:** every push to `main` deploys to Railway and restarts the server; the feed needs a fresh Paytm login after a restart.

**How to apply:** push/merge MoneyControl `main` only before 09:00 or after 15:45 IST on NSE weekdays (weekends any time);
push branches during the day instead. This fits the 17:00 merge rule in [[daily-5pm-push-merge]] (merge 15:45-17:00).
Fix options for the feed (fallback quotes, last-tick square-off, feed-down alert) were proposed to the user 2026-12-08.
Since 11 Dec 2026 `main` is production and `main-dev` is staging ([[moneycontrol-branch-roles]]): day work goes to main-dev; this
time rule applies to every merge into `main`, which also needs the owner's yes.
