import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common_widgets/app_button.dart';
import '../../../core/common_widgets/feedback_views.dart';
import '../../address/controllers/address_controller.dart';
import '../controllers/checkout_controller.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  String _paymentMethod = 'stripe';
  String? _selectedAddressId;

  @override
  Widget build(BuildContext context) {
    final addresses = ref.watch(addressesProvider);
    final isLoading = ref.watch(checkoutControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: addresses.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyView(
              message: 'Add an address before checking out.',
            );
          }
          final selected = items.firstWhere(
            (address) => address.id == _selectedAddressId,
            orElse: () => items.first,
          );
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Shipping Address',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...items.map(
                (address) => RadioListTile<String>(
                  value: address.id,
                  groupValue: _selectedAddressId ?? items.first.id,
                  title: Text(address.fullName),
                  subtitle:
                      Text('${address.line1}, ${address.city} ${address.country}'),
                  onChanged: (value) {
                    setState(() {
                      _selectedAddressId = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Payment Method',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              RadioListTile<String>(
                value: 'stripe',
                groupValue: _paymentMethod,
                title: const Text('Card / Google Pay (Stripe)'),
                onChanged: (value) {
                  setState(() {
                    _paymentMethod = value ?? 'stripe';
                  });
                },
              ),
              RadioListTile<String>(
                value: 'cod',
                groupValue: _paymentMethod,
                title: const Text('Cash on Delivery'),
                onChanged: (value) {
                  setState(() {
                    _paymentMethod = value ?? 'cod';
                  });
                },
              ),
              const SizedBox(height: 16),
              AppButton(
                label: 'Place Order',
                isLoading: isLoading,
                onPressed: () async {
                  await ref.read(checkoutControllerProvider.notifier).placeOrder(
                        address: selected,
                        paymentMethod: _paymentMethod,
                      );
                  if (context.mounted) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Order placed.')),
                    );
                  }
                },
              ),
            ],
          );
        },
        loading: () => const LoadingView(message: 'Loading checkout...'),
        error: (error, _) => ErrorView(message: error.toString()),
      ),
    );
  }
}
