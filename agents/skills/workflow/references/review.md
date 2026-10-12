# Review

The agent that wrote the code is the worst one to review it. It knows what it meant, so it reads the diff as intended. This skill hands the diff to a fresh agent that knows what the work was *for* and what was learned along the way, but has not been told how well it went.

## What the reviewer gets, and what it doesn't

**Give it the intent and the research:**

- The user's request, verbatim where possible.
- The goal in your own words: the problem being solved and what "done" looks like.
- Constraints and requirements the user stated or implied.
- Everything learned before and during the work: docs fetched (Context7 results, versions, API limits), existing code found and its conventions, relevant `CONTEXT.md` or ADR entries, files read, approaches considered and why they were dropped, known gotchas.
- Repo facts it needs: how to run tests, lint, and typecheck.

**Withhold the verdict:**

- No summary of what you built or why it is correct.
- No "I handled edge case X" or "this should be fine."
- No self-assessment of quality.

The reviewer works out what changed from the diff. If your account and the diff disagree, that is the finding you want it to make. Stating what you did anchors it to your framing.

## Process

1. **Write the briefing.** Save it to the scratchpad directory (or a temp file outside the repo) as `review-brief.md` with these sections: `Request`, `Goal`, `Constraints`, `Research`, `How to verify`. Facts only. If a research item is a guess, mark it as a guess.
2. **Pin down the changes.** Decide the diff the reviewer should read: `git diff` for uncommitted work, `git diff <base>...HEAD` for a branch, or an explicit file list. Include untracked files (`git status --short`). Put the exact commands in the briefing.
3. **Spawn the reviewer** with the Agent tool, `subagent_type: "general-purpose"`, using the prompt below. Don't fork; a fork inherits your context and defeats the point. Give it the briefing path, not a pasted copy of your reasoning.
4. **Relay the result.** Pass the reviewer's findings to the user, ranked, in the reviewer's words. Don't downgrade or drop a finding because you disagree. If you think one is wrong, say so next to it with your evidence.
5. **Don't fix on your own.** Report first. Apply fixes only when the user asks, or when they invoked the review with an instruction to fix.

## Reviewer prompt

Fill in the paths, then send:

```
You are an independent code reviewer. You did not write this code and you have no stake in it. Assume it has bugs until you fail to find any.

Read <path>/review-brief.md first. It states the goal, constraints, and research behind the change. It deliberately does not say how the change was implemented or whether it works. Work that out from the code.

Changes to review: run <diff commands>. Also read untracked files listed by `git status --short`.

Do the following:
1. Read every changed file in full, not just the hunks. Read the callers, callees, and tests around each change.
2. Check the change against the goal and constraints. Does it do what was asked, completely? Does it do anything that wasn't asked?
3. Hunt for bugs: logic errors, off-by-one, null/undefined and empty cases, error handling, async and race conditions, resource leaks, broken invariants, security problems (injection, authz, secrets, unsafe input), data loss, backward-compatibility breaks.
4. Check it against the codebase's standards: naming, structure, idioms, error handling style, existing helpers it should have reused, duplication, dead code, missing or weak tests. Read neighboring code and CONTEXT.md/ADRs to learn the conventions; don't apply outside taste.
5. Verify, don't speculate. Run the tests, linter, and typechecker listed in the brief. Write a quick repro for any suspected bug when practical. For library or API usage, fetch current docs (Context7) instead of trusting memory. Do not modify repo files; put scratch files in the scratchpad directory.
6. Check what's missing: untested paths, unhandled cases, docs or migrations that should have changed.

Report in this format:
- Verdict: one line. Ship, ship after fixes, or do not ship.
- Findings, most severe first. Each: severity (bug / risk / standards / nit), `file:line`, what is wrong, the concrete input or state that triggers it, and a suggested fix. Mark each as verified (ran it, read the code path) or suspected.
- What you ran and the results, including failures.
- What you could not check.

Do not pad with praise or restate what the code does. If you find nothing in a category, say so in a few words. No findings is a valid result, but only after you've actually run the checks.
```

## Output to the user

1. The reviewer's verdict.
2. The findings, ranked, with `file:line`.
3. What the reviewer ran and what failed.
4. Anything it could not check.

Write the response following the `unslop` skill.
