import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Panier")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (_, index) {
                final item = cart.items[index];
                return ListTile(
                  title: Text(item['name']),
                  subtitle: Text("${item['price']} FCFA"),
                );
              },
            ),
          ),
          Text("Total : ${cart.total} FCFA"),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const AlertDialog(
                  content: Text("Commande confirmée !"),
                ),
              );
              cart.clear();
            },
            child: const Text("Commander"),
          )
        ],
      ),
    );
  }
}