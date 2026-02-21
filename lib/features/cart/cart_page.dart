import 'package:e_commerce/features/cart/cart_provider.dart';
import 'package:e_commerce/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text("Cart Page"), centerTitle: true),
      body: cart.cartItems.isEmpty
          ? const Center(
              child: Text("No Cart Items!!"),
            )
          : Column(
              children: [
                Expanded(
                    child: ListView.builder(
                        itemCount: cart.cartItems.length,
                        itemBuilder: (_, index) {
                          final item = cart.cartItems[index];
                          return ListTile(
                            title: Text(item.title),
                            subtitle: Text("₹ ${item.price}"),
                            trailing: IconButton(
                                onPressed: () {
                                  cart.removeFromCart(item);
                                },
                                icon: const Icon(Icons.delete)),
                          );
                        })),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "Total : ${cart.totalPrice}",
                    style: const TextStyle(fontSize: 24),
                  ),
                )
              ],
            ),
    );
  }
}
