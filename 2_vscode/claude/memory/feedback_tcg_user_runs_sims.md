---
name: feedback-tcg-user-runs-sims
description: in tcg tuning citizen 000 runs the simulations on the bench; claude changes the engine and cards only
metadata:
  type: feedback
---

During tcg tuning (TCG-O-986 onward), citizen 000 runs every simulation batch himself on the tuning bench. Claude updates the engine and the card data, runs the engine's unit tests, and stops; it does not run sim batches or regenerate reports.

**Why:** he interrupted a batch run on 2026-10-30 ("I want to run the simulations. I just need you to update the engine and the cards"); learning to drive the bench is his, and the reports are his evidence.

**How to apply:** after an engine or card change, build, run `node --test`, say the change is in, and leave the bench and its reports alone. Related: [[feedback-tcg-engine-moves-with-design]], [[user-surfaces-not-cli]].
