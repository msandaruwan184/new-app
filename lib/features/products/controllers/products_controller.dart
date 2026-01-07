import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/category_model.dart';
import '../models/product_model.dart';
import '../repositories/products_repository.dart';

final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  return ProductsRepository();
});

final featuredProductsProvider = StreamProvider<List<ProductModel>>((ref) {
  return ref.watch(productsRepositoryProvider).watchFeaturedProducts();
});

final latestProductsProvider = StreamProvider<List<ProductModel>>((ref) {
  return ref.watch(productsRepositoryProvider).watchLatestProducts();
});

final categoriesProvider = StreamProvider<List<CategoryModel>>((ref) {
  return ref.watch(productsRepositoryProvider).watchCategories();
});

final categoryProductsProvider =
    StreamProvider.family<List<ProductModel>, String>((ref, categoryId) {
  return ref.watch(productsRepositoryProvider).watchByCategory(categoryId);
});

final productSearchProvider =
    StreamProvider.family<List<ProductModel>, String>((ref, query) {
  if (query.isEmpty) {
    return const Stream.empty();
  }
  return ref.watch(productsRepositoryProvider).searchProducts(query);
});

final productProvider =
    StreamProvider.family<ProductModel?, String>((ref, productId) {
  return ref.watch(productsRepositoryProvider).watchProduct(productId);
});
