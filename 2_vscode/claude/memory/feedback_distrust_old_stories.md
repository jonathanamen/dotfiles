---
name: feedback-distrust-old-stories
description: before working an aged backlog story, verify its premise against the CURRENT ADRs; old stories often describe work that is now forbidden, not merely unnecessary
metadata:
  type: feedback
---

Citizen 000 distrusts old backlog stories on sight, and the distrust is well calibrated. Before working any story that predates recent architecture decisions, trace its premise to the ADRs that now govern it. Do not assume a `planned` story is still valid work just because nothing closed it.

**Why:** a story is a snapshot of intent at mint time, and nothing re-validates it when an ADR supersedes the design underneath. Three failure shapes seen on 2026-08-17 while opening E-0059:
- **Superseded premise.** O-506 to O-509 assumed one MCP server per citizen, from the ADR-0001/ADR-0045 Azure-herald line that ADR-0046 supersedes. What shipped (ADR-0049, E-0050) was one server per system.
- **Orphaned children.** Their umbrella parent O-480 had already been dropped inside E-0005 two months earlier; the children outlived the decision that killed the parent.
- **Actively contrary, not just stale.** ADR-0049 keeps the citizen CLI callable on purpose, so building O-506 to O-509 as written would have REMOVED a path the ADR protects. Stale is harmless; contrary is a regression wearing a story id.

**How to apply:** when an epic is opened, grep the ADRs for each story id before proposing an order, and check the status and `superseded_by` of every ADR named. Surface what does not hold and let 000 decide between drop, reopen-and-rewrite, and build-as-written. Watch for ADRs still reading `status: decided` whose architecture is dead: ADR-0001, ADR-0002 and ADR-0003 all do, though their Azure-herald line is finished. Do not trust a green suite as proof either, since a test that reads the live machine only exercises the branch that works. Related: [[feedback-fix-everywhere-not-just-visible]].
