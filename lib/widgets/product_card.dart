import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/stock_provider.dart';
import '../providers/cart_provider.dart';
import '../screens/DetailsPage.dart';


class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final stock = context.watch<StockProvider>().getStock(product.id);
    return Card(
      child: ListTile(
        leading: const Icon(Icons.shopping_bag),
        title: Text(product.title),
        subtitle: Text('Prix: ${product.price}€ • Stock: $stock'),
        trailing: ElevatedButton(
          child: const Text('Ajouter'),
          onPressed: stock > 0 ? () {
            // ajouter au panier puis décrémenter le stock
            context.read<CartProvider>().add(product.id);
            context.read<StockProvider>().decrement(product.id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${product.title} ajouté au panier')),
            );
          } : null,
        ),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => DetailsPage(productId: product.id)),
          );
        },
      ),
    );
  }
}
