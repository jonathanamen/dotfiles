---
name: feedback-first-company-name-rule
description: the first client's real name may appear only in ltm's interview and job-search record; everywhere else it is "first-company", and the legacy "contoso" stand-in is retired
metadata:
  type: feedback
---

The first client's real name is allowed in exactly one place: ltm records of 000's interviews and job search with them (HR screen, EA 1:1, peer panel, application pipeline). Everywhere else, including ltm tooling notes and employer facts, all of tdbi and edom, and this local memory, it is written "first-company", and its ids drop the REC-/CTS- prefix (e.g. "first-company O-25", story ids `first-company-O-260`). The legacy `contoso` reserved stand-in is retired too (decided 2026-07-24), so a scrub hunts two tokens, the real name and `contoso`, both to `first-company`. The company's own corpus and the gitignored `config/companies.local.json` legitimately hold the real name.

**Why:** a confidentiality boundary between the company and the personal and framework corpora; set by 000 on 2026-07-24 and tightened on 2026-11-23 during O-1572, when 138 tokens turned up in the session-era deposit and already-deposited l1.

**How to apply:** when writing or migrating units or any tracked prose, rewrite the name and prefixed ids unless the unit is an interview or job-search record in ltm. Rename rather than delete company rows found in the wrong corpus; 000 rejected dropping them. Related: [[feedback-first-company-work-not-through-claude]].
