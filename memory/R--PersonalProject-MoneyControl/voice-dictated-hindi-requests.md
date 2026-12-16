---
name: voice-dictated-hindi-requests
description: Owner dictates requests in Hindi by voice; transcription garbles technical words — restate the goal before building
metadata:
  node_type: memory
  type: feedback
  originSessionId: c891b28e-5a72-474c-be5a-e378b64e0fe8
  modified: 2026-12-15T07:14:27.122Z
---

The owner often dictates requests in Hindi by voice, and technical words come out garbled (15 Dec 2026: "रेज्यूमे डेटाबेस" meant the Railway database). That day I guessed the goal and built the wrong thing first (#61, a candle-only copy). What the owner actually wanted was a full restore of Railway's DB onto this PC, with the lab running 08:30-15:45 on it (#63).

**Why:** a wrong guess cost a merged PR and a second round of work.

**How to apply:** when a dictated request is ambiguous or has odd words, first restate the goal in 2-3 plain Hindi lines (what runs, where, on which data, when), and check it against earlier discussions (docs/handover, lab/CLAUDE.md) before building.
