
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'featureV2/providers/inventory_provider.dart';



void main() {
  runApp(
    const ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: InventoryScreen(),
      ),
    ),
  );
}

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key});

  @override
  ConsumerState<InventoryScreen> createState() =>
      _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen> {
  final Set<int> selectedIds = {};

  bool isDeleting = false;

  Future<void> deleteSelectedProducts() async {
    if (selectedIds.isEmpty || isDeleting) return;

    setState(() => isDeleting = true);

    try {
      final command = ref.read(deleteProductsCommandProvider);

      await command.execute(selectedIds.toList());

      if (!mounted) return;

      setState(() => selectedIds.clear());

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Products deleted successfully!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => isDeleting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = ref.watch(inventoryStoreProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory Manager'),
        actions: [
          IconButton(
            onPressed: isDeleting
                ? null
                : () {
              setState(() {
                selectedIds.clear();
              });
            },
            icon: const Icon(Icons.clear),
            tooltip: 'Clear selection',
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Selected: ${selectedIds.length}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: store.products.length,
                  itemBuilder: (context, index) {
                    final product = store.products[index];

                    return CheckboxListTile(
                      value: selectedIds.contains(product.id),
                      onChanged: isDeleting
                          ? null
                          : (value) {
                        setState(() {
                          if (value == true) {
                            selectedIds.add(product.id);
                          } else {
                            selectedIds.remove(product.id);
                          }
                        });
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
                    onPressed: selectedIds.isEmpty || isDeleting
                        ? null
                        : deleteSelectedProducts,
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
                          : 'Delete ${selectedIds.length} Products',
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
