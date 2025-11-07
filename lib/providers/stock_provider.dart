import 'package:flutter/foundation.dart';
import 'products_provider.dart';
import '../models/product.dart';

class StockProvider with ChangeNotifier {
  ProductsProvider? _productsProvider;

  // appelé via ChangeNotifierProxyProvider ou manuellement après création
  void setProductsProvider(ProductsProvider productsProvider) {
    _productsProvider = productsProvider;
  }

  void increment(String productId) {
    final p = _productsProvider!.getById(productId);
    p.stock++;
    notifyListeners();
  }

  void decrement(String productId) {
    final p = _productsProvider!.getById(productId);
    if (p.stock > 0) {
      p.stock--;
      notifyListeners();
    }
  }

  int getStock(String productId) {
    return _productsProvider!.getById(productId).stock;
  }
}
