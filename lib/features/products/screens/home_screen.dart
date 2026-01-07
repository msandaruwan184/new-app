import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common_widgets/category_chip.dart';
import '../../../core/common_widgets/feedback_views.dart';
import '../../../core/common_widgets/product_card.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/products_controller.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final featured = ref.watch(featuredProductsProvider);
    final latest = ref.watch(latestProductsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('TechDash'),
        actions: [
          IconButton(
            onPressed: () => context.push('/search'),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () => context.push('/favorites'),
            icon: const Icon(Icons.favorite_border),
          ),
          IconButton(
            onPressed: () => context.push('/cart'),
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
          IconButton(
            onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(featuredProductsProvider);
          ref.invalidate(latestProductsProvider);
          ref.invalidate(categoriesProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Browse Categories',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            categories.when(
              data: (items) {
                if (items.isEmpty) {
                  return const EmptyView(message: 'No categories yet.');
                }
                return SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final category = items[index];
                      return CategoryChip(
                        label: category.name,
                        isSelected: _selectedCategoryId == category.id,
                        onTap: () {
                          setState(() {
                            _selectedCategoryId = category.id;
                          });
                          context.push('/category/${category.id}');
                        },
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemCount: items.length,
                  ),
                );
              },
              loading: () => const LoadingView(message: 'Loading categories...'),
              error: (error, _) => ErrorView(message: error.toString()),
            ),
            const SizedBox(height: 24),
            Text(
              'Featured Products',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            featured.when(
              data: (items) {
                if (items.isEmpty) {
                  return const EmptyView(message: 'No featured products yet.');
                }
                return SizedBox(
                  height: 280,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final product = items[index];
                      return SizedBox(
                        width: 180,
                        child: ProductCard(
                          product: product,
                          onTap: () => context.push('/product/${product.id}'),
                          onFavorite: () => context.push('/favorites'),
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemCount: items.length,
                  ),
                );
              },
              loading: () => const LoadingView(message: 'Loading featured...'),
              error: (error, _) => ErrorView(message: error.toString()),
            ),
            const SizedBox(height: 24),
            Text(
              'Latest Arrivals',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            latest.when(
              data: (items) {
                if (items.isEmpty) {
                  return const EmptyView(message: 'No new products yet.');
                }
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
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
                      onFavorite: () => context.push('/favorites'),
                    );
                  },
                );
              },
              loading: () => const LoadingView(message: 'Loading latest...'),
              error: (error, _) => ErrorView(message: error.toString()),
            ),
          ],
        ),
      ),
    );
  }
}
