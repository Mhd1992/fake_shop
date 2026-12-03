import 'package:fake_shop/feature/domain/models/product_model.dart';

abstract interface class ProductRepository {
  Future<List<Product>> getProducts();
  Future<void> deleteProducts(List<int> ids);
}