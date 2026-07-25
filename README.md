# Shelf — the storefront (Flutter)

The mobile storefront: a product catalogue and a cart. Flutter 3.27 + Provider (ChangeNotifier),
http client.

## Development

```bash
flutter pub get
flutter run
```

## Layout

```
lib/
├── data/     ApiClient (the timeout) + repositories + models (ADR-001)
├── state/    CatalogNotifier/CartNotifier — the screen state (ADR-001)
├── ui/       CatalogScreen, ProductCard, CartBadge, CartScreen
├── common/   money in cents (ADR-003), AppStrings (ADR-006)
└── main.dart MultiProvider + navigation
```

The team's conventions live in [`docs/adr`](docs/adr). Review is configured in
[`.reviewgate/config.yml`](.reviewgate/config.yml). Money is whole int cents (ADR-003).
