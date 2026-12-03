import 'package:fake_shop/feature/data/repository_impl/favorite_repository_impl.dart';
import 'package:fake_shop/feature/provider/inventory_store_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favoriteRepositoryProvider = Provider(
  (ref) => FavoriteRepositoryImpl(ref.watch(inventoryStoreProvider)),
);
