---
name: project-research-file-convention
description: calling_citizen field convention for ltm research files and templates
metadata:
  type: project
---

Research files in ltm/corpus/research/ use `calling_citizen` (not `citizen`) to record who requested the file.

**Why:** "citizen" was ambiguous between author and requester. "calling_citizen" says whose research it is, not who typed it.

**How to apply:** use `calling_citizen: "000"` for files citizen 000 requested; future citizens producing research artifacts use their own number. The template ltm/templates/research-interview.md carries the convention, and the existing files (O-289-1.md, O-307-1.md, O-396-1.md) were corrected to `calling_citizen: "000"`.
