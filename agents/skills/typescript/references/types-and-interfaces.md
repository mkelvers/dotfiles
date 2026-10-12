# Types, interfaces, schemas, and generics

Types should model real information, not whatever TypeScript happens to permit.

## Interfaces

Use an interface for a meaningful object contract. When one class is the only implementation, use the class (see [api-design.md](api-design.md)).

```ts
export interface Scheduler {
  /** Starts registered jobs. */
  start(): void;

  /** Stops all active jobs. */
  stop(): void;
}
```

## Type aliases

Use aliases for unions and type composition. Prefer discriminated unions over loosely related optional fields, since each state then carries only its own information:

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

Avoid this shape, where invalid combinations are representable:

```ts
interface ImportResult {
  ok: boolean;
  imported?: number;
  reason?: string;
}
```

## Runtime schemas

Interfaces and types don't exist at runtime, so they can't validate external data (request bodies, API responses, env vars, webhooks, config files, decoded JSON). For those, the runtime schema is the one source of truth and the type derives from it.

Avoid, because the structure now exists twice and can drift:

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

Prefer:

```ts
export const CreateAnimeRequestSchema = z.object({
  title: z.string().min(1),
  episodes: z.number().int().nonnegative()
});

export type CreateAnimeRequest =
  z.infer<typeof CreateAnimeRequestSchema>;
```

This is one of the legitimate uses of `typeof`: TypeScript needs the type of a runtime declaration. Don't use it elsewhere to manufacture types.

After parsing, `request` already has the inferred type. Add no wrapper or annotation.

```ts
const request = CreateAnimeRequestSchema.parse(body);
```

Interfaces still fit contracts that aren't runtime data: service capabilities, class contracts, extensible object APIs.

## `unknown`

`unknown` belongs only at a genuine external boundary, where TypeScript can't know the value yet. Keep it out of application APIs.

Don't write a function whose contract accepts `unknown` just to validate it. It adds nothing over the direct call:

```ts
// Avoid
function parseWebhook(body: unknown) {
  return WebhookSchema.parse(body);
}

// Prefer, at the boundary
const body = await request.json();
const webhook = WebhookSchema.parse(body);
await processWebhook(webhook);
```

Application functions accept the validated type:

```ts
async function processWebhook(webhook: Webhook) {
  // ...
}
```

If the framework can validate a body against a Zod schema and hand you the parsed result, use that over carrying an untyped value into another function.

Also avoid forwarding `unknown` between functions, casting unvalidated input into a trusted type, and using `any` to skip validation.

```text
external input → runtime validation → validated type → business logic
```

## `any`

Avoid it. `any` switches off the guarantees that make TypeScript useful. Use it only for an API that genuinely can't be modeled and has no safer alternative.

## Generics

A generic should represent a real relationship.

```ts
// Good
export interface Page<TItem> {
  items: readonly TItem[];
  nextCursor: string | null;
}

// Good
export function chunk<T>(
  values: readonly T[],
  size: number
): T[][] {
  // ...
}

// Bad: the wrapper has no semantic purpose
export function wrap<T>(value: T) {
  return {
    value
  };
}
```

Before adding one, ask which types vary, what relationship must stay intact, whether it preserves information or removes real duplication, and whether a concrete domain type would be clearer. Don't turn domain code into a generic framework early.

## Nullability

Use `null` or `undefined` when absence is part of the domain, and model a meaningful absence as an explicit state. Don't make a field nullable to avoid modeling states properly. If a title must exist after creation, make that true at construction or validation time. Defaults are covered in [errors-and-results.md](errors-and-results.md).
