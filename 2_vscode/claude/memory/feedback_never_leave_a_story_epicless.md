---
name: feedback-never-leave-a-story-epicless
description: no story should land epicless; surface a few candidate epics and let 000 pick, never auto-file and never default to Slop
metadata:
  type: feedback
---

Every story gets an epic at mint. When the resolver does not place one, surface two or three candidate epics with a one-line reason each and let 000 pick. Do not auto-file, and do not leave it epicless.

**Why:** too many stories were landing with no epic, and before that they were landing in Slop. Both make the backlog lie about where work lives. Slop is the last resort per 000-ADR-0032, not a default, and epicless is worse than Slop because nothing surfaces it at all. 000 wants the choice, not the system's guess.

**How to apply:** after any `add-story`, check whether the story landed in an epic (grep the l2 epic files, or read the epic-index counts). If not, propose homes from the project's existing epics and link with `orchestrator --workspace <ws> link-epic <O-ID> <E-ID>` once 000 picks. Prefer the epic whose description actually covers the work over the catch-all. Related: [[feedback-new-epic-folds-into-roadmap]], [[feedback-story-proposal-name]].
