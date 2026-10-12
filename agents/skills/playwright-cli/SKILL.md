---
name: playwright-cli
description: Automate browser interactions, test web pages and work with Playwright tests.
allowed-tools: Bash(playwright-cli:*) Bash(npx playwright:*) Bash(npx --no-install playwright:*)
---

# Browser automation with playwright-cli

Run `playwright-cli --help` for the command list and `playwright-cli <command> --help` for flags. This file holds only what `--help` doesn't say.

## This Mac

Open sessions with `--browser chromium`. Bundled Chromium is installed and the default Chrome channel is not. `playwright-cli -s=<name> open <url> --browser chromium` starts a named session, and later commands with the same `-s` reuse it.

## Working loop

1. `open` or `goto <url>`. Every command prints the page URL, title, and a snapshot file path.
2. Read the snapshot. Elements carry refs like `e15`. Act on refs: `click e15`, `fill e5 "text" --submit`.
3. Without a ref, use a CSS selector or a Playwright locator: `click "getByRole('button', { name: 'Submit' })"`.
4. Re-snapshot after the page changes. Refs go stale.
5. `close` when done, `close-all` to stop every browser.

Snapshots are cheaper than screenshots, so prefer them. On a large page, `find "text"` or `find --regex "..."` returns matching nodes with context, and `snapshot --depth=4` or `snapshot e34` shrinks the output. `eval "el => el.getAttribute('data-testid')" e5` reads attributes the snapshot omits. `--mobile` emulation gives smaller snapshots when a mobile layout is acceptable.

Sessions are in-memory by default. `--persistent` keeps the profile, and `-s=<name> delete-data` clears it.

## References

Read the one that matches the task.

| Task | Read |
| --- | --- |
| Running or debugging Playwright tests | [playwright-tests.md](references/playwright-tests.md) |
| Generating, planning, or healing tests | [test-generation.md](references/test-generation.md) |
| Mocking requests | [request-mocking.md](references/request-mocking.md) |
| Running Playwright code | [running-code.md](references/running-code.md) |
| Session management | [session-management.md](references/session-management.md) |
| Cookies and localStorage | [storage-state.md](references/storage-state.md) |
| Tracing | [tracing.md](references/tracing.md) |
| Video recording | [video-recording.md](references/video-recording.md) |
| Attaching screenshots or video to a PR | [pr-attachments.md](references/pr-attachments.md) |
| Element attributes | [element-attributes.md](references/element-attributes.md) |
