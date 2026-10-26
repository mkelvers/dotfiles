---
name: design
description: Interface design and motion craft for web and mobile UI. Covers Emil Kowalski's design engineering (polish, easing, timing, springs, component details), Apple's fluid-interface principles, building, reviewing, auditing and speeding up animations, naming effects, stress-testing UI with worst-case data, native feel on phones, React Native and Expo motion, Swift, Sonner toasts, UI library choice, and UI prototypes. Use for any task that builds, restyles, reviews or animates UI, including "make it look better", "polish this", "add motion", "why is this animation janky", or "review my UI".
---

# Design

One skill, many references. Read this file, pick the reference that matches the task, read it in full, then work. Several tasks need two or three. Most UI work needs `emil-design-eng` first.

Sources, merged here unchanged except that each reference lost its frontmatter and "Initial Response" greeting, and sibling-file names were updated:

- Emil Kowalski's skills, https://github.com/emilkowalski/skills (MIT, `LICENSE`). These references still name each other by their old skill names. The table maps those names to files.
- `frontend-design` from https://github.com/anthropics/skills (Apache-2.0, `LICENSE-frontend-design.txt`).
- Web Interface Guidelines from https://github.com/vercel-labs/web-interface-guidelines (MIT, `LICENSE-vercel.txt`). The original skill fetched the rules on every run. This copy is a snapshot from 2026-10-25, so it works offline and goes stale.

## Pick the reference

| Task | Read |
| --- | --- |
| Build or restyle any UI, review UI code, general polish | `references/emil-design-eng.md` |
| New UI or a redesign where the look should be distinctive: aesthetic direction, typography, palette, layout | `references/frontend-design.md` |
| Review UI code for accessibility, forms, focus, semantics and other web rules, reported as `file:line` | `references/web-interface-guidelines.md` |
| Gestures, springs, drag, sheets, momentum, interruptible motion, translucency, typography, reduced motion | `references/apple-design.md` |
| Build an animation from scratch | `references/animate.md`, then `references/animate-recipes.md` |
| Review animation code or a diff | `references/review-animations.md`, then `references/review-animations-standards.md` |
| Audit all motion in a codebase and plan fixes | `references/improve-animations.md`, `references/improve-animations-audit.md`, `references/improve-animations-plan-template.md` |
| Find places that should animate, and places that shouldn't | `references/find-animation-opportunities.md` |
| Janky or dropped frames, choosing which property to animate, `will-change` | `references/animation-performance.md`, `references/performance-cheatsheet.md` |
| "What is that effect called?" | `references/animation-vocabulary.md` |
| Stress-test a screen with worst-case data | `references/break-ui.md`, then `references/break-ui-catalog.md` |
| Web app that should feel native on a phone | `references/mobile-native.md` |
| React Native or Expo motion, gestures, haptics | `references/animate-expo.md`, then `references/animate-expo-recipes.md` |
| Toasts with Sonner | `references/ask-sonner.md`, then `references/ask-sonner-api.md` |
| Choosing a UI library or component package | `references/pick-ui-library.md` |
| Several versions of a UI piece behind a switcher | `references/prototype.md`, then `references/prototype-picker.md` |
| Swift code | `references/write-swift.md` |

## Rules that apply to every UI task

These come from `emil-design-eng`. They are the ones agents break most. The reference has the reasoning.

- Decide first whether it should animate. Anything used 100+ times a day, and anything triggered by keyboard, gets no animation.
- Enter and exit use ease-out. Never ease-in on UI. Use custom curves, not the CSS keywords: `cubic-bezier(0.23, 1, 0.32, 1)` for interactions, `cubic-bezier(0.77, 0, 0.175, 1)` for on-screen movement, `cubic-bezier(0.32, 0.72, 0, 1)` for drawers.
- UI motion stays under 300ms. Press feedback is 100 to 160ms. Exits are faster than entrances.
- Animate `transform` and `opacity` only. Never `transition: all`.
- Pressable elements get `scale(0.97)` on `:active`.
- Never start from `scale(0)`. Start from 0.9 to 0.95 with opacity 0.
- Popovers scale from their trigger. Modals stay centered.
- Use CSS transitions, not keyframes, for anything that can be triggered rapidly. Keyframes restart from zero.
- Gate hover effects behind `@media (hover: hover) and (pointer: fine)`.
- Support `prefers-reduced-motion`: drop movement, keep opacity and color changes.
- Stagger entrances by 30 to 80ms per item.
- When reviewing UI code, report findings as one markdown table with Before, After and Why columns.

## Working in a project

The project's stack and tokens win. Match its framework, its utility classes or CSS conventions, and its existing easing tokens before adding new ones. Read the target file first, change the smallest set of properties that fixes the problem, then look at the result in a browser. Check the slow-motion and reduced-motion cases for anything animated.
