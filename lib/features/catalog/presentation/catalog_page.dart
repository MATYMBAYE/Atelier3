import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/products_repository.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ProductsRepository.products;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Catalogue"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => context.go('/cart'),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return ListTile(
            title: Text(p['name']),
            subtitle: Text("${p['price']} FCFA"),
            onTap: () => context.go('/product/${p['id']}'),
          );
        },
      ),
    );
  }
}