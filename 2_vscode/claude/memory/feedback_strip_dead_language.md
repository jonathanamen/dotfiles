---
name: feedback-strip-dead-language
description: when a decision renames or removes a concept, strip the old term from every live passage of decided ADRs, SAs, stories and docs, not just amend
metadata:
  type: feedback
---

When a term dies (commander renamed adventurer, the boon area dissolved, the campaign log dropped), swap or strip it everywhere it appears in live text: ADR Context, Problem, Goal and Options included, SA bullets, story descriptions, project docs. Only amendment logs (which record the change) and research rows citing another game keep the old word.

**Why:** leftover dead language made claude hallucinate during the 000-O-969 walk (2026-10-24), and citizen 000 does not review every area at this grain, so stale terms propagate silently into later builds.

**How to apply:** after any rename or removal decision, grep the workspace for the old term and clean every hit in the same story. Related: [[feedback-fix-everywhere-not-just-visible]], [[project-linter-citizen-pattern]].
