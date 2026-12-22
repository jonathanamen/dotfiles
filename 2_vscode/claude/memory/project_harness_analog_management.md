---
name: project-harness-analog-management
description: The Corpus Harness workflow is analog management, not a sprint board; design for constant inflow and change
metadata:
  type: project
---

The daily corpus-harness workflow (ADR-0042, epics E-0029 Console, E-0030 Today Layer, E-0031 Story Drill) is a **real-world management workflow, not an agile or sprint board.** Design accordingly:

- **Expect change.** Today's work is fluid: re-select, reorder, add mid-day; nothing is locked. No WIP limits, no enforced cadence, no two-minute-rule ceremony. Citizen 000 rejected all imposed discipline ("some days I select 2 things, some days 9; not all stories are created equal").
- **The one principle kept:** separate intake processing (drop, ingest, triage, accept) from execution (Today, prioritize, drill/capture). Two visible lanes.
- **Capture is always-on and lane-agnostic.** While working, new information almost always arrives; collect it immediately (+Note) or it is forgotten. Captured items flow into intake and are triaged later, never clarified mid-execution. Capturing during work is a feature, not a violation of the separation.

**Why:** citizen 000 corrected an over-agile framing twice: he rejected WIP and discipline, then rejected treating mid-work capture as a risk. See [[feedback-adr-no-work-breakdown]] for the ADR this was decided in.

**How to apply:** when designing or changing harness flows, never add limits, cadence or ceremony, and keep capture reachable from every lane.
