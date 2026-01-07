import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common_widgets/feedback_views.dart';
import '../controllers/address_controller.dart';

class AddressListScreen extends ConsumerWidget {
  const AddressListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addresses = ref.watch(addressesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Addresses'),
        actions: [
          IconButton(
            onPressed: () => context.push('/addresses/new'),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: addresses.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(message: 'No saved addresses yet.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final address = items[index];
              return Card(
                child: ListTile(
                  title: Text(address.fullName),
                  subtitle: Text(
                      '${address.line1}, ${address.city}, ${address.country}'),
                ),
              );
            },
          );
        },
        loading: () => const LoadingView(message: 'Loading addresses...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
