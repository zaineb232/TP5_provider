import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/products_provider.dart';
import '../../providers/stock_provider.dart';
import '../../providers/cart_provider.dart';

class DetailsPage extends StatelessWidget {
  final String productId;
  const DetailsPage({required this.productId, super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.read<ProductsProvider>().getById(productId);
    final stock = context.watch<StockProvider>().getStock(productId);
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(product.description),
            const SizedBox(height: 12),
            Text('Prix: ${product.price}€'),
            const SizedBox(height: 12),
            Text('Stock: $stock'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: () => context.read<StockProvider>().decrement(productId), icon: const Icon(Icons.remove)),
                IconButton(onPressed: () => context.read<StockProvider>().increment(productId), icon: const Icon(Icons.add)),
              ],
            ),
            ElevatedButton(
              onPressed: stock > 0 ? () {
                context.read<CartProvider>().add(productId);
                context.read<StockProvider>().decrement(productId);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ajouté au panier')));
              } : null,
              child: const Text('Ajouter au panier'),
            ),
          ],
        ),
      ),
    );
  }
}
