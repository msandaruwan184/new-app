import '../../../core/utils/firebase_refs.dart';
import '../models/address_model.dart';

class AddressRepository {
  Stream<List<AddressModel>> watchAddresses(String uid) {
    return addressesRef()
        .doc(uid)
        .collection('items')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AddressModel.fromMap(doc.data()))
            .toList());
  }

  Future<void> saveAddress({
    required String uid,
    required AddressModel address,
  }) async {
    await addressesRef()
        .doc(uid)
        .collection('items')
        .doc(address.id)
        .set(address.toMap());
  }
}
