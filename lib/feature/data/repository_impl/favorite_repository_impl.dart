import 'package:fake_shop/feature/domain/repositries/favorite_repository.dart';
import '../data_source/inventory_data_source.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final InventoryDataSource dataSource;

  FavoriteRepositoryImpl(this.dataSource);

  @override
  Future<void> removeProducts(List<int> ids) {
    return dataSource.removeFromFavorites(ids);
  }
}