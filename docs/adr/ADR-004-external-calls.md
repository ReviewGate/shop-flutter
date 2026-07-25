# ADR-004. Network calls carry a timeout

## Context
A mobile network drops silently: without a timeout the request hangs and the screen stays in the
loading state forever — the user simply closes the app.

## Decision
- Network calls run with `.timeout(...)` (the constant lives in `ApiClient`).
- A network error puts the screen into the error state with a way to retry (see ADR-003).

## Consequences
A hung server no longer turns into an endless spinner.

Checked automatically: the rule `timeouts-on-external-calls`.
