import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../auth/controllers/auth_controller.dart';
import '../models/address_model.dart';
import '../repositories/address_repository.dart';

final addressRepositoryProvider = Provider<AddressRepository>((ref) {
  return AddressRepository();
});

final addressesProvider = StreamProvider<List<AddressModel>>((ref) {
  final user = ref.watch(userProfileProvider).value;
  if (user == null) {
    return const Stream.empty();
  }
  return ref.watch(addressRepositoryProvider).watchAddresses(user.uid);
});

class AddressController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> saveAddress({
    required AddressModel address,
  }) async {
    final user = ref.read(userProfileProvider).value;
    if (user == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(addressRepositoryProvider)
          .saveAddress(uid: user.uid, address: address);
    });
  }

  AddressModel createDraft() {
    return AddressModel(
      id: const Uuid().v4(),
      fullName: '',
      phone: '',
      line1: '',
      line2: '',
      city: '',
      state: '',
      postalCode: '',
      country: '',
      isDefault: false,
      createdAt: DateTime.now(),
    );
  }
}

final addressControllerProvider =
    AsyncNotifierProvider<AddressController, void>(AddressController.new);
