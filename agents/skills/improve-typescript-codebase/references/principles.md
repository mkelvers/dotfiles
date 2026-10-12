# Applying design principles without cargo cults

Use principles as questions that expose trade-offs, not as a scoring rubric.

## SOLID

- **Single responsibility**: identify one reason to change, not one tiny task per file. Favor cohesive modules that own a complete policy.
- **Open/closed**: add an extension seam only where variation is demonstrated. Direct modification is often simpler for stable, internal code.
- **Liskov substitution**: verify every implementation preserves the interface's behavioral contract, error modes, and invariants—not only its TypeScript shape.
- **Interface segregation**: callers should learn only what they use, but many tiny interfaces can destroy locality. Seek a small, capable interface.
- **Dependency inversion**: place seams around unstable or external policy. Do not wrap every dependency or manufacture interfaces for a single adapter.

## DRY

Remove duplicated knowledge: the same rule, invariant, mapping, or decision expressed in multiple places. Do not unify code merely because its syntax looks similar. If two blocks have different reasons to change, keeping them separate can be correct.

## YAGNI

Delete speculative options, unused hooks, premature generalization, and abstractions built for hypothetical consumers. Preserve cheap reversibility; do not erase a confirmed near-term requirement just because it is not exercised today.

## Separation of concerns

Separate code by policy and rate of change. Keep behavior that must change together local. Distinguish domain decisions from I/O, framework adapters, persistence, presentation, and orchestration when that separation creates a testable seam.

## KISS

Minimize the concepts a maintainer must hold at once. Fewer files or shorter functions are not automatically simpler. Prefer explicit control flow and domain names over indirection, clever generics, configuration layers, and pass-through wrappers.

## Professional quality

Require clear ownership of invariants, explicit error semantics, narrow public surfaces, deterministic tests, observable failure modes, repository-consistent naming, and validation proportional to risk. Avoid cleanup whose only evidence is personal taste.
