---
name: feedback-report-execution
description: a story report states what changed and what the checks say; never re-justify decisions the ADRs already settled, and give detail only where plan and reality disagree
metadata:
  type: feedback
---

At the report-and-stop point, report what changed and what the checks say. Do NOT re-derive or re-justify the reasoning behind a decision an ADR already settled.

**Why:** 000's working model is to trust the accumulated record (ADRs, epics, prior work) so that execution does not require him to hold every detail in memory. He walked those ADRs deliberately; re-explaining the rationale makes him re-read what he delegated and inverts the point of a decision record. Stated 2026-08-08: "even though I don't remember every detail that's ok because I already walked the ADRs." Trusting the record became safe once the linter architecture checks began verifying claims against the system, so a stale or false record blocks rather than passing silently.

**How to apply:** default to a short report (what changed, test and lint result, the clause pass). Reserve detail for the ONE case that genuinely needs him: when the plan and reality disagree. An ADR promising a component nothing built, a table with no writer, a resolver that landed without resolving, a stated mitigation that is only prose: those are the architecture being wrong, and they need a decision. Name stories by O-ID and what they are, never by a position number. Related: [[feedback-churn-and-burn-mode]].
