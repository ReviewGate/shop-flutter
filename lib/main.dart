import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'common/strings.dart';
import 'data/api_client.dart';
import 'data/cart_repository.dart';
import 'data/catalog_repository.dart';
import 'state/cart_notifier.dart';
import 'state/catalog_notifier.dart';
import 'ui/cart_badge.dart';
import 'ui/cart_screen.dart';
import 'ui/catalog_screen.dart';

void main() {
  final ApiClient api = ApiClient();

  runApp(ShopApp(api: api));
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key, required this.api});

  final ApiClient api;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CatalogNotifier(CatalogRepository(api))),
        ChangeNotifierProvider(create: (_) => CartNotifier(CartRepository(api))),
      ],
      child: MaterialApp(
        title: AppStrings.appTitle,
        home: const _HomePage(),
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appTitle),
        actions: [
          CartBadge(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const CartScreen()),
            ),
          ),
        ],
      ),
      body: const CatalogScreen(),
    );
  }
}
