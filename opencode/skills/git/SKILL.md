---
name: git
description: "Use only when the user asks to commit, stage, or inspect Git history. Commits fast with lowercase conventional titles, no branch operations."
---

# Git

Commit only when the user asks. Never amend, push, branch, merge, or open a PR unless asked. Never use `reset`, `restore`, `checkout`, `clean`, `stash`, or `git add -p`.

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
