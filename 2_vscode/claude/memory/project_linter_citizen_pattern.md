---
name: project-linter-citizen-pattern
description: linter's grep-then-edit pattern for propagating grid-approved changes, observed in the sessionmanager to herald rename
metadata:
  type: project
---

When a grid-approved change (a rename, a convention update, a schema change) is made, propagating it runs:
1. Grep every file for every reference to the old term.
2. Categorize the hits: live references against legitimate historical mentions (history logs, examples).
3. Edit every live reference.
4. Grep again to confirm zero unintended occurrences remain.

**Why:** Jonathan observed this pattern during the sessionmanager to herald rename (2026-05-22). Claude performed the role naturally, and it matched what linter should do formally: linter "holds the code in her hands and searches for all changes necessary when the grid approves a change."

**How to apply:** linter is active and carries this as its `grep-edit` job; reach for it before a hand sweep, and keep grep, categorize, edit, verify as its shape. Related: [[feedback-strip-dead-language]].
