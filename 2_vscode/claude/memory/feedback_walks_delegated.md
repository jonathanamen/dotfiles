---
name: feedback-walks-delegated
description: citizen 000 delegates epic and project walks to the driver; draft the sections from the record and report, and dry-run every close
metadata:
  type: feedback
---

Epic and project walks (shell sections, splits, DoD) are drafted by the driver from the epics, projects and story text, written, linted, committed, then reported; citizen 000 corrects after.

**Why:** 2026-11-29, TCG-E-0008 split and TCG-PRJ-0002 walk: "I think you can do these for us", "just do the project walk yourself I don't need to do it"; he was decisioned out after the stack architecture work.

**How to apply:** still surface genuine design calls (naming, scope that changes what gets built), but never ask him to approve walked prose section by section; the corpus-state-walk skill points at the templates. Also run `orchestrator close --dry-run` before every close, so a gate block never deposits units first and forces a hand-trimmed retry (he flagged this the same day). Relates to [[feedback-close-epic-with-split]].
