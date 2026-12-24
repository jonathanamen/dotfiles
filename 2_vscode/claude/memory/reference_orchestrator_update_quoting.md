---
name: reference-orchestrator-update-quoting
description: "orchestrator update takes field=value pairs for any attribute, and a value with spaces needs the whole pair quoted as one argument"
metadata:
  node_type: memory
  type: reference
  originSessionId: 8aa6bfbc-ac6d-406b-b977-450cf57f7271
  modified: 2026-12-24T02:37:27.967Z
---

`orchestrator update O-ID field=value [field=value ...]` updates any story attribute and appends to the log. When the value contains spaces, quote the ENTIRE `field=value` pair as one argument: `orchestrator update O-613 "description=new text with spaces"`. The form `orchestrator update O-613 description "new text"` is wrong: it passes `description` as the status. Status alone has a shorthand: `orchestrator update O-613 done`.

**Why:** the docs once called update status-only, and citizen 000 had to correct the claim that no description update existed three times.

**How to apply:** change a description, signal, category or any other attribute with `update` directly; never mint a new story to change one. The MCP tool `orchestrator__update` takes the same fields, but NEVER wrap its `updates` in quotes: pass `description=new text` bare. Quotes there become part of the field name, so `"description=..."` writes a bogus `"description` field, reports "updated", and leaves the real description unchanged; on 2026-12-23 five TCG-O-216 updates were lost this way until the closed story's record was checked. After an update, check the story's description through `orchestrator__search`.
