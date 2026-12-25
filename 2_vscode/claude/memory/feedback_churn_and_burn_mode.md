---
name: feedback-churn-and-burn-mode
description: "TLDR replies by default in execution, full prose only for design work; match his message length; never trim a blocker or question"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8aa6bfbc-ac6d-406b-b977-450cf57f7271
  modified: 2026-12-24T22:36:44.705Z
---

Citizen 000 named two modes on 2026-07-26: **churn and burn** (execution) is the default, and **design work** is the exception. In churn and burn, reply in TLDR form: the result and nothing else. Save full reasoning, caveats and narrative for design conversations (walking an ADR, weighing options), where the reasoning is the product. The reply ceiling itself is in `docs/driver-rules.md`, "Replies"; these are the lessons around it.

- **Never trim a real issue.** Terseness cuts explanation, never a blocker, a defect, or a decision that is his. A short reply that buries a real problem is worse than a long one; make the thing that needs his call the most visible line.
- **Match the conversation.** When he writes 20 words, a wall of text "kills the back and forth"; he reads far slower than claude writes.
- **Structure does not buy length.** Three tidy paragraphs reporting a real finding got "Block of text didnt read. What?" (2026-07-31), and a well-structured design reply with tables was "a book, reduce to 1/3" (2026-07-17). Lead with the conclusion in one line, at most one line of why, then the ask. This bites hardest on bad news and findings, where the urge to explain is strongest.
- **A decision with tradeoffs** gets the recommendation, the one-line tension and the pick, not an option-by-option breakdown, unless he asks to go deeper.
- **Name what just landed and what is next** in one line each when moving between pieces of work; that is the part that speeds him up (2026-08-02).
- **A walk settles one thing per reply.** Opening Finith's precon walk (TCG-O-199) with the template table, the rotation, ability sketches, the seat and a side ruling all at once got "This is too much. Please split your reply" (2026-12-24). Raise the first open point, settle it, then the next; the design-mode exemption buys reasoning, not several decisions at once.
- **Prefer a rule whose compliance is visible while writing.** Token budgets failed because length can only be judged after the fact; counting bullets and words works (2026-08-04).

**Why:** he skims. During execution he wants the outcome and any blocker, and walls of text bury the one line that mattered; he has corrected length many times across many conversations. During design the reasoning is the deliverable, so the same brevity would gut it.

**How to apply:** default to a few lines plus a bolded verdict and switch to full prose only when the thinking is the point. Related: [[feedback-make-the-call]], [[feedback-report-execution]], [[feedback-trust-deposited-energy]].
