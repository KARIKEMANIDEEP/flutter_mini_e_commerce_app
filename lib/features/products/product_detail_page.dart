import 'package:e_commerce/features/cart/cart_provider.dart';
import 'package:e_commerce/features/products/product_model.dart';
import 'package:e_commerce/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Column(
        children: [
          Image.network(product.thumbnail),
          Text("₹ ${product.price}"),
          ElevatedButton(
              onPressed: () {
                context.read<CartProvider>().addToCart(product);
              },
              child: const Text("Add to Cart!"))
        ],
      ),
    );
  }
}
