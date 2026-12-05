import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../applications/commands/delete_product_command.dart';
import '../data/data_source/inventory_data_source.dart';
import '../data/repository_impl/cart_repository_impl.dart';
import '../data/repository_impl/favorite_repository_impl.dart';
import '../data/repository_impl/product_repository.dart';

final inventoryDataSourceProvider = Provider(
      (ref) => InventoryDataSource(),
);

final productRepositoryProvider = Provider(
      (ref) => ProductRepositoryImpl(
    ref.watch(inventoryDataSourceProvider),
  ),
);

final cartRepositoryProvider = Provider(
      (ref) => CartRepositoryImpl(
    ref.watch(inventoryDataSourceProvider),
  ),
);

final favoriteRepositoryProvider = Provider(
      (ref) => FavoriteRepositoryImpl(
    ref.watch(inventoryDataSourceProvider),
  ),
);

final deleteCommandProvider = Provider(
      (ref) => DeleteProductsCommand(
    productRepository: ref.watch(productRepositoryProvider),
    cartRepository: ref.watch(cartRepositoryProvider),
    favoriteRepository: ref.watch(favoriteRepositoryProvider),
  ),
);