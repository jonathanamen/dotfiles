---
name: feedback-close-needs-l1b-units
description: every orchestrator close evidence file is JSON whose units array IS the evidence (trigger, why, what in the eight types); no body
metadata:
  type: feedback
---

Since O-1570 (ADR-0021 as amended), the evidence file passed to `orchestrator close <O-ID> <file>` is JSON with `units`, `citizen`, `commit_tooling`, `commit_corpus`, and NO `body`: the units are the story's whole record in memories l1. A plain-text or unit-less file is refused before anything is deposited. Each unit is `{"unit_type", "why", "what"}` plus optional `trigger` (what in the last outcome raised it), `trigger_unit` (its id, `<O-ID>-<n>`, must resolve) and `emitted_by` (who SAID it: 000 or 001; defaults to the citizen). The types are the eight: decision, built, discussed, tangent, feedback, fact, question, divergence.

**Why:** the units replaced the prose body, so a thin unit set is a thin permanent record; l0 is deleted once the close consolidates it. Citizen 000 called this the most important system in tdbi: an accurate historical record cannot be recreated.

**How to apply:** distill the units from the story's l0 chat with the corpus-l1-memory skill, why before what, in the order things happened, with 000's corrections and confirmations as `feedback` and departures from the plan as `divergence`. Check the file has a non-empty `units` key before launching the close.
