---
name: feedback_tcg_bulk_draft_fills
description: "tcg set fills are drafted whole, priced, into tooling/drafts for a later review; never re-walk what a registry already settles"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8aa6bfbc-ac6d-406b-b977-450cf57f7271
  modified: 2026-12-26T02:43:34.705Z
---

When a tcg story fills many card slots, draft every card at once, priced clean by the build checker, into `tooling/drafts/<story>/` with a readable grid, and leave absorbing for after citizen 000's review. Do not walk the cards batch by batch, and do not walk a class's rotation: `playstyles.json` already settles it, so build to it.

**Why:** citizen 000, 2026-12-26, in TCG-O-188: "Why are we making his rotation?" when Warrick's tankmage rotation was put up for a yes, and then "Just draft all the cards. I'm not sure when I'm going to look at them but I'm kinda tired of looking at cards."

**How to apply:** for a fill or any many-card batch, walk only what is genuinely open (a rule conflict, a layout pin), then draft and price everything, and report the draft's location and its open questions. Precons, being one deck walked with 000, are still walked [[feedback_churn_and_burn_mode]] [[feedback_tcg_user_runs_sims]].
