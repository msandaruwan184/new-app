import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/utils/stripe_service.dart';
import '../../address/models/address_model.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../orders/controllers/orders_controller.dart';
import '../../orders/models/order_model.dart';

final stripeServiceProvider = Provider<StripeService>((ref) {
  return StripeService(backendUrl: 'https://your-backend-url.com');
});

class CheckoutController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> placeOrder({
    required AddressModel address,
    required String paymentMethod,
  }) async {
    final user = ref.read(userProfileProvider).value;
    final cartItems = ref.read(cartItemsProvider).value ?? [];
    if (user == null || cartItems.isEmpty) {
      return;
    }

    final subtotal = cartItems.fold<double>(
      0,
      (sum, item) => sum + item.priceAtAddTime * item.qty,
    );
    const deliveryFee = 5.0;
    final total = subtotal + deliveryFee;

    final order = OrderModel(
      id: const Uuid().v4(),
      userId: user.uid,
      items: cartItems
          .map(
            (item) => OrderItemModel(
              productId: item.productId,
              title: 'Product ${item.productId}',
              imageUrl: '',
              qty: item.qty,
              unitPrice: item.priceAtAddTime,
            ),
          )
          .toList(),
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      status: paymentMethod == 'cod' ? 'pending' : 'paid',
      paymentMethod: paymentMethod,
      paymentStatus: paymentMethod == 'cod' ? 'pending' : 'paid',
      addressSnapshot: address.toMap(),
      createdAt: DateTime.now(),
    );

    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      if (paymentMethod == 'stripe') {
        // Use backend to create PaymentIntent and show PaymentSheet.
        final stripeService = ref.read(stripeServiceProvider);
        await stripeService.init();
        final clientSecret = await stripeService.createPaymentIntent(
          amount: (total * 100).round(),
          currency: 'usd',
        );
        await stripeService.presentPaymentSheet(
          clientSecret: clientSecret,
          customerId: 'replace_with_customer_id',
          ephemeralKey: 'replace_with_ephemeral_key',
        );
      }
      await ref.read(ordersControllerProvider.notifier).createOrder(order);
      final userId = user.uid;
      await ref.read(cartRepositoryProvider).clearCart(userId);
    });
  }
}

final checkoutControllerProvider =
    AsyncNotifierProvider<CheckoutController, void>(CheckoutController.new);
