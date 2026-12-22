---
name: feedback-resolve-in-adr
description: design open questions in the ADR that spawns them, and drop foreseeable issues a decided mechanism already closes; don't defer or hoard
metadata:
  type: feedback
---

Citizen 000 flagged, twice in one sitting, two facets of one tendency: (1) deferring design questions to future stories while actively writing the ADR that raised them ("we're literally penning the fucking ADR, design it NOW"); (2) keeping Foreseeable Issues in the list after the design had been shown to close them.

**Why:** the ADR walk is where decisions get made; punting an open question to a story loses the live context and the point of walking it. FIs are meant to be live, unowned risks only. A risk closed by a decided mechanism (a hard-block lint, a designed index, an invariant) belongs in Solution, not in Foreseeable Issues, and hoarding closed FIs buries the real residual risks.

**How to apply:** when an OQ surfaces mid-ADR, design it in place unless it genuinely needs external input (real observed data, a separate planning pass). Before finalizing FIs, test each: is this still a known risk needing an owner? If a decided mechanism closes it, move the mechanism into Solution and drop the FI. Related: [[feedback-amendments-walked-in-chat]], [[feedback-adr-no-work-breakdown]].
