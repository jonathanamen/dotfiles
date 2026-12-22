---
name: feedback-adr-no-work-breakdown
description: ADRs record the architectural decision, never how the work is split into epics or stories
metadata:
  type: feedback
---

An ADR captures the architectural decision and its rationale only. Do NOT include language about how the work is broken into epics, which stories, or what ships when; that is a backlog concern and does not belong in the decision record.

**Why:** citizen 000 struck a "delivered as three epics; only Console ships this session" sentence from an ADR Goal, saying work-splitting "doesn't matter in an ADR."

**How to apply:** keep work breakdown out of the decision narrative only: Context, Problem, Goal, Options and Solution state the decision. The ADR template does have homes for decomposition (the `Related Build Stories` section and the `epic_id` frontmatter), so it is not "no epics anywhere", it is "no epic or story splitting prose in the narrative". The rule also lives in the template's "HOW TO WRITE THIS ADR" block at `TDBI/templates/architecture-decision-record.md`, so it applies grid-wide.
