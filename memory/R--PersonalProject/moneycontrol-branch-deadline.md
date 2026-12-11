---
name: moneycontrol-branch-deadline
description: MoneyControl conflicting branches (r5-fixes etc.) must be resolved and merged by Fri-Sat 11-12 Dec 2026
metadata:
  node_type: memory
  type: project
  originSessionId: df05c99a-4d09-4595-897d-d1b24250d917
  modified: 2026-12-07T08:53:25.035Z
---

User decision 2026-12-07: the MoneyControl branches that conflict with today's code (r5-fixes 30 commits of real-money
safety, claude/intelligent-kowalevski-d03b20, agent-work, RahulKumar/chat-practice-live, RahulKumar/clever-bhaskara-5e5460,
train-ai, claude/angry-merkle-ff2e3a, feat/risk-engine) were not resolved on 7 Dec; "इसे Friday, Saturday तक resolve कर
देना" = resolve by **Fri 11 / Sat 12 Dec 2026**.

**Why:** they hold real work (real-money safety, auto-trader session rules, AI research loop, chat practice data) that
is not on main; rushing real-money conflict resolution on 7 Dec was judged too risky.

**How to apply:** some may be superseded by later work: check each with `git merge-tree` and by feature (tests that
exist on the branch but not on main) before porting. Every merge still follows [[daily-5pm-push-merge]] (tests green,
no conflicts left, real-money changes confirmed with the user). On 7 Dec main received fix/review-findings,
fix/accounts-security and research/nse.
