---
name: feedback-style-asks-smallest-literal-change
description: on visual or style asks make the smallest literal change and let 000 iterate; do not infer a whole design pattern
metadata:
  type: feedback
---

When citizen 000 asks for a look or styling change, make the SMALLEST LITERAL change he named and stop. Do not infer a whole design pattern from a short visual ask.

**Why:** on 2026-09-09 (O-1478, the harness People subtab) this cost two backouts in one story. He said "check the style guide for look and feel" and claude restyled card internals (selects, pills, id links); he meant the section header treatment. He then said "give the same treatment to each person card" and claude applied the canonical `.proj` card pattern (radius, padding, head/body split, indented body) when he wanted the blue accent outline and uppercase bar from the section header settings: "I think you back that out. What I wanted is the blue coloring etc." A third pass invented dotted-vs-solid borders to encode filled-vs-empty and he replaced it with "just both solid lines. Matches style guide."

**How to apply:** change the one property he named, run it, and let him look. A visual ask is cheap to iterate and expensive to guess at; he is looking at the screen and will say the next thing. Where a real design-system rule applies (joining a shared selector instead of copying it), follow it, because that is correctness rather than taste. Related: [[feedback-discuss-before-building]], [[feedback-make-the-call]].
