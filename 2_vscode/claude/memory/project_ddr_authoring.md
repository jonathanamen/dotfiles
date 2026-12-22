---
name: project-ddr-authoring
description: EDOM Deployment Decision Register (O-684) authoring policy, format and scale; the multi-story Pillar 07 explode bank
metadata:
  type: project
---

The EDOM Deployment Decision Register (`ltm/private-projects/004-edom/deploy/deployment-decision-register.md`) is O-684, the "explode bank" build. It is a standalone deploy artifact, not a pillar article, and the authoritative decision gold that dephandler compiles `dim_choice` and `fact_decision` from (it supersedes ADR-0025's original "Pillar 7 markdown pick-data" surface, captured in the ADR-0025 amendment).

**Scale:** about 700 decision slots across all 8 pillars (00=1, 01=188, 02=91, 03=47 done; 04/05/06/07 remaining, 04 and 07 the largest). Genuinely more than one story's work.

**Default-depth policy (citizen 000's call, 2026-07-05):** sensible defaults from domain convention for the obvious slots (governance booleans to Yes, standard sprint/window values); net research only for lesser-known but important firing or threshold values. Not every threshold gets researched.

**Format (locked):** DT-primary, then pillar, then article. Two tables per article: a decision table (Clause link, Decision label, Shape, Options 🔓, Default 🔓, Fires) and a firing-detail table for `⚡` slots only (Tier, Cmp 🔒, Value 🔓, Event 🔒, Book 🔓, Sev 🔓). The Clause column links to `<a id="clause_id">` anchors added into the pillar docs (scratchpad script `add_anchors.py`, idempotent; one anchor per decision slot, binding not `-`). No fact-table nulls: inert slots compile sentinels (comparator `na`, event_type `none`, fires_book `BK-NA`, severity `none`, priority 0). Do anchors and authoring one pillar at a time per [[feedback-edom-pillar-by-pillar]].
