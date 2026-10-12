---
name: improve-typescript-codebase
description: Audit and safely improve established Node.js and TypeScript codebases using repository evidence, static analysis, architecture review, and behavior-preserving refactoring. Use for deep codebase cleanup, technical-debt reduction, dead or redundant code, duplicate logic, dependency cycles, excessive complexity, weak module seams, poor separation of concerns, SOLID/DRY/YAGNI/KISS concerns, TypeScript type-design problems, or requests to raise a repository to a professional maintainability standard.
---

# Improve TypeScript Codebase

Improve the system, not its cosmetic score. Establish trustworthy baselines, gather evidence with several independent signals, prioritize change hotspots, and refactor in small verified slices. Treat tool output as leads to investigate, never as permission to delete or abstract code.

## Compose the installed disciplines

Read and apply these skills when their concern arises:

- `codebase-design`: judge module depth, seams, locality, leverage, and testability.
- `improve-codebase-architecture`: survey and present architectural candidates when the user wants discovery before implementation.
- `diagnosing-bugs`: reproduce and instrument intricate bugs or performance regressions.
- `tdd`: preserve behavior through red-green-refactor at a trustworthy seam.
- `code-review`: review the resulting diff against repository standards and the requested scope.
- `nodejs-core`: use only for Node core, V8, libuv, native-addon, GC, event-loop, or engine-level problems.

Do not invoke every skill mechanically. Select the smallest set that matches the evidence.

## 1. Establish the contract

1. Read `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `CONTEXT.md`, relevant ADRs, and package-level instructions.
2. Inspect `git status` and preserve unrelated work. Never normalize or rewrite unrelated files.
3. Identify the package manager, workspaces, runtime and TypeScript versions, framework conventions, entry points, generated files, and public package surfaces.
4. Read `package.json` scripts and CI configuration. Use the repository's own commands before inventing substitutes.
5. Define the requested scope. If broad, weight recently changed and frequently co-changing paths before untouched stable code.

Record the baseline commands and results. A refactor is not proven safe without a before-and-after comparison.

## 2. Build an evidence map

Run the cheapest relevant signals first. Read [references/tooling.md](references/tooling.md) for command selection and interpretation.

Collect evidence for:

- existing typecheck, lint, test, build, and formatting gates;
- unused files, exports, types, dependencies, and unresolved imports;
- dependency cycles and imports that bypass intended package entry points;
- exact and structural duplication;
- cyclomatic or cognitive complexity, nesting, oversized functions, and high-churn files;
- unsafe TypeScript escape hatches such as unjustified `any`, assertions, ignored errors, or ambiguous unions;
- flaky, slow, weak, or missing tests at important seams;
- repeated business rules, scattered invariants, pass-through modules, and change coupling.

Separate findings into:

- **Confirmed defect**: demonstrated incorrect behavior or violated repository rule.
- **Measured risk**: tool-backed maintainability or architecture problem with concrete impact.
- **Suspected smell**: a review lead requiring semantic inspection.
- **False positive / intentional**: dynamic entry point, public export, generated code, framework convention, or accepted trade-off.

Never present raw analyzer output as a final diagnosis.

## 3. Inspect semantics and architecture

Read [references/principles.md](references/principles.md) before applying named design principles.

For every serious candidate:

1. Trace callers, data flow, side effects, error modes, and tests.
2. State the maintenance problem in concrete terms: what change is hard, what knowledge is duplicated, or what bug class escapes.
3. Apply the deletion test to wrappers and abstractions. If deletion only moves complexity to callers, the module may be earning its keep.
4. Distinguish textual duplication from duplicated knowledge. Similar-looking code can encode different reasons to change.
5. Prefer cohesion and locality over arbitrary file-size or function-length thresholds.
6. Check whether the proposed seam has real variation. Do not add an interface for a single hypothetical implementation.
7. Check public compatibility, runtime behavior, performance characteristics, and framework discovery before recommending deletion or movement.

## 4. Prioritize a bounded portfolio

Rank candidates by evidence, user impact, change frequency, blast radius, expected leverage, and verification quality. Present a short list with:

- evidence and exact locations;
- why it matters;
- proposed change and explicit non-goals;
- confidence, risk, and estimated effort;
- the command or test that proves success.

Prefer removing dead or redundant structure before introducing abstractions. Prefer one high-confidence slice over a repository-wide cleanup campaign.

## 5. Refactor safely

For each accepted slice:

1. Establish a focused behavioral test or other red-capable feedback loop.
2. Make one coherent structural change.
3. Run the narrowest relevant checks immediately.
4. Inspect the diff for accidental churn and scope expansion.
5. Re-run the broader repository gates proportional to risk.
6. Re-run the analyzer that motivated the change and confirm the targeted signal improved without new failures.

Do not auto-fix or bulk-delete analyzer findings. Do not add packages, permanent configuration, CI gates, or new architectural policy unless the user requested that change. Do not commit unless the user requested a commit.

## 6. Finish with evidence

Report:

- what changed and why;
- which smells were confirmed, rejected, or deferred;
- before-and-after measurements where meaningful;
- exact validation commands and outcomes;
- remaining risks and the next highest-leverage candidate.

A cleaner diff is not success if behavior, public compatibility, or developer workflow regressed.
