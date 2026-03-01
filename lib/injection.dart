import 'package:aplikasi_katalog/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aplikasi_katalog/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:aplikasi_katalog/features/cart/presentation/providers/cart_provider.dart';


Widget buildApp() {
  final cartRepository = CartRepositoryImpl();
  return ChangeNotifierProvider(
    create: (_) => CartProvider(repository: cartRepository),
    child: const MyApp(),
  );
}