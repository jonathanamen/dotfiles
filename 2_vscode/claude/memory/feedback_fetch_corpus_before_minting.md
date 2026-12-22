---
name: feedback-fetch-corpus-before-minting
description: git fetch the target corpus and confirm it is level with its remote before minting any story or epic ID there
metadata:
  type: feedback
---

Before minting a story or epic in a corpus, `git fetch` it and confirm HEAD is level with `@{u}`. Orchestrator IDs are max+1 over the LOCAL state, so a clone behind its remote hands out IDs another machine already used.

**Why:** 2026-10-20, ltm: 000-O-949 to 963 were minted while the clone was 13 commits behind; another machine had already closed 000-O-949 and 950. It was caught only at push, and the fix was a reset to the remote and a full replay (the stories became 951 to 965). Citizen 000 believed the corpus was pulled, so do not rely on that; check it.

**How to apply:** first thing when a story routes work into a corpus, alongside reading its CONTEXT.md. Related: [[feedback-clean-tree-is-not-pushed]].
