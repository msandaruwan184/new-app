import '../../../core/utils/firebase_refs.dart';
import '../../auth/models/user_model.dart';
import '../models/cart_item.dart';

class CartRepository {
  Stream<List<CartItem>> watchCartItems(String uid) {
    return cartsRef()
        .doc(uid)
        .collection('items')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CartItem.fromMap(doc.data()))
            .toList());
  }

  Future<void> addToCart({
    required UserModel user,
    required CartItem item,
  }) async {
    await cartsRef()
        .doc(user.uid)
        .collection('items')
        .doc(item.productId)
        .set(item.toMap());
  }

  Future<void> updateQuantity({
    required String uid,
    required String productId,
    required int qty,
  }) async {
    await cartsRef()
        .doc(uid)
        .collection('items')
        .doc(productId)
        .update({'qty': qty});
  }

  Future<void> removeItem({
    required String uid,
    required String productId,
  }) async {
    await cartsRef().doc(uid).collection('items').doc(productId).delete();
  }

  Future<void> clearCart(String uid) async {
    final items = await cartsRef().doc(uid).collection('items').get();
    for (final doc in items.docs) {
      await doc.reference.delete();
    }
  }
}
