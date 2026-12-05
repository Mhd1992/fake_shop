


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

    // 1. Delete products.
    await productRepository.deleteProducts(ids);

    // 2. Remove products from cart.
    await cartRepository.removeProducts(ids);

    // 3. Remove products from favorites.
    await favoriteRepository.removeProducts(ids);
  }
}