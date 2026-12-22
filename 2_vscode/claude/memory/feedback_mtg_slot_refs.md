---
name: feedback-mtg-slot-refs
description: when naming a card in an mtg deck, always give its slot path so citizen 000 can find it in the deck builder
metadata:
  type: feedback
---

Every card referenced from an mtg deck gets its slot path alongside it, e.g. Rabid Attack (`4-utility / 1-draw`).

**Why:** citizen 000 looks the card up in the deck builder by slot; a bare name makes him hunt for it (asked 2026-10-12, 000-O-940).

**How to apply:** read the deck JSON's `group / subgroup / type` for each slot before citing cards; never cite a card's role from memory, cite the slot it actually sits in.
