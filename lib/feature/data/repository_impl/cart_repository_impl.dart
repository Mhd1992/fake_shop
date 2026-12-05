

import '../../domain/repositries/cart_repository.dart';
import '../data_source/inventory_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  final InventoryDataSource dataSource;

  CartRepositoryImpl(this.dataSource);

  @override
  Future<void> removeProducts(List<int> ids) {
    return dataSource.removeFromCart(ids);
  }
}