---
name: workflow
description: The user's working routines, each a reference file. Use when the user asks to review changes ("review this", "review my current changes", a second opinion, a bug hunt, before calling work done), or asks whether something is worth doing or researching ("should we", "is this worth it", "look into X", vet this plan). Also use when creating or editing a skill, a reference file, `AGENTS.md`, or `CLAUDE.md`. Also invoke yourself before any big decision (rewrite, new dependency, architecture or schema change, migration, large feature) and whenever a suggestion conflicts with the existing design.
---

# Workflow

The user never has to name a routine. Match the request to a row, read that reference in full, and follow it as the instructions for this turn.

| The user wants | Read |
| --- | --- |
| Changes reviewed: "review this", "review my changes", a second opinion, a bug hunt, a check before calling work done | [references/review.md](references/review.md) |
| An idea, tool, plan, or library judged or researched: "is this worth it", "should we", "look into X", or a big decision about to be made | [references/pursue.md](references/pursue.md) |
| A skill, reference file, `AGENTS.md`, or `CLAUDE.md` written or edited | [references/writing-skills.md](references/writing-skills.md) |

If a request fits two rows, do them in order: pursue before building, review after.

Add a routine only when it is something the user does repeatedly and no other skill covers. One reference file per routine, one row in the table. Mechanical single-purpose jobs (git commits, debugging loops, browser automation) stay their own skills.
