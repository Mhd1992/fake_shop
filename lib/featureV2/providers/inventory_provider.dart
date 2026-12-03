import 'package:fake_shop/featureV2/domain/repositries/favorite_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/src/framework.dart';
import '../applications/commands/delete_product_command.dart';
import '../data/cart_repository_impl.dart';
import '../data/favorite_repository_impl.dart';
import '../data/inventory_store.dart';
import '../data/product_repository.dart';



final inventoryStoreProvider = Provider<InventoryStore>((ref) {
  final store = InventoryStore();

  ref.onDispose(store.dispose);

  return store;
});

final productRepositoryProvider = Provider((ref) {
  return ProductRepositoryImpl(
    ref.watch(inventoryStoreProvider),
  );
});

final cartRepositoryProvider = Provider((ref) {
  return CartRepositoryImpl(
    ref.watch(inventoryStoreProvider),
  );
});

final favoriteRepositoryProvider = Provider((ref) {
  return FavoriteRepositoryImpl(
    ref.watch(inventoryStoreProvider),
  );
});

final deleteProductsCommandProvider = Provider((ref) {
  return DeleteProductsCommand(
    productRepository: ref.watch(productRepositoryProvider),
    cartRepository: ref.watch(cartRepositoryProvider),
    favoriteRepository: ref.watch(favoriteRepositoryProvider as ProviderListenable<FavoriteRepository>),
  );
});