---
name: feedback-tcg-amend-dont-mint
description: tcg design changes during the first full game design are ADR amendments inside the current story, never new decide stories
metadata:
  type: feedback
---

Until the first full tcg game design is finished, a design change found mid-story is an amendment to the existing ADRs, made inside the story in flight. Do not offer to mint a decide story for it (2026-10-31, while TCG-O-1009 absorbed the loot package, tier re-size and enrage clock).

**Why:** citizen 000 will run a merge pass afterwards that folds every amendment into a clean set of ADRs for the game's first version, so separate stories only add overhead.

**How to apply:** walk the change, amend the ADRs it touches with Amendment Log rows, build the engine piece, and record it in the current story's description. Related: [[feedback-finish-or-drop]], [[feedback-tcg-engine-moves-with-design]], [[feedback-amendments-walked-in-chat]].
