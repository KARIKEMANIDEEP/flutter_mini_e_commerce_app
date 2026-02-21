import 'package:e_commerce/core/product_api.dart';
import 'package:e_commerce/features/products/product_model.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier{
  List<Product> products = [];
  bool isLoading = false;
  String error = "";

  Future<void> loadProducts() async{
    isLoading = true;
    notifyListeners();
    try{
      products = await ProductApi.fetchProducts();
    }catch (e){
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}