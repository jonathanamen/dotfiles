---
name: feedback-no-hardwrap-markdown
description: never hard-wrap markdown prose; one line per paragraph, because 000's preview renders every source newline as a line break
metadata:
  type: feedback
---

Write markdown with **one line per paragraph**. Never hard-wrap prose at 80/95/100 columns, in any repo.

**Why:** 000's markdown preview renders a line break at every source newline, so a hard-wrapped paragraph reads as broken mid-sentence on the surface he actually reads it on. He raised it twice on 2026-08-27; it was not a stray character or a CRLF problem (the files were clean LF). The wrap itself is the defect.

**How to apply:** one line per paragraph and per list item, however long. Tables, fenced code, headings, blockquotes and frontmatter are untouched. Anything that GENERATES markdown needs its templates unwrapped too, or the wraps come back on the next run; that caught both fantasy football board scorers. As of 2026-08-27 the fantasy-football project was converted (19 files), and roughly 93 more in `ltm` and 36 in `TDBI` were still wrapped, 22 of the ltm ones under generated dirs (`state/l2`, `state/l3`, `config`) whose templates need the same fix. Related: [[feedback-churn-and-burn-mode]].
