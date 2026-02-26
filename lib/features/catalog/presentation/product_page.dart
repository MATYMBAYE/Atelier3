import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../cart/state/cart_provider.dart';
import '../data/products_repository.dart';

class ProductPage extends StatelessWidget {
  final String productId;

  const ProductPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final product = ProductsRepository.getById(productId);

    return Scaffold(
      appBar: AppBar(title: Text(product!['name'])),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Prix : ${product['price']} FCFA"),
          ElevatedButton(
            onPressed: () {
              context.read<CartProvider>().addItem(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Ajouté au panier")),
              );
            },
            child: const Text("Ajouter au panier"),
          )
        ],
      ),
    );
  }
}