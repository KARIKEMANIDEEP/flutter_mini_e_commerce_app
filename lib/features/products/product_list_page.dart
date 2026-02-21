import 'package:e_commerce/features/products/product_detail_page.dart';
import 'package:e_commerce/features/products/product_provider.dart';
import 'package:e_commerce/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../cart/cart_page.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const CartPage()));
              },
              icon: const Icon(Icons.shopping_bag_outlined))
        ],
      ),
      body: provider.isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : provider.products.isEmpty
              ? Center(
                  child: ElevatedButton(
                      onPressed: () {
                        context.read<ProductProvider>().loadProducts();
                      },
                      child: const Text("Load Products")),
                )
              : ListView.builder(
                  itemCount: provider.products.length,
                  itemBuilder: (_, index) {
                    final product = provider.products[index];
                    return ListTile(
                      leading: Image.network(product.thumbnail, width: 50),
                      title: Text(product.title),
                      subtitle: Text("₹ ${product.price}"),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                     ProductDetailPage(product: product)));
                      },
                    );
                  }),
    );
  }
}
