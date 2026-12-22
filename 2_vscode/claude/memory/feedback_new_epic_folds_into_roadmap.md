---
name: feedback-new-epic-folds-into-roadmap
description: minting an epic is not done until it has a roadmap slot; fold it in as part of epic creation, not as a later cleanup
metadata:
  type: feedback
---

When you create a new epic, fold it into the workspace roadmap as part of creating it. Minting the epic and writing its slot are one act, not two.

**Why:** the roadmap is the only artifact that states what order the work is done in. An epic that exists in the backlog but not in the roadmap is work with no declared position, and the roadmap silently stops being the answer to "what is next", which is the exact failure it already had once, when it went stale between 2026-08-06 and 2026-08-09 and nothing told it a story had closed.

**How to apply:** after `orchestrator add-epic`, edit that workspace's roadmap in the same story (`edom` keeps it at `state/l4/roadmap-manual.md`). Give it a slot, a Blocked-by, and a real "why it sits here"; renumber the slots below it rather than appending out of order. If the roadmap edit belongs to a story already closed, do it in the current story rather than reopening the old one, and say so. Related: [[feedback-never-leave-a-story-epicless]].
