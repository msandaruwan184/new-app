import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../../../core/common_widgets/product_card.dart';
import '../controllers/products_controller.dart';

class ProductListScreen extends ConsumerWidget {
  const ProductListScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(categoryProductsProvider(categoryId));

    return Scaffold(
      appBar: AppBar(title: const Text('Category Products')),
      body: products.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(message: 'No products in this category.');
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];
              return ProductCard(
                product: product,
                onTap: () => context.push('/product/${product.id}'),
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
