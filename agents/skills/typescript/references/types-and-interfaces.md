# Types, interfaces, schemas, and generics

Types should model real information.

Avoid types that exist merely because TypeScript permits them.

## Interfaces

Use an interface when describing a meaningful object contract.

Example:

```ts
export interface Scheduler {
  /**
   * Starts registered jobs.
   */
  start(): void;

  /**
   * Stops all active jobs.
   */
  stop(): void;
}
```

Do not create an interface solely because one class happens to exist.

## Type aliases

Use type aliases naturally for unions and type composition.

Example:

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

Discriminated unions are particularly useful when each state carries
different information.

Prefer them over loosely related optional fields.

Avoid:

```ts
interface ImportResult {
  ok: boolean;
  imported?: number;
  reason?: string;
}
```

because invalid combinations become representable.

## Runtime schemas

TypeScript types and interfaces do not exist at runtime and therefore cannot
validate external data.

When runtime validation is required, do not define both an interface and a
Zod schema containing the same structure.

Avoid:

```ts
interface CreateAnimeRequest {
  title: string;
  episodes: number;
}

const CreateAnimeRequestSchema = z.object({
  title: z.string().min(1),
  episodes: z.number().int().nonnegative()
});
```

This creates two sources of truth that can drift apart.

Prefer the runtime schema as the source of truth:

```ts
export const CreateAnimeRequestSchema = z.object({
  title: z.string().min(1),
  episodes: z.number().int().nonnegative()
});

export type CreateAnimeRequest =
  z.infer<typeof CreateAnimeRequestSchema>;
```

The schema defines the runtime contract.

The TypeScript type is derived from that same contract.

Use this pattern for data that requires runtime validation, such as:

* HTTP request bodies
* API responses
* environment variables
* webhooks
* configuration files
* decoded JSON
* external service payloads

Do not manually duplicate the same structure as both an interface and a
runtime schema.

After parsing:

```ts
const request = CreateAnimeRequestSchema.parse(body);
```

`request` already has the inferred `CreateAnimeRequest` type.

Do not add another wrapper or annotation unless it provides meaningful value.

Interfaces should still be used for contracts that are not runtime data
schemas, such as service capabilities, class contracts, or extensible object
APIs.

## `unknown`

Avoid introducing `unknown` into application APIs.

Do not create functions whose public contract accepts `unknown` merely so
they can immediately validate it.

Avoid:

```ts
function parseWebhook(body: unknown) {
  return WebhookSchema.parse(body);
}
```

This function adds no meaningful abstraction over:

```ts
const webhook = WebhookSchema.parse(body);
```

Validation should happen directly at the boundary where untrusted data
enters the application.

For example:

```ts
const body = await request.json();
const webhook = WebhookSchema.parse(body);
```

After validation, pass the validated value through the application:

```ts
await processWebhook(webhook);
```

The application-facing function should accept the actual validated type:

```ts
async function processWebhook(webhook: Webhook) {
  // ...
}
```

Prefer framework integrations that validate and type input before it reaches
business logic when available.

For example, if a framework can validate a request body against a Zod schema
and provide the parsed result directly, prefer that over manually carrying an
untyped value through another function.

`unknown` is acceptable only at a genuine external boundary where TypeScript
cannot know the value yet.

It should not become part of the normal domain API.

Do not:

* create `unknown` parameters unnecessarily
* forward `unknown` between functions
* wrap schema parsing in trivial helper functions
* cast unvalidated input into a trusted type
* use `any` to avoid validation

The preferred flow is:

```text
external input
      ↓
runtime validation
      ↓
validated domain/application type
      ↓
business logic
```

Keep the unvalidated representation confined to the boundary itself.

## `any`

Avoid `any`.

`any` disables the guarantees that make TypeScript useful.

Use it only when interacting with an API that genuinely cannot be modeled
and there is no safer alternative.

That should be exceptional.

## Zod as the source of truth

Do not maintain a Zod schema and a manually duplicated TypeScript structure
unless there is a concrete reason.

Avoid:

```ts
interface MetadataResponse {
  id: string;
  title: string;
}

const MetadataResponseSchema = z.object({
  id: z.string(),
  title: z.string()
});
```

The same structure now exists twice.

Prefer the runtime schema as the source of truth where runtime validation
is required.

If a named type is required, derive it from the schema.

This is one of the legitimate situations where `typeof` may be necessary
because TypeScript needs the type of a runtime declaration.

Do not use `typeof` gratuitously elsewhere just to manufacture types.

## Generics

A generic should represent a real relationship.

Good:

```ts
export interface Page<TItem> {
  items: readonly TItem[];
  nextCursor: string | null;
}
```

Good:

```ts
export function chunk<T>(
  values: readonly T[],
  size: number
): T[][] {
  // ...
}
```

Bad:

```ts
export function wrap<T>(value: T) {
  return {
    value
  };
}
```

when the wrapper has no actual semantic purpose.

Before adding a generic, ask:

- Which types are allowed to vary?
- What relationship must remain intact?
- Does the generic preserve information?
- Does the generic remove genuine duplication?
- Would a concrete domain type be clearer?

Do not turn domain code into a generic framework prematurely.

## Nullability

Use `null` or `undefined` when absence is genuinely part of the domain.

Do not introduce nullable values merely to avoid modeling states properly.

If an anime must have a title after creation, make that invariant true at
construction or validation time.

Do not compensate later with:

```ts
anime.title ?? "Unknown"
```

If absence represents a meaningful state, model that state explicitly.
