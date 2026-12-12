---
name: daily-5pm-push-merge
description: "User rule - by 5 PM every day all work must be resolved, finally pushed to git and merged into main without conflicts, A2A resolved"
metadata:
  node_type: memory
  type: feedback
  originSessionId: df05c99a-4d09-4595-897d-d1b24250d917
  modified: 2026-12-07T08:37:30.849Z
---

User rule (2026-12-07, in Hindi): "5 बजे तक सारी चीज़ें गिट पे पुश हो जाए ... 5 बजे तक सब कुछ रिजॉल्व होके गिट पे फाइनल पुश हो
जाना चाहिए और मेन में मर्ज भी हो जाना चाहिए विदाउट कॉन्फ्लिक्ट। और A2A भी रिजॉल्व हो जाना चाहिए।" Plan the day's work so it
finishes before 17:00.

**Why:** user wants a clean, merged, backed-up state at the end of each working day, without having to remind Claude.

**How to apply:**
- Schedule work backwards from 17:00: finish code and A2A review findings by ~16:15, tests green, then merge, then push.
- Merge into `main` only when the merge is conflict-free and the project's tests pass on the merged result; never
  force-push; never resolve a conflict by dropping someone's work silently. If a branch cannot merge cleanly by 17:00,
  push it as-is and report the blocker in Hindi instead of forcing it.
- MoneyControl (since 11 Dec 2026, see [[moneycontrol-branch-roles]]): the 17:00 merge target is **`main-dev`** (staging);
  `main` is production and gets main-dev only with the owner's explicit yes. Older note: `main` may deploy to Railway and touches real money (Paytm), so confirm with the user before merging
  real-money changes. 2026-12-07 the user approved merging fix/review-findings, fix/accounts-security and research/nse
  (+deploy); approval was for that day only, ask again next time.
- "A2A" in MoneyControl = the agent-to-agent review rounds (challenger findings in commit messages/DECISIONS.md).
Related: [[daily-4pm-github-backup]].
