---
name: user-surfaces-not-cli
description: citizen 000 works only through chat, MCP and the harness; nobody types CLI commands, so judge a fix by those three surfaces
metadata:
  type: user
---

citizen 000 does not use the CLI directly (said 2026-10-16, O-1489): the surfaces are chat, MCP and the web harness.

**Why:** a bug that "only" hits the CLI path still matters, because chat drives the same job functions through the shims and MCP tools dispatch to them; but when weighing a fix or describing who is affected, never frame it as "a human typing the CLI".

**How to apply:** fix behavior in the job function (it reaches all three surfaces), and do not let a surface (e.g. the harness) re-implement a step the job should own. Related: [[feedback-make-the-call]].
