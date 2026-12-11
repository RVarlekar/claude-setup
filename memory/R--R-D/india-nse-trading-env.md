---
name: india-nse-trading-env
description: "Trading environment decisions 2026-12-04 — India NSE cash daily, Upstox V3 data (not NSE scripting), market/ trading_env package, paper only"
metadata:
  node_type: memory
  type: project
  originSessionId: f5208673-4715-459a-a3e1-67ed93acb0c0
  modified: 2026-12-04T18:07:56.693Z
---

Decided by the user on 2026-12-04:
- Market: India, NSE cash equities, daily end-of-day bars.
- Free data only. Paper trading only: no real money, no broker orders.

**Data source:** Upstox Historical Candle Data V3, chosen by the user ("Upstox API se").
- It works without a token and gives back-adjusted bars.
- Delisted companies are missing, so every backtest carries survivorship bias.

**NSE bhavcopy:**
- NSE's website Terms of Use forbid "systematic or automated data collection".
- So NSE files are only parsed when the user downloads them by hand into `data/nse/inbox/`.
- Never script NSE downloads unless the user explicitly accepts that risk.

**Code:**
- `R:\R&D\market\trading_env`: Upstox fetch, bhavcopy parser, cost model, paper runner.
- Data and contract live in `R:\R&D\data\nse` and `R:\R&D\data\paper`.
- Ideas, backtests and pass rules belong to `brain.lab`, owned by the trading-brain session.

**Still open:**
- q02, broker: paper trading needs none.
- q03, capital and loss limits: placeholders are ₹10 lakh, 1 % a day, 5 % a month.

**Why:** the same lawful-route line as the Reddit decision (see [[algo-trading-rnd-project]]).

**How to apply:**
- Keep the CSV contract stable.
- Stamp results with `meta.json` `survivorship_bias`.
- Ask the user before scheduling the daily after-close run.
