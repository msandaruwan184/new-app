import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common_widgets/app_button.dart';
import '../../../core/common_widgets/feedback_views.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/models/cart_item.dart';
import '../../favorites/controllers/favorites_controller.dart';
import '../controllers/products_controller.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsync = ref.watch(productProvider(productId));

    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: productAsync.when(
        data: (product) {
          if (product == null) {
            return const EmptyView(message: 'Product not found.');
          }
          final price = product.discountPrice ?? product.price;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(
                height: 240,
                child: PageView(
                  children: product.images.isNotEmpty
                      ? product.images
                          .map((url) => ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.network(url, fit: BoxFit.cover),
                              ))
                          .toList()
                      : [
                          Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.image_not_supported),
                          ),
                        ],
                ),
              ),
              const SizedBox(height: 16),
              Text(product.title,
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(
                '\$${price.toStringAsFixed(2)}',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(color: const Color(0xFF1D4ED8)),
              ),
              const SizedBox(height: 12),
              Text(product.description),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Add to Cart',
                      onPressed: () {
                        ref.read(cartControllerProvider.notifier).addItem(
                              CartItem(
                                productId: product.id,
                                qty: 1,
                                priceAtAddTime: price,
                                addedAt: DateTime.now(),
                              ),
                            );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Added to cart.')),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    onPressed: () {
                      ref
                          .read(favoritesControllerProvider.notifier)
                          .addFavorite(product.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Added to favorites.')),
                      );
                    },
                  ),
                ],
              ),
            ],
          );
        },
        loading: () => const LoadingView(message: 'Loading product...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
