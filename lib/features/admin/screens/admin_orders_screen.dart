import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../../orders/controllers/orders_controller.dart';

class AdminOrdersScreen extends ConsumerWidget {
  const AdminOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(allOrdersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Orders')),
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
                  title: Text('Order ${order.id.substring(0, 6)}'),
                  subtitle: Text('Status: ${order.status}'),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      ref.read(ordersControllerProvider.notifier).updateStatus(
                            orderId: order.id,
                            status: value,
                            paymentStatus: value == 'paid' ? 'paid' : order.paymentStatus,
                          );
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'pending', child: Text('Pending')),
                      PopupMenuItem(value: 'paid', child: Text('Mark Paid')),
                      PopupMenuItem(value: 'shipped', child: Text('Shipped')),
                      PopupMenuItem(value: 'delivered', child: Text('Delivered')),
                      PopupMenuItem(value: 'cancelled', child: Text('Cancelled')),
                    ],
                  ),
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
