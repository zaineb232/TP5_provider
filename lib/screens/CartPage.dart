import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/products_provider.dart';
import '../../providers/stock_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final productsProvider = context.read<ProductsProvider>();
    final stockProvider = context.read<StockProvider>();

    final cartItems = cartProvider.items;

    double total = 0;
    cartItems.forEach((productId, qty) {
      final product = productsProvider.getById(productId);
      total += product.price * qty;
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        backgroundColor: Colors.blue,
      ),
      body: cartItems.isEmpty
          ? const Center(
        child: Text('Votre panier est vide 🛒'),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final productId = cartItems.keys.elementAt(index);
                final qty = cartItems.values.elementAt(index);
                final product = productsProvider.getById(productId);

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.shopping_bag),
                    title: Text(product.title),
                    subtitle: Text(
                        'Prix: ${product.price} DH x $qty = ${(product.price * qty).toStringAsFixed(2)} DH'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            cartProvider.removeSingle(productId);
                            stockProvider.increment(productId);
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('$qty'),
                        IconButton(
                          onPressed: stockProvider.getStock(productId) > 0
                              ? () {
                            cartProvider.add(productId);
                            stockProvider.decrement(productId);
                          }
                              : null,
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  'Total : ${total.toStringAsFixed(2)} DH',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    cartProvider.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Panier vidé avec succès ✅'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.delete),
                  label: const Text('Vider le panier'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
