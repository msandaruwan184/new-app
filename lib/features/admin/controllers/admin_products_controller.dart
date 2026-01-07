import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../products/models/product_model.dart';
import '../repositories/admin_products_repository.dart';

final adminProductsRepositoryProvider = Provider<AdminProductsRepository>((ref) {
  return AdminProductsRepository();
});

final adminProductsProvider = StreamProvider<List<ProductModel>>((ref) {
  return ref.watch(adminProductsRepositoryProvider).watchAllProducts();
});

class AdminProductsController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> saveProduct(ProductModel product) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(adminProductsRepositoryProvider).saveProduct(product);
    });
  }

  Future<void> deleteProduct(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(adminProductsRepositoryProvider).deleteProduct(id);
    });
  }

  ProductModel createDraft() {
    return ProductModel(
      id: const Uuid().v4(),
      title: '',
      description: '',
      price: 0,
      discountPrice: null,
      images: const [],
      categoryId: 'default',
      stock: 0,
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

final adminProductsControllerProvider =
    AsyncNotifierProvider<AdminProductsController, void>(
  AdminProductsController.new,
);
