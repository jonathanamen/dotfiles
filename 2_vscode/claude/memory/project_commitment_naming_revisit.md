---
name: project-commitment-naming-revisit
description: citizen 000 wants to reconsider "commitment" as the name for orchestrator/mecha work-unit concepts; no alternative proposed yet
metadata:
  type: project
---

Citizen 000 flagged (2026-08-24, during O-1455's close) that "commitment" is not a good name for mecha/orchestrator work-unit concepts and wants to revisit it in the future.

**Why:** said in passing while closing E-0060's l1b vocabulary work, right after `commitment` was retired from the memories stack (ADR-0053). It now lives only in registrar's intake vocabulary (claim/decision/commitment) and orchestrator's commitment-to-story pipeline (owner/status/due, ADR-0041). No alternative name was proposed.

**How to apply:** if a story touches registrar's intake vocabulary, the commitment-to-work pipeline (ADR-0041), or a related naming ADR, surface this as a live consideration rather than assuming the name is settled. Nothing is blocked on it.
