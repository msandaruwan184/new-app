import '../../../core/utils/firebase_refs.dart';
import '../../products/models/product_model.dart';

class AdminProductsRepository {
  Stream<List<ProductModel>> watchAllProducts() {
    return productsRef().snapshots().map((snapshot) => snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data()))
        .toList());
  }

  Future<void> saveProduct(ProductModel product) async {
    await productsRef().doc(product.id).set(product.toMap());
  }

  Future<void> deleteProduct(String id) async {
    await productsRef().doc(id).delete();
  }
}
