---
name: feedback-pick-up-on-resume
description: run orchestrator pick-up the moment a chat starts working an already-active story, or its l0 never records and "c and p open" pushes nothing
metadata:
  type: feedback
---

When a chat resumes a story that is already active (for example, one moved from another machine), run `orchestrator pick-up <O-ID> --workspace <ws>` before doing any work in it. A story that is merely active is not claimed by this chat, so its l0 is not written, and "c and p open" then pushes no l0.

**Why:** on 2026-12-10, TCG-O-202 was resumed on another machine without a pick-up. The first "c and p open" carried no l0, and citizen 000 had to say it twice. "One request, one push" is the expectation.

**How to apply:** pick up as soon as he agrees to continue a story, then read where it stands with the corpus-l0-handoff skill. If a push ever reports l0 "nothing to commit" for a chat that did work, fix it inside the same request; never ask him to repeat the command. Related: [[feedback-interleaved-story-commit]].
