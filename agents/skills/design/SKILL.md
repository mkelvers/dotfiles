---
name: design
description: Builds, restyles, and reviews web UI and its motion. Use when creating or polishing an interface, adding or reviewing animation, fixing janky animation, making a web app feel native on a phone, or reviewing accessibility.
---

# Design

For any new page, landing page, hero, or redesign, start with `references/quiet-ui.md`. It sets how to find the page's intent and make it obvious to the user, and wins over `frontend-design.md` where they disagree. Start with `references/emil-design-eng.md` for any other UI task. Add the other references below only when the task matches, and read each one in full.

The project's stack and tokens win. Match its framework, CSS conventions, and existing easing tokens before adding new ones. Change the smallest set of properties that fixes the problem, then check the result in a browser, including slow motion and reduced motion for anything animated.

## Intent

`quiet-ui.md` has the reasoning, the per-site-type structures, and the questions to ask.

- Before designing a page, understand what it's for. Ask about whatever the request leaves open, the way a designer would in a first meeting. Don't guess from the codebase.
- Open the matching screenshots in `references/images/` before designing. If none match, ask for some.
- Follow the category's conventions. E-commerce looks like e-commerce. Novelty goes into visuals, not into where things are.
- One primary action per screen, and it is the most prominent element. Everything else is visibly secondary.
- A first-time visitor knows where they are, what they can do, and what to do next within five seconds.
- Remove competing asks (popups, carousels, equal-weight promos), not content.

## Rules

Agents break these most often. `emil-design-eng.md` has the reasoning.

- Decide first whether it should animate. Anything used 100+ times a day, and anything triggered by keyboard, gets no animation.
- Enter and exit use ease-out, never ease-in. Use custom curves, not CSS keywords: `cubic-bezier(0.23, 1, 0.32, 1)` for interactions, `cubic-bezier(0.77, 0, 0.175, 1)` for on-screen movement, `cubic-bezier(0.32, 0.72, 0, 1)` for drawers.
- Keep UI motion under 300ms, press feedback at 100 to 160ms, and exits faster than entrances.
- Animate `transform` and `opacity` only. Never `transition: all`.
- Pressable elements get `scale(0.97)` on `:active`. Nothing starts from `scale(0)`; start at 0.9 to 0.95 with opacity 0.
- Popovers scale from their trigger. Modals stay centered.
- Use CSS transitions, not keyframes, for anything that can retrigger quickly. Keyframes restart from zero.
- Gate hover effects behind `@media (hover: hover) and (pointer: fine)`.
- Honor `prefers-reduced-motion`: drop movement, keep opacity and color changes.
- Stagger entrances by 30 to 80ms per item.
- Report UI code review findings as one table with Before, After, and Why columns.

## References

All files are in `references/`.

- `quiet-ui.md`: intentional UI. Understanding the intent first, one primary action per screen, familiar structure, review checklist. Read first for new pages.
- `images/`: screenshots the user likes, indexed in `images/README.md` with the lesson each teaches. Open the matching ones before designing.
- `frontend-design.md`: a distinctive look for a new UI or redesign (direction, typography, palette, layout). `quiet-ui.md` overrides it where they conflict.
- `design-principles.md`: visual hierarchy, accessibility, composition, consistency, and tokens when designing or reviewing a component or system.
- `design-craft.md`: judging good against poor design. Hierarchy, typography, usability heuristics, laws of UX, emotion, deceptive patterns, and a screen review checklist, each tied to a named source.
- `web-interface-guidelines.md`: accessibility, forms, focus, and semantics review, reported as `file:line`.
- `apple-design.md`: gestures, springs, drag, sheets, momentum, and interruptible motion.
- `animate.md`, then `animate-recipes.md`: build an animation from scratch.
- `review-animations.md`, then `review-animations-standards.md`: review animation code or a diff.
- `improve-animations.md`, `improve-animations-audit.md`, `improve-animations-plan-template.md`: audit all motion in a codebase and plan fixes.
- `find-animation-opportunities.md`: find places that should animate and places that shouldn't.
- `animation-performance.md`, `performance-cheatsheet.md`: dropped frames, choosing which property to animate, `will-change`.
- `animation-vocabulary.md`: names for effects.
- `break-ui.md`, then `break-ui-catalog.md`: stress-test a screen with worst-case data.
- `mobile-native.md`: make a web app feel native on a phone.
- `prototype.md`, then `prototype-picker.md`: build several versions of a UI piece behind a switcher.

## Sources

Merged from Emil Kowalski's skills (MIT, `LICENSE`), `frontend-design` from anthropics/skills (Apache-2.0, `LICENSE-frontend-design.txt`), and Vercel's Web Interface Guidelines (MIT, `LICENSE-vercel.txt`, snapshot from 2026-10-25). `design-principles.md` is reworked from the HeroUI v3 design principles page. Some references still name each other by their old skill names, such as `animate` or `review-animations`. Each name matches the file of the same name above.
