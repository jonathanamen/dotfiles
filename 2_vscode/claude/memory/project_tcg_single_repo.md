---
name: project-tcg-single-repo
description: tcg is its own built-in workspace repo (TCG- ids) holding engine, card data and the whole design record, split out of ltm 2026-10-26 (O-1539)
metadata:
  type: project
---

The trading card game lives in the private repo `tcg` (jonathanamen/tcg), a built-in workspace with id prefix `TCG`. On 2026-10-26, O-1539 split it out of ltm per `TDBI/docs/split-corpus.md`: 22 stories, 4 epics, 15 ADRs and SA-006 moved with their numbers kept (`000-O-971` became `TCG-O-971`), and `000-PRJ-0013` became `TCG-PRJ-0000` general. Engine code is in `game/engine/` (TypeScript), card data in `game-data/cards/`.

**Why:** citizen 000 wants one repo for the game, kept apart from the life corpus so a shipping product never carries it.

**How to apply:** game work targets `--workspace tcg`, never ltm. Decision numbers below 0019 were reused across corpora (July's `000-ADR-0004` was edom's), so never blanket-rewrite ADR ids. The tcg origin story 000-O-947 stayed in ltm's general project.
