---
name: git
description: "Apply to every request that mentions Git, commits, staging, repository changes, or history. Group complete-file changes into clean lowercase conventional commits without hunk staging or branch operations."
---

# Git

Apply this skill whenever Git is part of the request. Mentioning Git does not by itself authorize a commit; commit only when the user asks for one or the requested workflow clearly includes it.

Inspect `git status` and the relevant diff before changing Git state. Group files by logical change and stage explicit complete-file paths. Never use hunk staging, `git add -p`, checkout, restore, reset, clean, stash, or any operation that discards or rewrites work. Preserve unrelated changes. If one file contains inseparable logical changes, keep it whole and explain the grouping rather than splitting it.

Use one-line Conventional Commits with a minimal lowercase imperative title and no body:

```text
fix: preserve playback resume after source fallback
```

Use a standard type such as `feat`, `fix`, `refactor`, `chore`, `docs`, `test`, `style`, `perf`, `build`, `ci`, or `revert`. Add a short scope only when it improves clarity. Do not add a period, body, trailers, or generated explanation.

Before each commit, inspect the staged diff and run `git diff --check` when practical. Make separate commits for separate logical changes, but do not split files with hunk staging.

A commit title must describe a single logical change. If a change joins two unrelated things with "and", split it into one commit per change. When grouping files, check whether each file's change stands alone; if a file's change is only related to another by "and", give it its own commit. Do not amend, push, create a branch, open a pull request, or merge unless the user explicitly requests that action.
