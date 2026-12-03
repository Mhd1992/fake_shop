import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/inventory_store.dart';

final inventoryStoreProvider = Provider<InventoryStore>((ref){
  final store = InventoryStore();

  ref.onDispose(store.dispose);

  return store;
});