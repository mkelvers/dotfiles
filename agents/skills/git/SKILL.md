---
name: git
description: "Use when the user asks to commit, stage, inspect Git history, or resolve an in-progress merge or rebase conflict. Commits fast with lowercase conventional titles, no branch operations."
---

# Git

Commit only when the user asks. Never amend, push, branch, merge, or open a PR unless asked (resolving an in-progress conflict is the exception, see below). Never use `reset`, `restore`, `checkout`, `clean`, `stash`, or `git add -p`.

## Speed

Run `git status --short` once. Do not read full diffs. Use `git diff --stat` if you need a hint for a title.

If the user says "commit", "commit everything", or "commit the changes", make one commit per top-level directory of the changed paths. Do not analyze logical grouping beyond that. If the user names a scope, follow it exactly.

Commit with explicit paths so the existing index stays untouched:

```text
git commit -m "chore: add agents skills" -- agents/
```

Skip `git diff --check` and staged-diff review unless the commit is under ten files.

## Titles

One line, lowercase, imperative, no body, no trailers, no period. Type is one of `feat`, `fix`, `refactor`, `chore`, `docs`, `test`, `style`, `perf`, `build`, `ci`, `revert`. Add a scope only if it helps.

```text
fix: preserve playback resume after source fallback
```

## Resolving merge and rebase conflicts

Applies only to a merge or rebase already in progress.

1. Check the current state: git history and the conflicting files.
2. Find out why each side changed. Read commit messages, PRs, and issues for the original intent.
3. Resolve each hunk. Keep both intents where possible. Where they clash, pick the one matching the merge's stated goal and note the trade-off. Don't invent new behaviour. Always resolve, never `--abort`.
4. Run the project's checks: typecheck, then tests, then format. Fix what the merge broke.
5. Finish. Stage everything and commit. When rebasing, continue until every commit is applied.
