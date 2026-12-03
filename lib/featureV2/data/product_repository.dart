
import '../domain/repositries/product_repository.dart';
import 'inventory_store.dart';

class ProductRepositoryImpl implements ProductRepository {
  final InventoryStore store;

  ProductRepositoryImpl(this.store);

  @override
  Future<void> deleteProducts(List<int> ids) {
    return store.deleteProductsFromServer(ids);
  }
}