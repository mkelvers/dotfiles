---
name: handoff
description: "Use when the user asks for a handoff, to hand work to another agent, or to save session context for a fresh session. Writes a compact context file to a temp folder and returns a prompt pointing at it."
---

# Handoff

Compact this session into a file a fresh agent can pick up cold. Write what the next agent can't recover from the repo.

## Steps

1. Create the folder: `mktemp -d "${TMPDIR:-/tmp}/handoff-XXXXXX"`. Write `HANDOFF.md` in it.
2. Fill `HANDOFF.md` with these sections, in order. Drop a section that has nothing in it.
   - **Goal**: what the user wants, in their words where it matters.
   - **State**: done, in progress, not started. Name files by path.
   - **Decisions**: each choice made and why, including approaches rejected.
   - **Findings**: gotchas, root causes, failed attempts, commands that worked.
   - **User preferences**: corrections and constraints the user gave this session.
   - **Next steps**: ordered, first one concrete enough to start on.
   - **Open questions**: what the user still has to decide.
3. Save large artifacts the next agent needs (diffs, logs, plans) as sibling files in the folder and link them from `HANDOFF.md`. Do not paste them inline.
4. Check: a reader with no chat history can name the goal, the current state, and the first action from `HANDOFF.md` alone. Every path in it exists.

## Content rules

- Link to files and commits instead of restating code, docs, or git history.
- Record uncommitted changes by path and what changed. Do not commit to make a handoff.
- Leave out secrets and tokens.
- Write per the `unslop` skill.

## Reply

Copy the prompt below to the clipboard with `pbcopy`, then reply in this shape, nothing else:

```text
<One or two plain sentences: what this handoff covers and where the work stands.>

Handoff saved at <absolute folder>/HANDOFF.md

Copied to your clipboard. Paste it into a new session:

Read <absolute folder>/HANDOFF.md in full, then continue from its Next steps. Other files in <absolute folder> are linked from it.
```

Put a blank line between each part so the path and the paste-ready prompt stand apart from the summary.
