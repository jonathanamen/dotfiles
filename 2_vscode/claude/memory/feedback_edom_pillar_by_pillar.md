---
name: feedback-edom-pillar-by-pillar
description: large surface edits across EDOM's 8 pillar files go one pillar at a time with review per pillar, never one bulk pass across all files
metadata:
  type: feedback
---

Any migration-style change that touches multiple EDOM pillar docs (00-07) is done one pillar at a time: run the change on a single pillar file, show what changed, get review, then move to the next. Never run one script or edit pass across all affected pillar files at once.

**Why:** set as "one commit per pillar" during the O-586 tagging pass and reconfirmed for O-684 sizing ("reviewed pillar by pillar instead of one giant pass"). Citizen 000 wants to see the change in stages rather than one huge diff, given how large and load-bearing the pillar files are (some 1,600 to 1,800 lines).

**How to apply:** applies to any story touching 2+ pillar files (re-binds, tag passes, explode-bank population, renumbering). Write the transform once (a script or mapping is fine), but apply it per pillar file, present that pillar's result, and wait before touching the next. Related: [[feedback-dt-checkpoint-format]], [[project-ddr-authoring]].
