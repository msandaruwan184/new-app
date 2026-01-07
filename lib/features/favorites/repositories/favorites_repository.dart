import '../../../core/utils/firebase_refs.dart';
import '../../auth/models/user_model.dart';
import '../models/favorite_item.dart';

class FavoritesRepository {
  Stream<List<FavoriteItem>> watchFavorites(String uid) {
    return favoritesRef()
        .doc(uid)
        .collection('items')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => FavoriteItem.fromMap(doc.data()))
            .toList());
  }

  Future<void> addFavorite({
    required UserModel user,
    required FavoriteItem item,
  }) async {
    await favoritesRef()
        .doc(user.uid)
        .collection('items')
        .doc(item.productId)
        .set(item.toMap());
  }

  Future<void> removeFavorite({
    required String uid,
    required String productId,
  }) async {
    await favoritesRef().doc(uid).collection('items').doc(productId).delete();
  }
}
