---
name: typescript
description: >
  Write, refactor, review, and audit TypeScript. Use for application code,
  packages, SDKs, APIs, services, and workers, and for cleaning up an existing
  Node.js or TypeScript repo: dead or duplicate code, dependency cycles,
  excessive complexity, weak seams, type-design problems.
---

# TypeScript

The smallest clear design that models the domain, enforces its invariants, and validates its boundaries. Types, names, and module structure should explain the code. Every abstraction earns its place.

## Rules

- **Justify each new layer.** Name its responsibility and its consumer. If deleting it loses nothing but indirection, don't add it. A wrapper that only forwards a call makes navigation worse.
- **Validate at trust boundaries.** HTTP bodies, env vars, JSON, queues, webhooks, third-party APIs, CLI input: `unknown` in, a runtime schema (Zod) immediately, the validated type after. Derive types from the schema. Never `any`.
- **No `FooImpl`.** One implementation means a concrete class, not an interface plus a mirror. Add an interface when two implementations exist or the contract matters on its own.
- **Generics preserve a real relationship** between types. Start concrete.
- **Classes own state, lifecycle, or invariants.** Otherwise write functions. Constructors don't do async work. Inherit only for a true is-a.
- **The database is a singleton** the database module owns. Import it. Never pass it through parameters, constructors, factories, or context.
- **No fallback to hide missing data.** `anime.title ?? "Unknown"` on a required field is a bug. Throw, or set defaults once in the schema or config parsing.
- **Document exported APIs** with TSDoc on the contract: why, assumptions, errors, side effects. Never restate the identifier.
- **Format to show structure.** Open nested scopes. Don't expand trivial expressions.

Fewer lines is not simpler, indirection is not architecture, abstraction is not quality.

## References

Read the one that matches the work. Each holds the detail and examples for its rules.

| Work | Read |
| --- | --- |
| Public API shape, abstractions, functions vs classes, constructors, inheritance | [api-design.md](references/api-design.md) |
| Interfaces, type aliases, schemas, `unknown`, generics, nullability | [types-and-interfaces.md](references/types-and-interfaces.md) |
| TSDoc | [documentation.md](references/documentation.md) |
| Throwing, causes, result types, defaults | [errors-and-results.md](references/errors-and-results.md) |
| Naming, formatting, file ownership | [style-and-formatting.md](references/style-and-formatting.md) |
| Auditing or cleaning up an existing repo | [audit.md](references/audit.md), then [audit-tooling.md](references/audit-tooling.md) and [audit-principles.md](references/audit-principles.md) as needed |

To review TypeScript, apply the rules above. Ask last: would someone reading only the public types and docs know how to use this, and is any part here only because it looked like good architecture?
