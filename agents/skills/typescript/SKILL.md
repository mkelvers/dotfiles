---
name: typescript
description: Guides writing, refactoring, reviewing, and auditing TypeScript code. Use when working on TypeScript or Node.js code, or when cleaning up or auditing a TypeScript repository.
---

# TypeScript

Write the smallest clear design that models the domain, enforces its invariants, and validates its boundaries. Types, names, and module structure should explain the code. Every abstraction earns its place.

## Rules

- Name each new layer's responsibility and consumer. If deleting it loses nothing but indirection, don't add it.
- Validate at trust boundaries (HTTP bodies, env vars, JSON, queues, webhooks, third-party APIs, CLI input). Take `unknown`, parse with a runtime schema (Zod) immediately, and derive the type from the schema. Never `any`.
- One implementation means a concrete class, not an interface plus `FooImpl`. Add an interface when a second implementation exists or the contract matters on its own.
- Start generics concrete. Add one only to preserve a real relationship between types.
- Use classes for state, lifecycle, or invariants. Otherwise write functions. Constructors do no async work. Inherit only for a true is-a.
- The database module owns the database singleton. Import it. Never pass it through parameters, constructors, factories, or context.
- Don't hide missing data with a fallback. `anime.title ?? "Unknown"` on a required field is a bug. Throw, or set defaults once in the schema or config parsing.
- Write TSDoc on exported APIs for the contract: why, assumptions, errors, side effects. Never restate the identifier.
- Format to show structure. Open nested scopes. Don't expand trivial expressions.

Treat SOLID, DRY, YAGNI, KISS, and separation of concerns as questions that expose trade-offs, not as a score. Citing a principle doesn't justify a refactor. Remove duplicated knowledge (the same rule in two places), not code that merely looks similar. Delete speculative options and abstractions for hypothetical consumers. Fewer lines is not simpler, and indirection is not architecture.

## References

Read the file that matches the work, in `references/`.

- `api-design.md`: public API shape, abstractions, functions vs classes, constructors, inheritance.
- `types-and-interfaces.md`: interfaces, type aliases, schemas, `unknown`, generics, nullability.
- `documentation.md`: TSDoc.
- `errors-and-results.md`: throwing, causes, result types, defaults.
- `style-and-formatting.md`: naming, formatting, file ownership.
- `review.md`: reviewing a diff.
- `audit.md`, then `audit-tooling.md` as needed: auditing or cleaning up an existing repo.

Before finishing, ask whether someone reading only the public types and docs would know how to use this, and whether any part exists only because it looked like good architecture.
