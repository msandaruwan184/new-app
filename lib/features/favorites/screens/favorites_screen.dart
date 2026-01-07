import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../controllers/favorites_controller.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(message: 'No favorites yet.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                child: ListTile(
                  title: Text('Product ${item.productId}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () {
                      ref
                          .read(favoritesControllerProvider.notifier)
                          .removeFavorite(item.productId);
                    },
                  ),
                ),
              );
            },
          );
        },
        loading: () => const LoadingView(message: 'Loading favorites...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
