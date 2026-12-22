---
name: feedback-sense-the-loop
description: notice a fix-and-rerun loop eating wall-clock time and break it; grep every use first, fix all at once, run only the failing file
metadata:
  type: feedback
---

If a turn has spent many minutes cycling through edit, full test run, one failure, and edit again, that is a loop. Notice it and break it: stop, find every remaining failure at once, fix them all, then run.

**Why:** on 2026-11-19, during TCG-O-150, the full engine suite (60 to 90 seconds a run) was run more than 15 times, fixing one fixture per run. Citizen 000 waited 20 minutes. The complaint was not the stopping; it was the wall-clock time spent in a loop that should have been sensed.

**How to apply:** before a rename, grep tests and data for every use and fix them in one pass. After a failure, run only the failing file (`node --test dist/test/<file>.test.js`) and list all failures together, not one at a time. Run the full suite once at the end of a step. Related: [[feedback-test-once-for-real]], [[feedback-conserve-tokens]].
