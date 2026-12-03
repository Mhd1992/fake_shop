
import '../domain/models/product_model.dart';
import 'package:flutter/material.dart';
class InventoryStore extends ChangeNotifier {
  final List<Product> products = [
    const Product(id: 1, title: 'MacBook Pro', price: 2000),
    const Product(id: 2, title: 'iPhone 17', price: 1200),
    const Product(id: 3, title: 'Samsung S26', price: 1000),
    const Product(id: 4, title: 'iPad Pro', price: 900),
    const Product(id: 5, title: 'AirPods Pro', price: 250),
  ];

  final List<int> cart = [1, 2, 3, 5];

  final List<int> favorites = [1, 3, 4];

  // Used to simulate an API failure.
  bool failNextDelete = false;

  Future<void> deleteProductsFromServer(List<int> ids) async {
    await Future.delayed(const Duration(seconds: 2));

    if (failNextDelete) {
      failNextDelete = false;
      throw Exception('Server deletion failed!');
    }

    products.removeWhere((p) => ids.contains(p.id));
    notifyListeners();
  }

  Future<void> removeFromCart(List<int> ids) async {
    cart.removeWhere(ids.contains);
    notifyListeners();
  }

  Future<void> removeFromFavorites(List<int> ids) async {
    favorites.removeWhere(ids.contains);
    notifyListeners();
  }
}

