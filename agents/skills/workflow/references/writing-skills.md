# Writing skills and agent docs

For any document an agent reads: a skill, a reference file, `AGENTS.md`, a prompt. Adapted from Matt Pocock's `writing-for-agents`. The reader has already read everything, so explanation is waste and precision is the job. The default fix is deletion.

## Two costs

- **Context cost.** Anything always loaded (an `AGENTS.md` line, a skill description) spends tokens every turn, fired or not.
- **Your cost.** You are the index of what exists. Every skill is one more thing to remember and maintain.

Material behind a pointer costs only the pointer's line until it fires.

## Pointers

A skill description and an `AGENTS.md` line naming a doc are the same thing: a pointer that says what the material is and when to reach for it. Its wording decides whether the agent follows it. If a must-have doc gets skipped, sharpen the pointer first, and inline the doc only if that fails.

- Put the trigger word first.
- One trigger per distinct case. Synonyms for one case are one case written twice.
- Drop anything the body already says.

## Layout

1. **Steps** in `SKILL.md`, in order, with what every path needs.
2. **Reference** that only some paths need goes in its own file, linked at the step that needs it. This is progressive disclosure.
3. Keep a concept's definition, rules, and caveats under one heading.

A long file with every line live is still a problem, because attention thins. Split by path, not by topic.

End each step on a check the agent can tell is met or not ("every changed file read in full"), not "understanding reached". Vague endings get rushed.

## Wording

- **One source of truth.** State each thing once. Don't copy what `package.json`, `--help`, or the directory layout already says. Write down what the agent can't look up: the unwritten convention, the reason, the gotcha.
- **No-op test.** If deleting a sentence wouldn't change what the agent does, delete it. Delete the whole sentence, don't trim it. Settle disputes by running the skill.
- **Say what to do.** "Write one-line comments," not "don't write long comments." A ban names the thing you want gone.
- **Leading words.** A concept the model already knows ("tight loop", "red", "tracer bullet") replaces a sentence of explanation. Use an existing word before inventing one.

## Skill files

- `name` matches the folder. `description` says what it does and the phrases that trigger it, nothing else.
- Fold a new routine into an existing skill's `references/` when a request can reach it by phrase. Make a new skill only for a distinct trigger that deserves its own always-loaded description.
- Add `scripts/` only for deterministic, repeated work the agent would otherwise rewrite each run. Reference it from the step that runs it.
- Examples come from the class of task, not the run you built the skill from. Strip repo-specific names.

## Review pass

Read the draft once for no-ops, duplication, and stale lines. Then run it on a real task and fix what misbehaves. Treat a skill that got longer after editing as suspect.
