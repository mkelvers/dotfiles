# Review checklist

Use this checklist when creating or reviewing meaningful TypeScript code.

## Abstractions

For every new function, interface, class, wrapper, factory, helper, service,
adapter, or generic:

- What responsibility does it own?
- Who consumes it?
- What semantic boundary does it establish?
- What would become worse if it were removed?
- Is it merely forwarding another API?
- Is it merely renaming another function?
- Is it being created because an architecture pattern suggests it should
  exist rather than because the domain requires it?

Delete abstractions that provide no meaningful value.

## Functions

For each function:

- Does this operation deserve a name?
- Does the function establish useful behavior or merely forward another call?
- Is its responsibility cohesive?
- Is its input properly typed?
- Has external input already been validated?
- Does it have useful documentation?
- Could its contract be simpler?

## Interfaces

For each interface:

- Is there a real contract?
- Does anything actually depend on the contract independently of one
  implementation?
- Are multiple implementations plausible or already present?
- Is the interface merely mirroring a class?
- Would using the concrete type be clearer?

Avoid unnecessary:

```ts
Foo
FooImpl
```

pairs.

## Classes

For each class:

- What concept does this represent?
- What state does it own?
- What invariants does it maintain?
- What lifecycle does it manage?
- Do its methods belong together?
- Would a few independent functions actually be clearer?
- Is inheritance genuinely needed?
- Does the constructor establish valid state?

Do not use a class simply to namespace functions.

Do not reject a class when state, lifecycle, or cohesive behavior makes it
the clearer model.

## Generics

For every generic parameter:

- What is allowed to vary?
- What relationship is preserved?
- Does this improve type safety?
- Does this avoid genuine duplication?
- Would a concrete domain type communicate more clearly?

Remove decorative generics.

## Runtime validation

For every external boundary:

- Is the incoming value genuinely trusted?
- If not, is it validated immediately?
- Is there a Zod schema or equivalent runtime schema?
- Does `unknown` disappear immediately after validation?
- Are manually duplicated runtime and compile-time structures being avoided?
- Is `any` being used as an escape hatch?

## Errors

- Are failures modeled according to how callers handle them?
- Are domain errors meaningful?
- Is the original `cause` preserved?
- Are expected outcomes represented cleanly?
- Are fallback values hiding an invariant violation?

## Database

Reject code that passes the database through:

- constructors
- function arguments
- factories
- options
- context
- props
- dependency injection containers

The database is imported from the canonical singleton module.

## Nullability and defaults

- Is `null` or `undefined` genuinely part of the domain?
- Could validation establish the value earlier?
- Is `??` hiding missing or invalid state?
- Are defaults centralized at the boundary where configuration is created?
- Are downstream functions receiving already-normalized data?

## Documentation

For exported APIs:

- Is the purpose documented?
- Are important parameters explained?
- Is return behavior clear?
- Are meaningful errors documented?
- Are lifecycle rules documented?
- Are examples present where usage is non-obvious?

Do not add comments that simply repeat the implementation.

## Formatting

- Are meaningful nested structures visually expanded?
- Are complex unions readable?
- Are configuration objects easy to scan?
- Are error options expanded?
- Has compact formatting hidden important structure?

## Final test

Ask:

> If another developer opened only the public types, declarations,
> documentation, and surrounding module structure, would they understand
> how this code is intended to be used?

Then ask:

> Is any part of this design present only because it looked like
> "good architecture"?

If so, simplify it.
