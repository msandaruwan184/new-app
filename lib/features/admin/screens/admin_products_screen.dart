import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../controllers/admin_products_controller.dart';

class AdminProductsScreen extends ConsumerWidget {
  const AdminProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(adminProductsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Products'),
        actions: [
          IconButton(
            onPressed: () => context.push('/admin/products/new'),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: products.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(message: 'No products yet.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final product = items[index];
              return Card(
                child: ListTile(
                  title: Text(product.title),
                  subtitle: Text('Stock: ${product.stock}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () {
                      ref
                          .read(adminProductsControllerProvider.notifier)
                          .deleteProduct(product.id);
                    },
                  ),
                  onTap: () => context.push('/admin/products/${product.id}'),
                ),
              );
            },
          );
        },
        loading: () => const LoadingView(message: 'Loading products...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
