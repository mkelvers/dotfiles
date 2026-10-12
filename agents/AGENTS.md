# Agent instructions

## Writing
Use the `unslop` skill for everything you write to me. Say plainly what needs to happen, what happened, and what you did. No filler, no hedging, no recap of the obvious.

## Library docs
For any question about a library, framework, SDK, API, or CLI, fetch current docs with Context7 instead of answering from memory. Call `resolve-library-id` (skip it if I give a `/org/project` ID), pick the best match by name, relevance, reputation, and benchmark score, then call `query-docs` with my full question and answer from the result.
