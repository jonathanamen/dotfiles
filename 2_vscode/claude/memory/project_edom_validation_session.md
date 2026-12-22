---
name: project-edom-validation-session
description: EDOM interface validation is its own dedicated pass after standup, not inline during the build
metadata:
  type: project
---

Citizen 000 plans to validate the EDOM local interface in a dedicated pass once it is stood up, working through details and bugs interactively, the same way the harness was hardened. Stated 2026-08-12.

**Why:** nothing in the interface build is validatable by him until a substrate exists on the machine (EDM-O-948 deploy) and the acceptance run (EDM-O-911 DT-0) has fired. Asking him to verify each build story as it lands produces nothing he can see, so verification is deliberately batched, not skipped.

**How to apply:** during the build, prove work with the engine's own selftests and rendered artifacts rather than asking him to confirm behavior he cannot observe. Expect a follow-on whose whole purpose is bugs and polish; findings noticed during the build are stated in a line, not filed as stories ([[feedback-finish-or-drop]]).
