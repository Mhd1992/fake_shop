


import '../../domain/repositries/cart_repository.dart';
import '../../domain/repositries/favorite_repository.dart';
import '../../domain/repositries/product_repository.dart';

class DeleteProductsCommand {
  final ProductRepository productRepository;
  final CartRepository cartRepository;
  final FavoriteRepository favoriteRepository;

  DeleteProductsCommand({
    required this.productRepository,
    required this.cartRepository,
    required this.favoriteRepository,
  });

  Future<void> execute(List<int> ids) async {
    if (ids.isEmpty) return;

    // 1. Delete products from the server.
    await productRepository.deleteProducts(ids);

    await Future.wait([
      // 2. Remove them from the cart.
     cartRepository.removeProducts(ids),
    // 3. Remove them from favorites.
     favoriteRepository.removeProducts(ids)
    ]);

  }
}