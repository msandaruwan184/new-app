import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/controllers/auth_controller.dart';
import '../models/cart_item.dart';
import '../repositories/cart_repository.dart';

final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepository();
});

final cartItemsProvider = StreamProvider<List<CartItem>>((ref) {
  final user = ref.watch(userProfileProvider).value;
  if (user == null) {
    return const Stream.empty();
  }
  return ref.watch(cartRepositoryProvider).watchCartItems(user.uid);
});

class CartController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> addItem(CartItem item) async {
    final user = ref.read(userProfileProvider).value;
    if (user == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(cartRepositoryProvider).addToCart(user: user, item: item);
    });
  }

  Future<void> updateQuantity({
    required String productId,
    required int qty,
  }) async {
    final user = ref.read(userProfileProvider).value;
    if (user == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(cartRepositoryProvider)
          .updateQuantity(uid: user.uid, productId: productId, qty: qty);
    });
  }

  Future<void> removeItem(String productId) async {
    final user = ref.read(userProfileProvider).value;
    if (user == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(cartRepositoryProvider)
          .removeItem(uid: user.uid, productId: productId);
    });
  }
}

final cartControllerProvider = AsyncNotifierProvider<CartController, void>(
  CartController.new,
);
