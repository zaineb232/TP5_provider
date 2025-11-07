import 'package:flutter/foundation.dart';

class CartProvider with ChangeNotifier {
  final Map<String,int> _items = {}; // productId -> qty

  Map<String,int> get items => {..._items};

  int get itemCount => _items.values.fold(0, (a,b) => a + b);

  void add(String productId) {
    _items.update(productId, (q) => q+1, ifAbsent: () => 1);
    notifyListeners();
  }

  void removeSingle(String productId) {
    if (!_items.containsKey(productId)) return;
    final qty = _items[productId]!;
    if (qty > 1) _items[productId] = qty - 1;
    else _items.remove(productId);
    notifyListeners();
  }

  void removeAll(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
