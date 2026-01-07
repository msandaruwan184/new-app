import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../controllers/orders_controller.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Your Orders')),
      body: orders.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(message: 'No orders yet.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final order = items[index];
              return Card(
                child: ListTile(
                  title: Text('Order #${order.id.substring(0, 6)}'),
                  subtitle: Text(
                    'Status: ${order.status} • Total: \$${order.total.toStringAsFixed(2)}',
                  ),
                  onTap: () => context.push('/orders/${order.id}'),
                ),
              );
            },
          );
        },
        loading: () => const LoadingView(message: 'Loading orders...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
