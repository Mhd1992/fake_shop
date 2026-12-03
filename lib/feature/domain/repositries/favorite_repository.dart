abstract interface class FavoriteRepository {
  Future<void> removeProducts(List<int> ids);
}