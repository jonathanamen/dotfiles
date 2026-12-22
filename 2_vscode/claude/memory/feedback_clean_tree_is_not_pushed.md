---
name: feedback-clean-tree-is-not-pushed
description: a clean working tree says nothing about whether HEAD reached the grid; after any interrupted commit sequence check unpushed commits too
metadata:
  type: feedback
---

A tree with nothing to commit says nothing about whether HEAD reached the grid. A commit-then-push sequence that is interrupted after the commit and before the push leaves work local, and a retry that sees "nothing to commit" and skips the push hides it while everything looks done. This stranded work twice in one sitting (2026-08-04).

**Why:** citizen 000 interrupts when a tool call appears stuck, which is correct, but the interrupt often lands between the commit and the push and creates exactly this stranded state.

**How to apply:** push gated on `git log @{u}..HEAD` being non-empty, never on whether the tree was dirty. After any interrupted commit or close, check dirty AND unpushed for every repo before reporting state, and never report a push as landed before it has come back. If pushes hang, check first that GitHub is still reached over port 443 (`ssh.github.com` in `%USERPROFILE%\.ssh\config`, per `docs/driving-this-machine.md`); port 22 timing out was the 2026-08-04 cause.
