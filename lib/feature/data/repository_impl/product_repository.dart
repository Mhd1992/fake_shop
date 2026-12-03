
import 'package:fake_shop/feature/domain/models/product_model.dart';

import '../../domain/repositries/product_repository.dart';
import '../inventory_store.dart';

class ProductRepositoryImpl implements ProductRepository {
  final InventoryStore store;

  ProductRepositoryImpl(this.store);

  @override
  Future<List<Product>> getProducts() async{
    // TODO: implement getProducts
    return store.products;
  }
  @override
  Future<void> deleteProducts(List<int> ids) {
    return store.deleteProductsFromServer(ids);
  }


}