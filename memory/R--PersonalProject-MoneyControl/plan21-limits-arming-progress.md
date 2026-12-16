---
name: plan21-limits-arming-progress
description: "Plan 21 (limits and arming) progress: steps 1-2 merged into main-dev 14 Dec 2026; all 4 steps merged into main-dev by 15 Dec (B01 #47, B05 #49, B08 #55, B19a #57); not yet on main"
metadata:
  node_type: memory
  type: project
  originSessionId: 5234a3c4-976b-48f4-a8e1-48c0b3dc23da
  modified: 2026-12-15T05:16:31.971Z
---

Plan `docs/handover/coding_agent_plans/21_limits_and_arming.md`: step 1 (B01, PR #47) and step 2 (B05, PR #49) were merged into main-dev on 2026-12-14 with the owner's yes. The owner asked for **step 3 (B08: no arming with the pilot off) on 2026-12-15**, as its own PR into main-dev. Step 4 (B19a, the worst-case tick) comes after that.

**Why:** each step touches the real-money path and needs its own owner yes before merge (DL-2026-12-11-07).

**How to apply:**
- Step 3 status (2026-12-15): built and pushed as PR #55 (check passed 09:33), waiting for the owner's yes. It took about 20 minutes, not 1.5–2 h: the `pilot_on` item reads `config.yaml` itself (`pilot_switched_on`), not `pilot_cfg`, so the conftest pilot-off setup was untouched. The estimate below was the original worry.
- Estimated 1.5–2 h. Most of it is test fallout: `tests/conftest.py` (`_real_money_pilot_only_where_asked`) sets `pilot_cfg` to None for every test not marked `pilot`. A required `pilot_on` pre-flight item then makes every arming test in `tests/test_live_gate.py` fail. Fix the setup so those tests still test their own interlocks; never loosen a test.
- Keep `test_the_ticket_check_is_attached_at_every_arm_even_with_the_pilot_off` and the gate's PILOT_OFF refusal.
- Before merging, merge the latest main-dev into the branch and push again so the full pre-push check runs on the merged result.

Related: [[moneycontrol-merge-routine]]
