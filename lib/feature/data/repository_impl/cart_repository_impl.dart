

import '../../domain/repositries/cart_repository.dart';
import '../inventory_store.dart';

class CartRepositoryImpl implements CartRepository {
  final InventoryStore store;

  CartRepositoryImpl(this.store);

  @override
  Future<void> removeProducts(List<int> ids) {
    return store.removeFromCart(ids);
  }
}