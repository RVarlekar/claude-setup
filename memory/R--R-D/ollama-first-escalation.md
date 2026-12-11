---
name: ollama-first-escalation
description: "Teacher/student loop — Ollama judges, Claude verifies every answer (blind, review, debate), unresolved → user questions; calibration phase; D-points status"
metadata:
  node_type: memory
  type: project
  originSessionId: c66114cf-e710-4b77-90c2-cbbac8a6025e
  modified: 2026-12-04T14:04:58.018Z
---

Decided by the user 2026-12-04: everything the scheduler runs should run on local Ollama. Claude acts as the teacher, through `claude -p` with no tools, on the user's subscription. The goal is for Ollama to become independent.

Claude verifies ALL of Ollama's answers:
- blind pass, then review pass;
- a debate pass when the two answers disagree or Claude is unsure.

If Claude is still unsure, it writes a question with options and a pro/con debate. The user finalises every such question; nothing stays open. The same pattern applies to any confusion.

Built 2026-12-04 as `brain think` (judge task only), in calibration mode (measure only). See brain/README.md, "Teacher and student".

Status of the D-points:
- Agreed: D1 (calibration first, with safeguards), D3 (per-task "correct" definitions), D5 (weekly, 3-week window, minimum 50 items), D7 (reports update daily; the user answers on any cadence), D8 (numbers live in config; the user changes them).
- D4 agreed 2026-12-04: a thrown-away good item ("missed gem") counts as a severe mistake. Every report lists these items by name (config think.yaml `severity`); the numeric limit is set after calibration.
- D6 framework agreed 2026-12-04: pass after 3 weeks at 95% or more, then a 20% random audit; fall back to 100% below 90%; a separate rule per task; D4 overrides. Three zones agreed 2026-12-04: green at 95% or more (20% audit); yellow at 90–94 (50% audit plus a warning; all items of the weak source or category are checked; two yellow weeks in a row mean red); red below 90%, or 2 yellow weeks, or the D4 limit exceeded (100% check, then 3 green weeks to recover). All numbers are final only after calibration.
- D2 agreed 2026-12-04: each task has its own report card and its own zone. A per-source split is used only to find where mistakes come from (in the yellow zone), not as a separate rule. All D1–D8 are now agreed.

The user had set no cap on Claude calls per week.

**Why:** the user trusts Claude's accuracy, wants Ollama distilled from it, and wants to decide genuinely unclear cases themself.

**How to apply:**
- The code decides when to escalate; the small model never does.
- Questions go to a web-app page (CLAUDE.md: no artifacts), which the project-webapp session was asked to build.
- The claude CLI needed `/login` by the user (it said "Not logged in" on 2026-12-04).

Related: [[algo-trading-rnd-project]].

Later on 2026-12-04, these were built:
- Weekly summary: English first, then Hindi made from the checked English, piece by piece.
- Strategy cards: Claude checks them with the D3 checklist.
- A "derived idea" section on each card: our own hypothesis, kept strictly apart from the source facts, with its own report card `card_idea`. The user asked for this.

The daily run is Task Scheduler `TradingBrain-DailyThink` at 22:00 IST; the user chose daily.
