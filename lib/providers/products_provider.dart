import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductsProvider with ChangeNotifier {
  final List<Product> _items = [
    // exemples
    Product(id: 'p1', title: 'Chaise', description: 'Chaise en bois', price: 49.99, stock: 5, imageUrl: ''),
    Product(id: 'p2', title: 'Table', description: 'Table ronde', price: 129.99, stock: 2, imageUrl: ''),
  ];

  List<Product> get items => List.unmodifiable(_items);

  Product getById(String id) => _items.firstWhere((p) => p.id == id);

  // Persistance (optionnelle)
  Future<void> saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _items.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList('products', jsonList);
  }

  Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList('products');
    if (jsonList != null) {
      _items.clear();
      _items.addAll(jsonList.map((s) => Product.fromJson(jsonDecode(s))).toList());
      notifyListeners();
    }
  }
}
