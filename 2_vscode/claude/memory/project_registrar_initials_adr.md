---
name: project-registrar-initials-adr
description: Roster-scoped participant attribution is DECIDED and BUILT in ADR-0035 (2026-07-14); nothing pending
metadata:
  type: project
---

**Settled, not pending.** Roster-scoped participant attribution (Option A) landed in `tdbi-corpus/decisions/l1/ADR-0035-intake-registrar.md` on 2026-07-14; see its decision log, O-884/O-888 "A unit records WHO SAID IT". The build followed: O-896 (unique-initials constraint, validated first in ingest), O-900/O-901 (registrar derives Name and Initials, extends on collision), O-904 (bullet-tolerant attendees parsing), O-905 (unresolved speaker is a standing queue), O-1068 (resolve_person consults the Initials column). All done.

**Why this file exists:** an earlier version said the ADR was walked but unwritten. That was true on 2026-07-13 and false a day later, and on 2026-07-25 the stale claim was repeated to citizen 000 as fact. A memory that states a pending obligation must be re-checked against the corpus before it is spoken; O-IDs and ADR files are the authority, not this note.

**Do not confuse two things that look alike.** ADR-0035 initials (`KCiu`) are registrar's SPEAKER ATTRIBUTION key, resolving a speaker against PEOPLE.md. Replacing a real person's name with an initials token for CONFIDENTIALITY (as O-1171 did) is an unrelated mechanism that happens to produce the same-shaped string. Do not cite ADR-0035 when reasoning about scrub or substitution work.

**Open follow-up, already filed:** O-1172 (planned), a sweep of tdbi-corpus and ltm transcripts for residual client first-name-only and non-roster mentions that pattern matching cannot catch.

Related: [[project-first-company-transcriber]], [[project-corpus-architecture-status]].
