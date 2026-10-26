# Full send

The user is stepping away. Own the specified work from its current state through a merged PR. This mode authorizes the branch, commits, push, PR creation, and merge needed for that task, subject to repository instructions and tool permissions. It applies to this task, not unrelated work or future tasks.

1. Inspect the working tree, existing branch or PR, repository instructions, and relevant code. Preserve unrelated changes. Define what done means from the user's request. Before a substantial design choice, weigh maintenance, migration, and reversal a year from now. Choose within the requested scope.
2. Implement, run the repository's required checks, and inspect the complete change for defects and scope creep. Fix what you find. Use an independent reviewer if available and permitted; give them the goal, constraints, and diff without your verdict. Address actionable findings before merging.
3. Commit the task's changes, push, and create or update the PR with the problem, resulting behavior, and validation. Follow the host's PR linking rules. Reuse an existing suitable PR rather than creating a duplicate.
4. Resolve check failures and review feedback attributable to this change. Update the branch when required, rerun affected checks, then merge once required checks and approvals pass. Preserve branch protection and required reviews. Use the repository's merge convention.
5. Verify the PR is merged. Report the PR link, resulting behavior, checks, and any remaining limitation. If blocked, report the exact unmet requirement and the smallest action needed. Do not report completion while the PR is open.

Keep going through routine decisions and recoverable failures. Ask only for missing access, an unresolved product decision that changes scope, or an action outside the task's authorization. Do not bypass safeguards, discard others' work, force-push a shared branch, or make unrelated production changes.

If a failure repeats without new evidence, stop retrying that operation and investigate. When only external checks or reviews remain, use the host's supported PR watcher and follow its continuation rules. If no continuation mechanism is available, report the blocker honestly. A skill cannot keep a stopped session running or grant missing permissions.
