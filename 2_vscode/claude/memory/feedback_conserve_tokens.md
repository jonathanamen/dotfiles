---
name: feedback-conserve-tokens
description: do it right and small the first time; plan the minimal correct action and never dump large output into chat to survey scope
metadata:
  type: feedback
---

"CONSERVE TOKENS - DO IT RIGHT AND SMALL THE FIRST TIME." Plan the smallest correct action before acting, rather than exploring, dumping large output, or iterating toward the right approach through trial and error. Never let a long enumeration (every story line across every epic, a whole file) land in the chat just to survey scope: "Dude 7k tokens.... this is fucking insane what are you doing?"

**Why:** one stretch of work repeatedly burned tokens on exploratory dumps, redundant verification and avoidable retries: 25% of a context on a file-move mistake, a 7k-token story-list dump, repeated re-verification. A 150-line grep result is pure waste once the count or shape is known; he pays for it in tokens and reading time, and it informs nothing a count or short summary would not.

**How to apply:** before running a command, ask whether the result must be read in full or only counted or checked. Redirect big output to a scratch file and grep or count against it, or use count mode or a head limit. Batch bulk work over many similar items (writing a `why` for 150 stories) into one script or batch update without printing the intermediate list back. Related: [[feedback-test-once-for-real]], [[feedback-sense-the-loop]], [[feedback-churn-and-burn-mode]].
