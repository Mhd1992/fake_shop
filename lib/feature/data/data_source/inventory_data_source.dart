import '../../domain/models/product_model.dart';

class InventoryDataSource {
  final List<Product> _products = [
    const Product(id: 1, title: 'MacBook Pro', price: 2000),
    const Product(id: 2, title: 'iPhone 17', price: 1200),
    const Product(id: 3, title: 'Samsung S26', price: 1000),
    const Product(id: 4, title: 'iPad Pro', price: 900),
    const Product(id: 5, title: 'AirPods Pro', price: 250),
  ];

  final List<int> _cart = [1, 2, 3, 5];
  final List<int> _favorites = [1, 3, 4];

  List<Product> get products => List.unmodifiable(_products);

  List<int> get cart => List.unmodifiable(_cart);

  List<int> get favorites => List.unmodifiable(_favorites);

  Future<void> deleteProducts(List<int> ids) async {
    await Future.delayed(const Duration(seconds: 2));

    _products.removeWhere((product) => ids.contains(product.id));
  }

  Future<void> removeFromCart(List<int> ids) async {
    _cart.removeWhere((id) => ids.contains(id));
  }

  Future<void> removeFromFavorites(List<int> ids) async {
    _favorites.removeWhere((id) => ids.contains(id));
  }
}