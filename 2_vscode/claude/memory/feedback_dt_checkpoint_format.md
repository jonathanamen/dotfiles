---
name: feedback-dt-checkpoint-format
description: EDOM pillar retag checkpoints (T18/O-758) are reported grouped by new DT tier, not by article
metadata:
  type: feedback
---

When presenting a per-pillar retag checkpoint in O-758 (the ADR-0026 DT re-tag across EDOM Pillars 00-07), group the summary table by the new DT-# tier assigned, not by article number.

**Why:** after the Pillar 04 checkpoint (grouped by article: 04.01, 04.02, ...), citizen 000 asked for DT-# grouping going forward.

**How to apply:** for each remaining pillar, build the checkpoint table with one row per DT tier (DT-0 to DT-8) showing which articles and sub-articles landed there and the clause count, rather than one row per article showing its tier. See [[feedback-edom-pillar-by-pillar]] for the per-pillar cadence this format sits inside, and [[project-edom-deployment-tiers]].
