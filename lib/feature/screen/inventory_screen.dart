import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../data/inventory_store.dart';
import '../provider/selection_provider.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Listen to inventory state.
    final inventory = ref.watch(inventoryProvider);

    // Listen to selected products.
    final selected = ref.watch(selectedIdsProvider);

    // Listen to deletion loading state.
    final isDeleting = ref.watch(isDeletingProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory Manager'),
        actions: [
          IconButton(
            onPressed: isDeleting
                ? null
                : () {
              ref.read(selectedIdsProvider.notifier).state = {};
            },
            icon: const Icon(Icons.clear),
            tooltip: 'Clear selection',
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Selected: ${selected.length}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: inventory.products.length,
              itemBuilder: (context, index) {
                final product = inventory.products[index];

                return CheckboxListTile(
                  value: selected.contains(product.id),

                  onChanged: isDeleting
                      ? null
                      : (value) {
                    final newSelection = {...selected};

                    if (value == true) {
                      newSelection.add(product.id);
                    } else {
                      newSelection.remove(product.id);
                    }

                    ref.read(selectedIdsProvider.notifier).state =
                        newSelection;
                  },

                  title: Text(product.title),

                  subtitle: Text('\$${product.price}'),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: selected.isEmpty || isDeleting
                    ? null
                    : ref
                    .read(inventoryProvider.notifier)
                    .deleteSelectedProducts,

                icon: isDeleting
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Icon(Icons.delete),

                label: Text(
                  isDeleting
                      ? 'Deleting...'
                      : 'Delete ${selected.length} Products',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}