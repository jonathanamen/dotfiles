---
name: project-tcg-dungeon-length
description: "tcg dungeon runs take about 15 to 60 minutes (12, 24, 36, 48 rooms), set by the dungeon's rarity; tier sets difficulty and pack worth; rules that add table loops or waiting work against it"
metadata:
  node_type: memory
  type: project
  originSessionId: 8aa6bfbc-ac6d-406b-b977-450cf57f7271
  modified: 2026-12-23T15:01:05.849Z
---

Citizen 000's target: a tcg dungeon run's length is set by the dungeon's rarity, never its tier: Common 12 encounters (about 15 minutes), Rare 24 (30), Epic 36 (45), Unique 48 (about 60, a showpiece) (2026-12-22, TCG-O-216). Tier sets how hard it is and what each pack is worth, so a tier 1 and a tier 5 dungeon of one rarity share a length, never a difficulty or payoff. It was 15 to 30 minutes when first stated (2026-12-14, TCG-O-208). The encounter deck is the run: it holds exactly its rarity's rooms and treasure rooms (2/4/6/8) and is never dealt from a larger pile; citizen 000 rejected dealing and hidden random counts (2026-12-23). The game is tuned around the longest dungeon, so every tuning dungeon is a Unique of 48 rooms; shorter rarity sets for training come later.

**Why:** the stale per-tier config made a tier 5 run 96 encounters; length and difficulty are separate choices for the players. Earlier, he dropped the "go around the table discarding until everyone passes the room" loop because each player answering for themselves is quicker.

**How to apply:** weigh every room, hazard or turn rule against table time. Prefer one decision per player over passes around the table. Run-size numbers live in config, never in ADRs. Related: [[feedback-tcg-price-card-alone]].
