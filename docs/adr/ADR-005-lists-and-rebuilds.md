# ADR-005. Lists and rebuilds

## Context
`ListView(children: [...])` creates every item at once — on a long catalogue that is a noticeable
drop. Without `const` an unchanged subtree is rebuilt on every rebuild.

## Decision
- Long and dynamic lists are built through `ListView.builder`/`SliverList`. The items
  of a dynamic list carry a `key` holding a stable identifier.
- Immutable widgets are declared `const`.

## Consequences
Lists are built lazily; there are no extra rebuilds.

Checked automatically: the rules `lazy-list-builder`, `const-constructors`.
