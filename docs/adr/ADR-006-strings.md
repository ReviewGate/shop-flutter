# ADR-006. Text comes from AppStrings

## Context
String literals scattered across widgets can be neither translated nor edited
centrally.

## Decision
- User-facing text comes from `AppStrings` (we are getting ready to move to
  arb localisation) rather than being written as a literal in a widget.

## Consequences
Text is edited in one place; moving to localisation becomes a mechanical replacement.

Checked automatically: the rule `text-via-app-strings`.
