import 'package:fake_shop/feature/data/repository_impl/cart_repository_impl.dart';
import 'package:fake_shop/feature/provider/inventory_store_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cartRepositoryProvider = Provider(
  (ref) => CartRepositoryImpl(ref.watch(inventoryStoreProvider)),
);
