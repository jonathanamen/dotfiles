---
name: feedback-discuss-before-building
description: on complex content, taxonomies or non-obvious scope, surface the approach and get alignment before the first write; context alone is not enough
metadata:
  type: feedback
---

On non-trivial work, having context is necessary but not sufficient. Citizen 000's thinking should shape the output, not review it after the fact. Three cases have been corrected:

- **Moving straight from one task into code for the next.** After finishing one task, claude announced the next and started writing files with no discussion. One sentence of "here is what I am thinking" is enough, but it comes before the first tool call that writes anything.
- **Structured content (EDOM pillars and similar).** Building a full pillar from a stub spec and presenting it for reaction is the wrong order. Scope (stub or full), angle and depth are his decisions: surface the structure and key framing first, then build.
- **Taxonomies and classifications.** T10 (the mtg arch-theme picker) was coded with 6 wrong arch-themes before any design talk, which forced a full refactor. Categories, labels and slot structures encode design intent that cannot be derived from code. Present a proposed table and get explicit approval; "show me what you think that looks like" is the signal to present, not to build.

**Why:** he wants to take part in shaping the work, and discussion catches wrong assumptions before they become rework.

**How to apply:** the bar is non-obvious scope or design intent. A clear, bounded directive still gets direct execution per [[feedback-make-the-call]]. Creative world design has its own order in [[feedback-story-first-machinery-after]].
