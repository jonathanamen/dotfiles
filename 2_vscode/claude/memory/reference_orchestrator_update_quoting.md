---
name: reference-orchestrator-update-quoting
description: orchestrator update takes field=value pairs for any attribute, and a value with spaces needs the whole pair quoted as one argument
metadata:
  type: reference
---

`orchestrator update O-ID field=value [field=value ...]` updates any story attribute and appends to the log. When the value contains spaces, quote the ENTIRE `field=value` pair as one argument: `orchestrator update O-613 "description=new text with spaces"`. The form `orchestrator update O-613 description "new text"` is wrong: it passes `description` as the status. Status alone has a shorthand: `orchestrator update O-613 done`.

**Why:** the docs once called update status-only, and citizen 000 had to correct the claim that no description update existed three times.

**How to apply:** change a description, signal, category or any other attribute with `update` directly; never mint a new story to change one. The MCP tool `orchestrator__update` takes the same fields without the quoting trap.
