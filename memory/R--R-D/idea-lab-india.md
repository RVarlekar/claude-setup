---
name: idea-lab-india
description: "User decisions 2026-12-04 for the idea ledger/backtest: India NSE daily first, two lanes, locked groups, pre-register, paper before money"
metadata:
  node_type: memory
  type: project
  originSessionId: c66114cf-e710-4b77-90c2-cbbac8a6025e
  modified: 2026-12-04T17:52:56.571Z
---

On 2026-12-04 the user chose **India NSE, daily end-of-day, free data only, paper trading only** as the first market. The target was the whole chain running by Monday 2026-12-07.

Agreed rules:
- **Two lanes.** Lane 1 explore has no limit and is for learning only; the user objected to a 3-a-week cap because it limits learning. Lane 2 confirm is strict.
- **Company groups.** A / B / C, split at random and locked. The user's idea was "change the company each time". Groups change only on a fixed schedule, never because of a result. New listings go to C.
- **Pre-register** before each test, with at most 5 changes per idea.
- **Regimes.** The user said crashes are valuable training; a crash counts as one event, not N companies.
- **Crash library** as a fixed stress test.
- **Waiting room.** The user noted that failed ideas can still give good returns.
- **Approvals.** Moving to paper or live is the user's call only.
- **Pass numbers** are still examples; the user has not set real ones.

**Why:** the user wants self-learning without fooling ourselves (overfitting/luck).

**How to apply:**
- Code lives in `brain/src/brain/lab/`, with the ledger in `kb/ledger/`.
- Data comes from the trading-env session into `R:\R&D\data\nse\`.
- Related: [[ollama-first-escalation]], [[algo-trading-rnd-project]].
