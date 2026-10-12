---
name: architecture
description: Design, review, and improve codebase architecture with shared deep-module vocabulary and a maintained domain model. Use when designing or reshaping a module's interface, deciding where a seam goes, scanning a codebase for deepening opportunities, making code more testable or AI-navigable, sharpening terminology, or writing or editing a CONTEXT.md or an ADR.
---

# Architecture

Design **deep modules**: a lot of behaviour behind a small interface, placed at a clean seam, testable through that interface. The payoff is leverage for callers, locality for maintainers, and testability for everyone. Keep the domain model (`CONTEXT.md`, ADRs) current while you work.

Pick the mode that fits the request:

- **Design** a module or interface: use the vocabulary and principles below.
- **Scan** a codebase for deepening opportunities: see [Scan](#scan).
- **Model** the domain: see [Domain model](#domain-model).

## Glossary

Use these terms exactly. Don't substitute "component," "service," "API," or "boundary."

**Module**: anything with an interface and an implementation. Scale-agnostic: a function, class, package, or tier-spanning slice. _Avoid_: unit, component, service.

**Interface**: everything a caller must know to use the module correctly. The type signature, plus invariants, ordering constraints, error modes, required configuration, and performance characteristics. _Avoid_: API, signature (too narrow).

**Implementation**: what's inside a module. Distinct from **adapter**: a small adapter can have a large implementation (a Postgres repo), and a large adapter a small one (an in-memory fake).

**Depth**: leverage at the interface. How much behaviour a caller or test can exercise per unit of interface they must learn. **Deep** means a lot of behaviour behind a small interface. **Shallow** means the interface is nearly as complex as the implementation.

**Seam** _(Michael Feathers)_: a place where you can alter behaviour without editing in that place. The location where a module's interface lives. Where to put it is a separate decision from what goes behind it. _Avoid_: boundary (overloaded with DDD's bounded context).

**Adapter**: a concrete thing that satisfies an interface at a seam. Names a role, not what's inside.

**Leverage**: what callers get from depth. One implementation pays back across N call sites and M tests.

**Locality**: what maintainers get from depth. Change, bugs, knowledge, and verification concentrate in one place. Fix once, fixed everywhere.

Relationships: a module has exactly one interface. A seam is where that interface lives. An adapter sits at a seam and satisfies the interface. Depth produces leverage for callers and locality for maintainers.

## Principles

- **Depth is a property of the interface, not the implementation.** A deep module can be built from small, mockable parts, as long as they aren't part of the interface. It can have internal seams (private, used by its own tests) as well as the external seam at its interface.
- **Deletion test.** Imagine deleting the module. If complexity vanishes, it was a pass-through. If it reappears across N callers, it was earning its keep.
- **The interface is the test surface.** Callers and tests cross the same seam. If you want to test past the interface, the module is the wrong shape.
- **One adapter is a hypothetical seam. Two is a real one.** Don't add a seam unless something varies across it.

When designing an interface, ask: can I cut methods, simplify parameters, hide more inside?

Testable interfaces:

1. Accept dependencies, don't create them. `processOrder(order, paymentGateway)`, not `new StripeGateway()` inside.
2. Return results, don't mutate. `calculateDiscount(cart): Discount`, not `applyDiscount(cart): void`.
3. Keep the surface small. Fewer methods and params mean fewer tests and simpler setup.

Rejected framings: depth as implementation-lines over interface-lines (rewards padding), "interface" as the TypeScript keyword or a class's public methods (too narrow), and "boundary."

Go deeper:

- Deepening a cluster given its dependencies: [references/deepening.md](references/deepening.md).
- Comparing alternative interfaces with parallel sub-agents: [references/design-it-twice.md](references/design-it-twice.md).

## Scan

Surface friction and propose **deepening opportunities**: refactors that turn shallow modules into deep ones. Explicit requests only; don't start a scan unprompted.

### 1. Explore

Decide where to look first. If the user named a module, subsystem, or pain point, take it. Otherwise read back through `git log --oneline` for hot spots (files that keep changing) and weight those. Deepening pays off where change happens. If changes are scattered, widen the net.

Read `CONTEXT.md` and ADRs in the area first. Then spawn a sub-agent to walk the code and note friction:

- Where does understanding one concept mean bouncing between many small modules?
- Where is the interface nearly as complex as the implementation?
- Where were pure functions extracted for testability while the real bugs hide in how they're called?
- Where do tightly coupled modules leak across seams?
- What is untested, or hard to test through its current interface?

Apply the deletion test to anything you suspect is shallow. "Deleting concentrates complexity" is the signal.

### 2. Report candidates

Write a self-contained HTML report to the OS temp directory (`$TMPDIR`, falling back to `/tmp`) as `architecture-review-<timestamp>.html`, so nothing lands in the repo. Open it and give the user the absolute path. Scaffold, diagrams, and styling are in [references/html-report.md](references/html-report.md).

Each candidate gets a card: files, problem, solution in plain English, benefits in terms of locality and leverage and test improvement, a before/after diagram, and a strength badge (`Strong`, `Worth exploring`, `Speculative`). End with a top recommendation.

Use `CONTEXT.md` words for the domain ("the Order intake module," not "the FooBarHandler") and this glossary for the architecture. If a candidate contradicts an ADR, show it only when the friction justifies reopening the ADR, and flag it on the card. Don't list every refactor an ADR forbids.

Don't propose interfaces yet. End with: "Which of these would you like to explore?"

### 3. Interview

Once the user picks one, walk the decision tree with them one question at a time: constraints, dependencies, the shape of the deepened module, what sits behind the seam, which tests survive. Update the domain model as decisions land (see below). To compare interface options, use [references/design-it-twice.md](references/design-it-twice.md).

## Domain model

Build and sharpen `CONTEXT.md` and ADRs as you design. This is the active work of challenging terms and writing them down the moment they settle. Merely reading `CONTEXT.md` for vocabulary doesn't need this section.

Most repos have one `CONTEXT.md` at the root and ADRs in `docs/adr/`. If a `CONTEXT-MAP.md` exists, the repo has several contexts, each with its own `CONTEXT.md` and `docs/adr/`, plus system-wide ADRs at the root. Create files lazily, when there is something to write. Formats: [references/context-format.md](references/context-format.md), [references/adr-format.md](references/adr-format.md).

During a session:

- **Challenge against the glossary.** When a term conflicts with `CONTEXT.md`, say so immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y."
- **Sharpen fuzzy language.** Propose one canonical term for vague or overloaded ones. "Do you mean the Customer or the User?"
- **Stress-test with scenarios.** Invent edge cases that force the user to be precise about where concepts divide.
- **Cross-check the code.** If the code contradicts what the user says, surface it. "The code cancels whole Orders, but you said partial cancellation exists."
- **Update `CONTEXT.md` inline**, as each term resolves, not in a batch. It is a glossary and nothing else: no implementation details, no spec, no scratch notes.
- **Offer ADRs sparingly.** Only when the decision is hard to reverse, surprising without context, and the result of a real trade-off. If any of the three is missing, skip it. Also offer one when the user rejects a candidate for a load-bearing reason a future scan would need, so it isn't re-suggested. Skip ephemeral reasons like "not now."
