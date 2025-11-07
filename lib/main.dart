import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/products_provider.dart';
import 'providers/stock_provider.dart';
import 'providers/cart_provider.dart';
import '../../screens/home_page.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final productsProvider = ProductsProvider();
  await productsProvider.loadFromPrefs(); // si tu veux charger la persistance au démarrage

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ProductsProvider>.value(value: productsProvider),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProxyProvider<ProductsProvider, StockProvider>(
          create: (_) => StockProvider(),
          update: (_, products, stock) {
            stock!..setProductsProvider(products);
            return stock;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TP Provider Stock',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}
