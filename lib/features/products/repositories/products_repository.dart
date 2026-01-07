import '../../../core/utils/firebase_refs.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

class ProductsRepository {
  Stream<List<ProductModel>> watchFeaturedProducts() {
    return productsRef()
        .where('isActive', isEqualTo: true)
        .limit(12)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<ProductModel>> watchLatestProducts() {
    return productsRef()
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .limit(12)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<CategoryModel>> watchCategories() {
    return categoriesRef().snapshots().map((snapshot) => snapshot.docs
        .map((doc) => CategoryModel.fromMap(doc.data()))
        .toList());
  }

  Stream<List<ProductModel>> watchByCategory(String categoryId) {
    return productsRef()
        .where('categoryId', isEqualTo: categoryId)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<ProductModel>> searchProducts(String query) {
    return productsRef()
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      final items = snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data()))
          .toList();
      return items
          .where((product) =>
              product.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  Stream<ProductModel?> watchProduct(String id) {
    return productsRef().doc(id).snapshots().map((snapshot) {
      if (!snapshot.exists) {
        return null;
      }
      return ProductModel.fromMap(snapshot.data()!);
    });
  }
}
