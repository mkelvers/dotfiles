---
name: work
description: 'Personal work modes. Use when the user says "full send" to own a task through PR merge, or "learn" to explain the current work from first principles.'
---

# Work

Read only the reference for the requested mode.

| Request | Reference |
| --- | --- |
| Full send, finish this end to end, take it through merge | [references/full-send.md](references/full-send.md) |
| Learn, explain what you just said, help me understand how this works | [references/learn.md](references/learn.md) |

If the user invokes `$work` without a mode, infer it from their request. Ask only if neither mode fits. Learning questions during Full Send explain the work without cancelling it, unless the user asks to pause or stop.
