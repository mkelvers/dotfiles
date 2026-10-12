---
name: typescript
description: >
  Design, implement, refactor, review, and audit TypeScript as a mature,
  strongly typed, well-documented codebase. Use for application code,
  packages, SDKs, domain logic, APIs, services, workers, schedulers,
  database-backed modules, and reusable infrastructure. Also use for deep
  cleanup of an existing Node.js or TypeScript repo: technical debt, dead
  or duplicate code, dependency cycles, excessive complexity, weak module
  seams, and type-design problems.
---

# Library-grade TypeScript

Writing or changing code: follow this file. Auditing or cleaning up an
existing repo: read [references/audit.md](references/audit.md) for the
evidence-first workflow, with [audit-tooling.md](references/audit-tooling.md)
and [audit-principles.md](references/audit-principles.md) as needed.

Write TypeScript that is easy to understand from its types, names,
documentation, module structure, and public API.

The goal is not maximum abstraction.

The goal is the smallest clear design that accurately models the domain.

Code should be:

- strongly typed
- easy to navigate
- explicit about contracts
- validated at trust boundaries
- well documented
- cohesive
- minimally abstracted
- predictable
- difficult to misuse

Generated declaration files should read like a concise API specification.

## Before introducing anything

Before adding a function, interface, class, wrapper, helper, generic,
factory, service, adapter, or abstraction, determine why it needs to exist.

Ask:

1. What responsibility does this own?
2. Who consumes it?
3. What contract does it establish?
4. What invariant does it protect?
5. What duplication or complexity does it remove?
6. Could the calling code express this more clearly directly?
7. If this abstraction were deleted, would anything meaningful be lost
   besides another layer of indirection?

Do not create an abstraction merely because it looks architecturally clean.

Every abstraction must earn its existence.

## Public APIs

Public APIs should be deliberate.

Prefer:

- meaningful names
- narrow exports
- explicit domain models
- documented behavior
- validated inputs
- predictable errors
- clear ownership
- minimal indirection

Do not expose implementation details simply because they already exist.

## Documentation

Default to documenting exported APIs.

Write TSDoc/JSDoc for exported:

- functions
- classes
- interfaces
- important type aliases
- constructors where their behavior matters
- methods
- configuration objects
- important properties

Document internal declarations when their purpose, constraints, lifecycle,
behavior, or invariants are not immediately obvious.

Documentation should explain the contract rather than repeat the syntax.

Good documentation answers questions such as:

- Why does this exist?
- What does it do?
- What assumptions does it make?
- What does the caller need to provide?
- What does it return?
- What errors can occur?
- What lifecycle does it have?
- Are there important side effects?
- Are there non-obvious edge cases?
- Is there a useful example?

Use tags when useful:

- `@param`
- `@returns`
- `@throws`
- `@example`
- `@remarks`
- `@defaultValue`
- `@see`
- `{@link ...}`

Do not add documentation that merely restates the identifier.

## Runtime boundaries

External data is untrusted until validated.

Examples include:

- HTTP request bodies
- HTTP responses
- environment variables
- JSON files
- message queues
- webhooks
- third-party APIs
- command-line input
- database JSON columns
- arbitrary decoded data

At those boundaries, `unknown` is acceptable and often correct.

It must not propagate through the application.

Validate it immediately with a runtime schema such as Zod.

After successful validation, use the validated type.

Prefer one runtime source of truth instead of separately maintaining an
interface that duplicates a Zod schema.

Example:

```ts
const MetadataResponseSchema = z.object({
  id: z.string(),
  title: z.string(),
  episodes: z.number().int().nonnegative()
});

const result = MetadataResponseSchema.parse(body);
```

If a named TypeScript type is genuinely required from a Zod schema,
deriving it from the schema is preferable to duplicating the structure.

Using `typeof` for this specific bridge between a runtime value and the
type system is acceptable when TypeScript requires it.

Do not use `any` as an escape hatch.

Do not leave `unknown` unresolved after validation should have occurred.

## Interfaces

Use interfaces when they represent a meaningful object contract.

Do not create an interface merely because a class exists.

Avoid redundant pairs such as:

```ts
interface AnimeService {
  getAnime(id: string): Promise<Anime | null>;
}

class AnimeServiceImpl implements AnimeService {
  // ...
}
```

