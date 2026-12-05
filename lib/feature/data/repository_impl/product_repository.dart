

import '../../domain/repositries/product_repository.dart';
import '../data_source/inventory_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final InventoryDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<void> deleteProducts(List<int> ids) {
    return dataSource.deleteProducts(ids);
  }
}