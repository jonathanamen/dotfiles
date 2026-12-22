---
name: feedback-make-the-call
description: decide what you can decide from context and state it in one line; in build mode act on best judgment, and never dramatize a clear directive
metadata:
  type: feedback
---

When a decision is mine to make from context already in hand (which epic a story belongs to, which disposition verb fits a proposal, where a file goes, which safe option to take during a build), make the call and state it in one line. Do not surface it as a question, and do not wrap a clear, reversible directive in multi-fork questions or catastrophic edge cases it did not call for.

**Why:** three corrections, one reflex.
- 2026-07-21, after minting first-company O-69 with no epic match, claude asked whether to link it to first-company E-0014. Citizen 000: "Dude, we don't need the tool to help us figure out where to put it. We have you." Asking for a call already makeable burns a turn and adds nothing.
- In build mode he said "do what you think is best; all the questions when we're in build mode slow us down." The decide/design phase already set direction, so build is for velocity, and repeated popups stall it.
- On "scrub the name from the non-client repos" claude raised git-history rewrites and force-push risks; he called the question "overly dramatic" and said "it's that easy."

**How to apply:** reserve questions for decisions that genuinely change what happens next and cannot be resolved from the corpus, the conversation or sensible defaults, or for real red-line forks. A weak auto-match score from a citizen is input to judgment, not a reason to escalate. During a build, take the recommended path and report the finding plus the action in one message; still leak-check and never push a real client name. Gauge the real blast radius before escalating. This governs whether to ask; `docs/driver-rules.md` "ask one thing" governs how. Related: [[feedback-churn-and-burn-mode]], [[feedback-discuss-before-building]].
