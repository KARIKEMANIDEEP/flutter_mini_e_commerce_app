import 'package:e_commerce/features/cart/cart_provider.dart';
import 'package:e_commerce/features/products/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => ProductProvider()),
      ChangeNotifierProvider(create: (_) => CartProvider())
    ],
    child: const MyApp(),
  ));
}
