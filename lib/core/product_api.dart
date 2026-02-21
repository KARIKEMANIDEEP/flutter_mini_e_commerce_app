import 'dart:convert';

import 'package:e_commerce/features/products/product_model.dart';
import 'package:http/http.dart' as http;

class ProductApi {
  static Future<List<Product>> fetchProducts() async {
    final url = Uri.parse('https://dummyjson.com/products');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['products'];
      return list.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load the Products");
    }
  }
}
