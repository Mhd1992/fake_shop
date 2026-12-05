import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/product_model.dart';
import '../provider/providers.dart';
import '../provider/selection_provider.dart';


final inventoryProvider =
NotifierProvider<InventoryNotifier, InventoryState>(
  InventoryNotifier.new,
);

class InventoryState {
  final List<Product> products;
  final List<int> cart;
  final List<int> favorites;

  const InventoryState({
    required this.products,
    required this.cart,
    required this.favorites,
  });

  InventoryState copyWith({
    List<Product>? products,
    List<int>? cart,
    List<int>? favorites,
  }) {
    return InventoryState(
      products: products ?? this.products,
      cart: cart ?? this.cart,
      favorites: favorites ?? this.favorites,
    );
  }
}

class InventoryNotifier extends Notifier<InventoryState> {
  @override
  InventoryState build() {
    final dataSource = ref.watch(inventoryDataSourceProvider);

    return InventoryState(
      products: dataSource.products,
      cart: dataSource.cart,
      favorites: dataSource.favorites,
    );
  }

  Future<void> deleteSelectedProducts() async {
    final ids = ref.read(selectedIdsProvider).toList();

    if (ids.isEmpty || ref.read(isDeletingProvider)) {
      return;
    }

    ref.read(isDeletingProvider.notifier).state = true;

    try {
      // Execute the command.
      final command = ref.read(deleteCommandProvider);

      await command.execute(ids);

      // Get the updated data from the data source.
      final dataSource = ref.read(inventoryDataSourceProvider);

      // Update the state watched by the UI.
      state = state.copyWith(
        products: dataSource.products,
        cart: dataSource.cart,
        favorites: dataSource.favorites,
      );

      // Clear selected products.
      ref.read(selectedIdsProvider.notifier).state = {};
    } catch (e, stackTrace) {
      print('Delete error: $e');
      print(stackTrace);
    } finally {
      ref.read(isDeletingProvider.notifier).state = false;
    }
  }
}