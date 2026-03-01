import 'package:flutter/material.dart';
import 'package:aplikasi_katalog/features/cart/presentation/pages/cart_page.dart';
import 'package:aplikasi_katalog/features/cart/presentation/pages/catalog_page.dart';

class AppRouter {
  static const String catalog = '/';
  static const String cart = '/cart';

  static Map<String, WidgetBuilder> get routes => {
    catalog: (context) => const CatalogPage(),
    cart: (context) => const CartPage(),
  };
}