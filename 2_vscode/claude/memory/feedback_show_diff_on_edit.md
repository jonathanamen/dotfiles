---
name: feedback-show-diff-on-edit
description: never diff a walk draft or table; reprint the full new version clean (bold what changed in tables); a diff only for a small edit to file text
metadata:
  type: feedback
---

Default to the full new version, reprinted clean. In a table, bold the changed cells. A diff is only for a small edit to text already written in a file, and even then it shows changed phrases only, never whole before-and-after paragraphs, and never in a ```diff code block (it does not wrap).

**Why:** the 000-ADR-0004 walk (2026-10-23) asked for diffs; the 000-O-979 walk said "just reprint" an unwritten draft; O-1573 (2026-11-24) refused "the whole thing vs the whole thing". On 2026-11-30 (TCG-O-146) he twice rejected diffs: for the tcg roadmap ("just show me your new version and highlight your changes") and for revised ADR items ("tired of trying to read those changes, tedious, just report the new decisions").

**How to apply:** walk drafts, revised decisions and authored tables are a clean reprint, with changes in bold where it helps. Reserve diffs for one-line file edits. A story report is a file table with counts, never a diff, per `docs/driver-rules.md`.
