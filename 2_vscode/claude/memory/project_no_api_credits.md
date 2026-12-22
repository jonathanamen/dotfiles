---
name: project-no-api-credits
description: Citizen 000 has no Anthropic API credits; everything runs on the Claude Code subscription
metadata:
  type: project
---

As of 2026-08-13, citizen 000 holds no Anthropic API credits. Every citizen that needs a model borrows the live Claude Code chat (subscription-backed); nothing may assume a paid API call.

**Why:** it splits the TDBI roadmap in two. MCP as a tool surface, triggers and deterministic citizen jobs cost nothing and can ship now; the ADR-0001 Azure-herald line with an API backend (O-395/O-474/O-481) is credit-gated and parked. The design answer is that a citizen instantiates as an owner (charter, declared job types, deterministic jobs) and raises judgment work to a help queue drained by the live chat.

**How to apply:** never propose an API-billed design as the near path; check whether the same capability can ride the subscription client or a deterministic trigger first. Do not load the `claude-api` skill for pricing or model-selection reasoning on his behalf; he declined it for this reason.
