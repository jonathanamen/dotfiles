---
name: project-005-mtg-status
description: 005-mtg deck builder MVP was complete as of 2026-06-06; what shipped and what was next then
metadata:
  type: project
---

Deck builder MVP was complete as of 2026-06-06. The full creation pipeline exists: commander sniffing, PA picker, arch-theme selector, mechanics screen, win-con suggestions via generateSpecialPatterns.

**What shipped:** Flask modular refactor (server.py split into blueprints); tribal/token fpicker components; commander mechanic sniffing and keyword filters; mechanic counts in the strategy panel; Bounce and GY Hate as implicit PA badges; an arch-theme picker of 11 ATs (Aggro, Voltron, Artifacts, Combo, Spellslinger, Control, Stax, Aristocrats, Mill, Value Engine, Pillow Fort); 14 new PAs in AVENUE_TAXONOMY (Equipment, Auras, Improvise, Colorless, Lock/Tax, Sacrifice, Copy, Steal, Turbo, Proliferate, Planeswalkers, Board Control rename); generateSpecialPatterns rewritten per arch-theme; PA suggestion highlighting (blue chips) driven by selectedArchTheme.

**Next at that time:** O-434, sidebar editing (AT/PA/Mechs editable after creation, sorted AT > PA > Mech at top). MCP migration (O-435) deferred until functional work is done.

**Why:** the functional MVP goal was met; remaining work was polish and editing flows.

**How to apply:** do not re-scope completed features. Check O-434's status in the ltm backlog before treating it as still next; this note is dated.
