abstract interface class CartRepository {
  Future<void> removeProducts(List<int> ids);
}