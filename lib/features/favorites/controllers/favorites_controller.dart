import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/controllers/auth_controller.dart';
import '../models/favorite_item.dart';
import '../repositories/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepository();
});

final favoritesProvider = StreamProvider<List<FavoriteItem>>((ref) {
  final user = ref.watch(userProfileProvider).value;
  if (user == null) {
    return const Stream.empty();
  }
  return ref.watch(favoritesRepositoryProvider).watchFavorites(user.uid);
});

class FavoritesController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> addFavorite(String productId) async {
    final user = ref.read(userProfileProvider).value;
    if (user == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(favoritesRepositoryProvider).addFavorite(
            user: user,
            item: FavoriteItem(productId: productId, addedAt: DateTime.now()),
          );
    });
  }

  Future<void> removeFavorite(String productId) async {
    final user = ref.read(userProfileProvider).value;
    if (user == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(favoritesRepositoryProvider)
          .removeFavorite(uid: user.uid, productId: productId);
    });
  }
}

final favoritesControllerProvider =
    AsyncNotifierProvider<FavoritesController, void>(FavoritesController.new);
