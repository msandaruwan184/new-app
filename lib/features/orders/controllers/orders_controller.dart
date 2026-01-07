import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/controllers/auth_controller.dart';
import '../models/order_model.dart';
import '../repositories/orders_repository.dart';

final ordersRepositoryProvider = Provider<OrdersRepository>((ref) {
  return OrdersRepository();
});

final ordersProvider = StreamProvider<List<OrderModel>>((ref) {
  final user = ref.watch(userProfileProvider).value;
  if (user == null) {
    return const Stream.empty();
  }
  return ref.watch(ordersRepositoryProvider).watchOrders(user.uid);
});

final allOrdersProvider = StreamProvider<List<OrderModel>>((ref) {
  return ref.watch(ordersRepositoryProvider).watchAllOrders();
});

class OrdersController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> createOrder(OrderModel order) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(ordersRepositoryProvider).createOrder(order);
    });
  }

  Future<void> updateStatus({
    required String orderId,
    required String status,
    required String paymentStatus,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(ordersRepositoryProvider).updateOrderStatus(
            orderId: orderId,
            status: status,
            paymentStatus: paymentStatus,
          );
    });
  }
}

final ordersControllerProvider =
    AsyncNotifierProvider<OrdersController, void>(OrdersController.new);
