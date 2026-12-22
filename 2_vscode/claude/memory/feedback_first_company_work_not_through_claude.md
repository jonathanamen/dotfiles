---
name: feedback-first-company-work-not-through-claude
description: first-company company work goes through Copilot in their tenant, not Claude; generic process artifacts are fine, real company content is not
metadata:
  type: feedback
---

As of 2026-07-28, 000 works at first-company as an enterprise data org leader. first-company requires him to use Copilot under its own tenant for company work; Claude is not an approved tool there.

**Why:** it is their tenant and their data boundary, and 000 agrees with the policy. This is not a preference to work around.

**How to apply:** the line is sensitive company data, NOT the company repo boundary. Generic process artifacts may be authored and landed in the first-company corpus repo; 000 was explicit about this, and his own test was that "we need to prioritize" is not sensitive. What does not come through claude is actual company content: real names, systems, contracts, org specifics, anything from their tenant. For EDOM this means claude can build the model, the per-org deployment-set generator, the clause slices and the blank deployment artifacts, and land them in the company repo; 000 fills them with real answers in Copilot. Related: [[feedback-first-company-name-rule]], [[project-edom-deployment-tiers]], [[project-first-company-offer]].
