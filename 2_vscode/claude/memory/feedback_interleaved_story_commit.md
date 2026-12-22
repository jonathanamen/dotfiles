---
name: feedback-interleaved-story-commit
description: how to build and close a second story in the middle of an unfinished one without mixing the commits
metadata:
  type: feedback
---

Citizen 000 will sometimes mint a story mid-build and ask for it to be built, committed and pushed before returning to the story already in flight (2026-09-21: O-1504 landed in the middle of O-1492). He asks for the changes to be "tracked" so the two commits stay separate.

**Why:** the two stories touch overlapping files (O-1492 and O-1504 both edited `citizens/work/005-orchestrator.py`), so separating by file path does not work, and a single commit would make neither story's diff readable as its own record.

**How to apply:**
1. `git diff > <scratchpad>/<story>-wip.patch` first, as a recovery copy.
2. `git stash push -u -m "<O-ID> WIP: <what>"`, leaving a clean tree at HEAD.
3. Build, verify, emit evidence and close the interleaved story normally.
4. `git stash pop`. Overlapping edits in different regions of one file merge cleanly.
5. Re-run the generators (`tools/generate_shims.py`, `generate_tools.py`, `generate_citizens_md.py`): the stash restores the old generated files and drops the interleaved story's job from them. Confirm the declarations count covers both.
6. Re-run the parked story's tests before continuing.

Do not try to split with `git add -p`; the generated files alone make it unreliable. This is for a close; an open push ("c and p open") carries every edited file and holds nothing back, per `docs/driver-rules.md`. Related: [[feedback-one-story-at-a-time]], [[feedback-pick-up-on-resume]].
