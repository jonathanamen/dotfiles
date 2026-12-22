---
name: feedback-scripts-never-inherit-cwd
description: never let a throwaway script run git or annex commands with an inherited cwd; use absolute paths and git -C, or it can execute inside a live corpus
metadata:
  type: feedback
---

A verification script must never rely on the shell's inherited working directory. Use absolute paths and `git -C <path>`, never a bare `cd` into a temp dir followed by `git init`, `git annex init` or `git add`.

**Why:** on 2026-07-14 (O-887), an inline verification script hit a quoting error. Its `mkdir`/`cd` into `/tmp` failed, but execution continued, and the shell's working directory persisted across calls, so it was still sitting in the live first-company corpus. The script ran `git init`, `git config user.email t@t`, `git annex init test-corpus` and `git annex add` inside citizen 000's corpus: it created a root `L0/` with test files and a root `.gitattributes`, hijacked the repo's git identity so a commit was authored by `t <t@t>`, and renamed the annex repo description. All of it was committed and pushed before anyone noticed, and repairing it cost a full story (O-890).

**How to apply:** write throwaway scripts to the scratchpad as files rather than inline. Inside them, set an absolute temp path and make every git invocation `git -C "$TMP"`, so a failed `cd` cannot redirect a command at a real repo. `set -e` is not sufficient: it did not abort the failing `&&` chain here.
