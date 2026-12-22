---
name: project-edom-deployment-tiers
description: EDOM deployment-tier redesign (T18/O-758) is a value-ranked DT ladder; clause re-tag done, DT rebalance and Pillar 07 rewrite next
metadata:
  type: project
---

ADR-0026 was rewritten on 2026-07-06 from the thematic eight-stage model (Charter to Sustain, sorted by theme) to a **value-ranked depth-band ladder**: each clause is placed by value or impact per dev-hour, with two overrides, **dependency** (a prereq jumps to the first tier that needs it) and **table-stakes** (long-established practice stakeholders assume). Tiers are cross-pillar; capabilities span tiers; DT-0 is substrate (engine), DT-1 to DT-8 the maturity ladder; names are emergent (DT-1 Declared to DT-8 Self-renewing).

**Done:** clause re-tag complete across Pillars 00-06 on DT-1 to 8; SA-002/DM-002 re-folded; dependency-order lint clean (2383 clauses all DT-1 to 8; remaining inversions are by-design configurable-gate forward refs). Six model bugs found and fixed, logged in `private-projects/004-edom/deploy/model-tiering-smell-log.md`. The root pattern: **registries/EPR were mis-tiered late; a registry is a record-store (ORS dim/fact), so it lands where its first record appears, not at its governance tier** (EPR to DT-2, S&P Registry existence to DT-1, etc.). Distribution is front-loaded long-tail (DT-8 only 52 clauses, about 2.5%).

**Next, in order:**
1. **Rebalance the DTs.** The distribution is lopsided against ADR-0026's effort-balanced target of about 330 units per tier (DT-1 to 5 heavy at about 300 each, DT-7/8 thin). Jon flagged this.
2. **Pillar 07 restructure,** the authoring half of O-758: DT-0 substrate article, tier table from 4 to 9 (DT-0 to DT-8), deploy steps, tier assessments. Pillar 07 still carries old four-tier tags.
3. **Regenerate** `deploy/deployment-capability-matrix.html` from the real tags (Jon asked for this).
4. Close O-758.

Method that worked: atomic per-clause judgment; pause on any whole-article-uniform chunk and try to fracture it; "reason is truth, words are not" (place by dependency and value, not by what the clause text claims). Tooling was `retag.py`, `verifygeneric.py` and `deplint.py` in a scratchpad. Commit cadence was a direct per-pillar commit and push, the rare exception Jon granted for large stories. See [[project-ddr-authoring]], [[feedback-dt-checkpoint-format]], [[feedback-edom-pillar-by-pillar]].
