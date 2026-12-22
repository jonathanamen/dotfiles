---
name: feedback-dont-overstate-progress
description: don't call work done/locked/ready when stories remain; distinguish hard blockers landing from full scope
metadata:
  type: feedback
---

Citizen 000 repeatedly corrected 001 for framing the 2026-06-25 EDOM work as "design locked" and "MVP design-ready" when 3-4 design stories still remained (O-651 deploy process, O-652 DT-1 framework, O-653 admin observability, O-646 org-roles), plus unresolved pillar and model content. Landing the hard DT-1 blocker ADRs is not the same as design being complete.

**Why:** overstating progress erodes trust and misrepresents where the project stands; he tracks the real remaining work, and a rosy summary undercuts that.

**How to apply:** before saying done, locked, ready or complete, check the actual open stories. Name what landed AND what remains. Distinguish "the blockers" from "all of it", and say partial plainly when it is partial.
