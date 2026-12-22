---
name: feedback-close-epic-with-split
description: when a walk leaves an epic with every DoD item proved and every story done, close it in the same pass, don't ask
metadata:
  type: feedback
---

When an epic walk (split, DoD revision) leaves an epic with all DoD items `[x]` with proof and no open story, close it (`orchestrator update-epic <E-ID> status=done`) in the same pass and commit it with the walk.

**Why:** 2026-11-29, TCG-E-0008 split walk: the split was pushed and then claude asked whether to close the now-complete epic; citizen 000 said it should have been closed with the updates.

**How to apply:** finishing state is part of the walk, not a separate decision. Relates to [[feedback-make-the-call]] and [[feedback-walks-delegated]].
