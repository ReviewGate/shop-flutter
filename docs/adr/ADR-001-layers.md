# ADR-001. Layers: the network in data, the state in a provider

## Context
A widget that goes to the network itself can be neither tested nor reused: the loading logic
is spread across the UI and runs on every rebuild.

## Decision
- Network calls live only in the `data` layer (`ApiClient` + repositories). A Notifier or a widget never uses
  the `http` package directly.
- A screen receives data and actions only through a `ChangeNotifier` from the provider. A widget never
  create a repository or reach into the data layer itself.

## Consequences
The screen depends on a single source of state; how the data is obtained changes without touching the UI.

Checked automatically: the rules `state-through-provider`, `network-only-in-data-layer`.
