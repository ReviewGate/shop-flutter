# ADR-003. Screen states and money

## Context
A screen that draws the "success" case only shows an endless spinner on a network error. Dollars in a
`double` on cart totals diverges from the receipt: `0.1 + 0.2 != 0.3`.

## Decision
- Every load handles **three states**: loading, error, empty result
  (the status is modelled as an `enum` in the Notifier). The error branch is mandatory.
- Money is stored and passed as a whole number of cents (`int`). `double` is banned for money,
  formatting goes only through `Money.formatCents`.

## Consequences
The screen stays alive on failure; there are no rounding errors in the totals.

Checked automatically: the rules `three-states-on-load`, `money-in-minor-units`.
