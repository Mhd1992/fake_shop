import 'package:fake_shop/feature/domain/repositries/favorite_repository.dart';
import '../inventory_store.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final InventoryStore store;

  FavoriteRepositoryImpl(this.store);

  @override
  Future<void> removeProducts(List<int> ids) {
    return store.removeFromCart(ids);
  }
}