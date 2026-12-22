---
name: feedback-tcg-engine-moves-with-design
description: every tcg story that changes a rule, card type, keyword, verb or number changes the engine and card data with a test in the same story
metadata:
  type: feedback
---

From 2026-10-26, any tcg design change also lands in `game/engine/` and `game-data/cards/` with a test before the story closes, and a rules change bumps the minor version in `game/engine/package.json` so the learner in `game/sim/` re-tests what it knows.

**Why:** citizen 000 wants the engine to stay current so it can test design assumptions; an engine behind the ADRs tests a game that no longer exists.

**How to apply:** include engine work in the clause pass of every decide or design story in tcg; if a decision cannot be built yet, say so in its ADR amendment row. The binding statement lives in `tcg/CONTEXT.md`, "The engine moves with the design", and card data changes go through the data-change skill. Related: [[project-tcg-single-repo]].
