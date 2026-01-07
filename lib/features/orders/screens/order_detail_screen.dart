import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../controllers/orders_controller.dart';

class OrderDetailScreen extends ConsumerWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: orders.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(message: 'Order not found.');
          }
          final order = items.firstWhere(
            (item) => item.id == orderId,
            orElse: () => items.first,
          );
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Order ID: ${order.id}'),
              const SizedBox(height: 8),
              Text('Status: ${order.status}'),
              const SizedBox(height: 8),
              Text('Payment: ${order.paymentMethod}'),
              const SizedBox(height: 16),
              Text(
                'Items',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...order.items.map(
                (item) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(item.title),
                  subtitle: Text('Qty: ${item.qty}'),
                  trailing: Text('\$${item.unitPrice.toStringAsFixed(2)}'),
                ),
              ),
              const SizedBox(height: 16),
              Text('Total: \$${order.total.toStringAsFixed(2)}'),
            ],
          );
        },
        loading: () => const LoadingView(message: 'Loading order...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
