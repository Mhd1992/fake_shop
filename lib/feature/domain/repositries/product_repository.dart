
abstract interface class ProductRepository {

  Future<void> deleteProducts(List<int> ids);
}