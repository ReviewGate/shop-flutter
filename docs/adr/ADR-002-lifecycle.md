# ADR-002. The lifecycle: dispose, mounted, no Futures in build

## Context
Three classic Flutter mistakes, each of which is only caught in production:
a controller without `dispose()` leaks; `setState` after an `await` on a removed widget throws;
A `Future` created in `build()` is recreated on every rebuild — the request goes out endlessly.

## Decision
- Everything created in `State` (`TextEditingController`, `ScrollController`,
  `AnimationController`, `StreamSubscription`, `Timer`) is released in `dispose()`.
- After an `await`, touching `BuildContext` or `setState` happens only after a `mounted` check.
- A `Future`/`Stream` is never created in `build()`: only in `initState`, in a `State` field or in
  the provider.

## Consequences
Screens stop leaking, stop crashing after they close and stop hammering the network on every rebuild.

Checked automatically: the rules `dispose-controllers-and-subscriptions`,
`mounted-after-async-gap`, `no-future-in-build`.
