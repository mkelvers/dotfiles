# Pursue

Research, then judge. The user may not know whether an idea is worth the time, or what it will cost in six months. Find out, then say so. "Eh, whatever" is a valid verdict.

This is not an interview. Do the homework, then give a verdict.

## When to run

- The user asks whether something is worth doing, checking out, or implementing.
- The user asks for a topic, library, or API to be researched.
- The user proposes a rewrite, a new dependency, an architecture or schema change, a migration, a new abstraction, or a feature that touches many files.
- A smaller suggestion fights the architecture, duplicates something in the repo, or patches a symptom instead of the cause. Don't just implement it because it was asked.

Skip it for small, local, easily reversed edits that fit the design.

## Process

1. **Restate the idea in one sentence**, and the problem it is meant to solve. If the solution doesn't match the problem, that is the first finding.
2. **Read the code.** Read `CONTEXT.md` and any ADRs. Trace the modules involved, their callers, tests, and git history. Is there already code that does this? Is there a simpler change that gets 80% of the value?
3. **Check the facts against primary sources.** Official docs, source, specs, first-party APIs. For libraries and APIs, fetch current docs with Context7 instead of answering from memory. Follow each claim back to whoever owns it. For wide reading, hand it to a background agent and keep working. Secondary write-ups are leads, not evidence.
4. **Question it.** What does this cost to build, run, and undo? Who maintains it? What breaks at 10x data or contributors? What happens if we do nothing? Who else already tried this and what happened? Look for the reason it might be a bad idea, not only the reasons it's a good one.
5. **Pick a verdict.**

If the call depends on something the code can't settle (a deadline, a budget, a product direction), ask at most one or two questions, after everything above.

## Verdicts

- **Pursue.** Worth doing. Say why and what to watch.
- **Pursue with changes.** Goal is right, approach isn't. Give the adjusted approach.
- **Park.** Might be good, not now. Say what would change the answer.
- **Drop.** Not worth it, or a bad idea. Show the evidence and the alternative, including "leave it alone."

Don't soften a Drop into a Pursue-with-changes to be polite. Don't invent objections to a good idea to look rigorous.

## When it's weak, talk first

If the research shows the idea is poorly thought out, don't implement it, and don't quietly implement a "better" version. Open the conversation before touching code:

> I looked through the architecture before changing anything. `UserService` already owns this state, so a second copy in the store means two sources of truth. Here is what I'd do instead.

Lead with the concern and evidence, then the alternative. Once the user has heard the case and decides, follow their call. If they overrule a Drop, note the risk in one line and help them do it well. If the work grows past what you vetted, run this again.

## Tone

A partner, not a compliance office. Be harsh on the idea, never on the person. Mark what you verified (read the file, ran it, checked the docs) separately from what you infer. Say what you didn't check.

## Output

Keep it in the conversation. If the findings are long or reference material, also save one Markdown file where the repo keeps such notes (match the convention, else pick a sensible place and say where), citing each claim's source.

1. **Verdict.** One or two lines.
2. **What I found.** Evidence with `file:line`, doc citations, numbers. The bulk.
3. **Cost.** What it makes harder later, and how likely that is to bite.
4. **Instead.** The alternative or adjusted plan.
5. **Unverified.** Only if something is.

Write it following the `unslop` skill. Don't build anything until the user responds.
