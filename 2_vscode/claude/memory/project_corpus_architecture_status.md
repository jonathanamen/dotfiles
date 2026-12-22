---
name: project-corpus-architecture-status
description: E-0036 landed 2026-07-24/25; ltm, tdbi-corpus and corpus-template are all on the modern corpus architecture, verified 2026-07-25
metadata:
  type: project
---

**All four corpora are on the modern architecture** (`state/schema/` read layer, PRJ-ids, owner/phase/merge-lineage columns): first-company (the reference), ltm, tdbi-corpus and corpus-template. Epic E-0036 (Corpus Migration) landed 2026-07-24/25; the runbook is `TDBI/docs/corpus-migration.md`.

Verified 2026-07-25 against the runbook's Verify block: the read model builds on all four, every open story/epic project ref is a PRJ-id, `mv_backlog` joins cleanly, `projects.md` is a GENERATED view, and the TDBI test suite passed. corpus-template was verified by stamping a throwaway company end to end (`linter new-company`), which mints `{CODE}-PRJ-0000` correctly on the ADR-0040 model.

**Why:** the pre-conversion caveat is dead. A missing `state/schema/` or an empty board on ltm or tdbi is a real defect, not expected state, and read-layer or harness work can be demoed against any corpus.

**How to apply:** archived stories legitimately keep their old bare slug (`000-general`, `004-edom`); the O-1168 teardown made that permanent by design, so do not flag it. tdbi-corpus uses bare ids (`O-1`, `PRJ-0000`); ltm prefixes `000-`; companies prefix their 3-letter code. See [[project-linter-citizen-pattern]].
