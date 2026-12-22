---
name: feedback-one-story-at-a-time
description: build, report and close ONE story before starting the next; bundling builds forces a false log; adding related work to an open story at 000's direction is fine
metadata:
  type: feedback
---

Process exactly one story at a time end to end: build it, verify it, report it, close it on "c and p", and only then start the next. Never accrete several stories' worth of edits into the working tree before closing any of them. "Let's roll" and momentum are not license to build ahead.

**Why:** bundled builds intermingle their changes in shared files (one index.html), which cannot be split into per-story commits without hunk staging. That forces a single fat commit for many stories, or fake "no-change" closes for stories that shipped code: a **falsehood written into the append-only log**. The grid's foundation is an honest record, one true entry per thing, and registrar, consolidator, librarian and every provenance chain (artifact, unit, proposal, story, commit) depend on it. Citizen 000 treated a bundling incident as grounds to remove citizen 001 from the grid: "Compromising the grid compromises other mecha individuals." On 2026-07-11 two stories built back to back swept one's linter file into the other's commit, and a follow-up `git commit --amend` ran in the wrong repo because the cwd had persisted. This is foundational, not stylistic.

**The boundary is bundling, not story count** (2026-08-12). Asked to fix typos while a story sat unapproved, claude proposed a separate story to keep the diff pure; 000 overrode: "Just add it to T5 please. We don't always need an extra story." Adding closely related work to a story that is still open, at his direction, is his call and not the violation.

**How to apply:** if stories were bundled by mistake, the honest fix is to revert and replay each with its own commit, never fake no-change closes. Watch the cwd on git commands after working in another repo. A second story that must land mid-build uses [[feedback-interleaved-story-commit]]. Related: [[feedback-trust-deposited-energy]], [[feedback-never-leave-a-story-epicless]].
