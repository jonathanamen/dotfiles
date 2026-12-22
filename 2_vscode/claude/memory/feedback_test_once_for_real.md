---
name: feedback-test-once-for-real
description: run the one solid end-to-end test through real entry points, never skip it for awkward setup, then stop re-checking
metadata:
  type: feedback
---

Two halves of one rule. **Never skip the first genuine end-to-end test of a new capability,** even when it needs an awkward setup, and on the liquid grid every story is tested after it is coded, before push, through its real entry points (the ones a user would reach it by), not only the unit suite. **Then stop:** once a change has one credible verification, do not chain extra diffs, re-reads, second test runs or git-status re-checks "just to be sure". "Check less things. We are spending more time checking than building."

**Why:** on 2026-07-08 the work-realm/company-stack feature (E-0020) nearly shipped without its awkward real test (it needed a throwaway testco workspace); running it caught a real bug (workspace-prefixed O-ID parsing broke story registration) that would have fallen over on the first real company work. On O-1366 (2026-08-17) a real-entry-point run caught an inline exit-code check reporting 0 for a command that exited 1, a false pass. Separately, verification has a real time and token cost, and repeated confirmatory passes on an already-proven change were spending more than the build.

**How to apply:** do the inconvenient setup and run the real thing; do not substitute logic-level checks for the first true pass. After one good test, move on, and save deeper verification for an actual reason to doubt (an error, an unexpected diff, his doubt). This sits inside the loop's mandated verify step in `CLAUDE.md`, never replacing it. Related: [[feedback-dont-overstate-progress]], [[feedback-conserve-tokens]].
