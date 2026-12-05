abstract interface class InventoryRepository {
  Future<void> removeProducts(List<int> ids);
}