---
name: feedback-story-proposal-name
description: every story proposal shows a Name row and the mint passes it as name=, never left to add-story's derivation
metadata:
  type: feedback
---

Every story proposal table carries a **Name** row, and the mint passes it as `name=` to `orchestrator add-story`.

**Why:** on 2026-11-30 citizen 000 saw no story name in a proposal (O-1593, and the l0 union-merge story after it). add-story derives a name from the description up to its first colon when none is given, so the name was never shown or approved.

**How to apply:** short, plain name in the proposal; file with `name="..."`. Related: [[feedback-finish-or-drop]].
