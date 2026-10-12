# Style and formatting

Formatting should reveal structure.

Do not compress code merely because it technically fits on one line.

## Open meaningful nested scopes

Prefer:

```ts
export type ImportResult =
  | {
      ok: true;
      imported: number;
    }
  | {
      ok: false;
      reason:
        | "unsupported-format"
        | "invalid-data";
    };
```

over:

```ts
export type ImportResult =
  | { ok: true; imported: number }
  | { ok: false; reason: "unsupported-format" | "invalid-data" };
```

The expanded version makes each state visually distinct.

## Object arguments

When an object argument carries meaningful configuration or metadata,
expand it.

Prefer:

```ts
throw new MetadataRequestError("Failed to fetch metadata", {
  cause: error
});
```

over:

```ts
throw new MetadataRequestError("Failed to fetch metadata", { cause: error });
```

Similarly:

```ts
registerCron({
  name: "sync-anime",
  pattern: "0 * * * *",
  run: syncAnime
});
```

rather than unnecessarily compressing the structure.

## Do not over-expand trivial code

This does not mean every object requires five lines.

Use structure where structure helps communicate meaning.

## Fallback expressions

Do not use `??` as a general-purpose way to hide missing values.

Avoid:

```ts
const limit = options.limit ?? 20;
```

when configuration parsing should own the default.

Prefer applying defaults once when configuration enters the system.

For example, use a schema or explicit normalization step.

Then downstream code receives a fully established configuration.

This keeps fallback semantics centralized instead of scattered throughout
business logic.

## Naming

Names should describe domain concepts.

Avoid vague names such as:

- `data`
- `value`
- `item`
- `handler`
- `manager`
- `helper`
- `utils`
- `processor`

unless those names are genuinely accurate in context.

Avoid suffixes such as:

- `Impl`
- `Base`
- `Abstract`
- `Helper`

when they merely compensate for weak modeling.

Prefer:

```ts
AniListMetadataProvider
```

over:

```ts
MetadataProviderImpl
```

## File ownership

Put code where its domain responsibility belongs.

Do not place a generic date function in an anime module merely because that
module currently uses it.

Do not create a global utility file for unrelated leftovers.

A file should have a coherent reason to exist.
