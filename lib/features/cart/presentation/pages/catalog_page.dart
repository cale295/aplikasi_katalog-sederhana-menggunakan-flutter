import 'package:flutter/material.dart';
import 'package:aplikasi_katalog/core/routes/app_router.dart';
import 'package:aplikasi_katalog/features/cart/domain/entities/product.dart';
import 'package:aplikasi_katalog/features/cart/presentation/wigeet/add_button_widget.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  static final List<Product> _products = [
    Product(id: '1', name: 'Nasi Goreng', price: 15000),
    Product(id: '2', name: 'Sate Ayam', price: 20000),
    Product(id: '3', name: 'Es Teh', price: 5000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Makanan'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () =>
                Navigator.pushNamed(context, AppRouter.cart),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _products.length,
        separatorBuilder: (_, __) =>
            const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final product = _products[index];

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 6),
            tileColor: Colors.grey.shade100,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            leading: const Icon(Icons.fastfood),
            title: Text(
              product.name,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text('Rp ${product.price.toStringAsFixed(0)}'),
            trailing: AddButtonWidget(product: product),
          );
        },
      ),
    );
  }
}