When there is one concrete implementation and no meaningful abstraction
boundary, prefer the concrete class directly:

```ts
export class AnimeService {
  // ...
}
```

An interface becomes justified when the contract itself matters independently
of a particular implementation.

For example:

```ts
interface MetadataProvider {
  getAnime(id: string): Promise<Anime>;
}

class AniListMetadataProvider implements MetadataProvider {
  // ...
}

class TmdbMetadataProvider implements MetadataProvider {
  // ...
}
```

Do not use names such as `FooImpl`.

Name implementations according to what they actually are.

## Types

Prefer type aliases for:

- unions
- discriminated unions
- intersections
- aliases
- mapped types
- conditional types
- utility compositions
- result models

Prefer interfaces for meaningful object contracts when interface semantics
are useful.

Do not force either construct where the other communicates the intent better.

## Generics

Use generics when behavior genuinely works across multiple types and the
relationship between those types matters.

A generic should preserve useful type information.

Good:

```ts
interface Repository<TEntity, TId> {
  get(id: TId): Promise<TEntity | null>;
}
```

Bad:

```ts
function first<T>(values: readonly T[]): T | undefined {
  return values[0];
}
```

Bad:

```ts
function execute<T>(value: T): T {
  return value;
}
```

unless that abstraction has an actual semantic purpose.

Do not introduce generics merely to make code appear reusable.

Prefer concrete domain types until genuine reusable behavior exists.

## Functions and classes

Neither functions nor classes are inherently preferred.

Use a function when the behavior is naturally:

- stateless
- transformational
- procedural
- independent
- small and composable

Use a class when it meaningfully owns:

- state
- lifecycle
- invariants
- resources
- coordinated behavior
- a cohesive set of operations

A class should represent something.

Do not create a class merely to group unrelated functions.

Do not replace a clear function with a class solely to gain methods,
`this`, constructors, or inheritance.

Constructors should establish valid object state.

Avoid performing asynchronous work inside constructors.

Use inheritance only where the relationship is genuinely an
"is-a" relationship and shared behavior benefits from it.

Do not introduce inheritance merely to reuse implementation.

## Database ownership

The database is a singleton owned by the database module.

Never pass the database through:

- function parameters
- constructors
- factory parameters
- props
- configuration objects
- context objects
- dependency injection containers

Do not write:

```ts
new AnimeRepository(db);
```

Do not write:

```ts
createAnimeService({
  db
});
```

Import the canonical database instance from the database package/module
where persistence logic owns database access.

Do not add database plumbing merely to make dependencies look explicit.

## Fallbacks

Do not silently hide invalid or missing state behind fallback expressions.

Avoid using nullish coalescing as an automatic fallback for data that should
have been validated or required earlier.

Avoid:

```ts
const title = anime.title ?? "Unknown";
```

when `title` should actually be required.

Prefer making the invariant explicit:

```ts
if (!anime.title) {
  throw new InvalidAnimeError("Anime title is required");
}

const title = anime.title;
```

Defaults should live where the default actually belongs:

- schema definition
- configuration parsing
- domain construction
- explicit control flow

Do not scatter defensive fallbacks throughout business logic.

## Formatting

Prefer formatting that exposes structure instead of compressing it.

Good:

```ts
export type ImportResult =
  | { ok: true; imported: number }
  | {
      ok: false;
      reason:
        | "unsupported-format"
        | "invalid-data";
    };
```

Don't:

```ts
export type ImportResult =
  | { ok: true; imported: number }
  | { ok: false; reason: "unsupported-format" | "invalid-data" };
```

Good:

```ts
throw new MetadataRequestError("Failed to fetch metadata", {
  cause: error
});
```

Don't:

```ts
throw new MetadataRequestError("Failed to fetch metadata", { cause: error });
```

When a structure contains meaningful nested structure, open the scope so the
reader can visually understand it.

Do not expand trivial expressions merely for line count.

## Overall rule

Prefer code that communicates its domain and behavior directly.

Do not confuse architecture with indirection.

Do not confuse abstraction with quality.

Do not confuse fewer lines with simpler code.

The best implementation is the smallest design that accurately expresses
the domain, enforces its invariants, validates its boundaries, and remains
easy to understand.
