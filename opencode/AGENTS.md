# opencode policy

Codex is the only general-purpose agentic provider. OpenCode has one automatic skill: `git`.

For every request that mentions Git, commits, staging, repository changes, or history, apply the `git` skill. Group commits by logical change, use lowercase conventional-commit titles, and use no commit body.

Do not hunk-stage, checkout, restore, reset, clean, stash, amend, or discard changes. Do not create branches, issues, pull requests, or merge anything unless the user explicitly asks for that workflow. Preserve unrelated work and stage complete files explicitly.
