---
name: project-mtg-small-features-epic
description: ltm 000-E-0032 Small Feature Additions (mtg) is a standing catch-all; keep it active even when every story is closed
metadata:
  type: project
---

ltm epic 000-E-0032 "Small Feature Additions" (project mtg, 000-PRJ-0005) is a permanent catch-all for small deck-builder changes. Citizen 000 said on 2026-10-04 to leave it active, not mark it done when its stories run out.

**Why:** small mtg asks keep arriving and get filed straight into it; a done epic makes add-story refuse without --allow-closed-epic, and the status lies about the bucket's purpose.

**How to apply:** after closing its last open story, check its status and set it back to active (`orchestrator --workspace ltm update-epic 000-E-0032 status=active`) if anything derived it to done; never propose closing it. Related: [[feedback-never-leave-a-story-epicless]].
