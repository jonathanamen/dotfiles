---
name: feedback-agent-progress-quarters
description: background agents report progress at 25/50/75/100% through a log the driver watches and relays to 000
metadata:
  type: feedback
---

Every background agent's brief makes it append a progress line at 25%, 50%, 75% and 100% to a scratchpad log, and the driver watches that log (Monitor) and relays each line to citizen 000 as a one-liner.

**Why:** 000 asked on 2026-12-13 during TCG-O-204, after long silent agent runs, "Is there a way these agents can report every 25% they advance? That seems about right."

**How to apply:** add the progress section to every agent brief before launching; start a Monitor on the log; relay each line briefly. See [[feedback-churn-and-burn-mode]], [[feedback-prompts-carry-all-context]].
