import 'package:fake_shop/feature/data/repository_impl/product_repository.dart';
import 'package:fake_shop/feature/provider/inventory_store_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productRepositoryProvider = Provider(
  (ref) => ProductRepositoryImpl(ref.watch(inventoryStoreProvider)),
);
