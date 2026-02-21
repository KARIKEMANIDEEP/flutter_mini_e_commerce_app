import 'dart:convert';

class Product {
  final String title;
  final int id;
  final double price;
  final String thumbnail;
  Product(
      {required this.title,
      required this.id,
      required this.price,
      required this.thumbnail});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
        title: json['title'],
        id: json['id'],
        price: (json['price'] as num).toDouble(),
        thumbnail: json['thumbnail']);
  }
}
