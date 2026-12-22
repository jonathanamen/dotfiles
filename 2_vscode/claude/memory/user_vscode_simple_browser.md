---
name: user-vscode-simple-browser
description: citizen 000 views every local web page (mtg app, harness) in VS Code's Simple Browser, where native prompt/confirm/alert dialogs silently do nothing
metadata:
  type: user
---

Citizen 000 always opens local web apps (mtg deck builder on 8085, harness on 8770) in VS Code's Simple Browser, not a standalone browser.

**Why:** the Simple Browser does not implement `prompt()`, and answers it with nothing and no error. The mtg + Folder button (000-O-899, 2026-09-24) did nothing for exactly this reason. `confirm()` and `alert()` are suspect for the same reason.

**How to apply:** never build a UI flow on `prompt()`, `confirm()` or `alert()`; use an in-page modal. When a button "does nothing" in one of his pages, check for a native dialog first.
