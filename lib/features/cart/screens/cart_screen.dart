import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common_widgets/app_button.dart';
import '../../../core/common_widgets/feedback_views.dart';
import '../controllers/cart_controller.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartItemsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: cartItems.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(message: 'Your cart is empty.');
          }
          final subtotal = items.fold<double>(
            0,
            (sum, item) => sum + item.priceAtAddTime * item.qty,
          );
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      child: ListTile(
                        title: Text('Product ${item.productId}'),
                        subtitle: Text('Qty: ${item.qty}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () {
                            ref
                                .read(cartControllerProvider.notifier)
                                .removeItem(item.productId);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Subtotal: \$${subtotal.toStringAsFixed(2)}'),
                    const SizedBox(height: 12),
                    AppButton(
                      label: 'Proceed to Checkout',
                      onPressed: () => context.push('/checkout'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const LoadingView(message: 'Loading cart...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
