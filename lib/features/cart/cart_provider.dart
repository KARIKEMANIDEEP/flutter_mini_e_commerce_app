import 'package:flutter/cupertino.dart';

import '../products/product_model.dart';

class CartProvider extends ChangeNotifier {
  List<Product> cartItems = [];

  void addToCart(Product product) {
    cartItems.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    cartItems.remove(product);
    notifyListeners();
  }

  double get totalPrice {
    return cartItems.fold(0, (sum, item) => sum + item.price);
  }
}
