import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/firebase_refs.dart';
import '../models/user_model.dart';

class AuthRepository {
  AuthRepository({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth _firebaseAuth;

  Stream<User?> authStateChanges() => _firebaseAuth.authStateChanges();

  Future<UserModel?> fetchUserProfile(String uid) async {
    final snapshot = await usersRef().doc(uid).get();
    if (!snapshot.exists) {
      return null;
    }
    return UserModel.fromMap(snapshot.data()!);
  }

  Stream<UserModel?> watchUserProfile(String uid) {
    return usersRef().doc(uid).snapshots().map((snapshot) {
      if (!snapshot.exists) {
        return null;
      }
      return UserModel.fromMap(snapshot.data()!);
    });
  }

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user!;
    final profile = UserModel(
      uid: user.uid,
      name: name,
      email: email,
      role: 'user',
      createdAt: DateTime.now(),
    );

    await usersRef().doc(user.uid).set(profile.toMap());
    return profile;
  }

  Future<UserModel?> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    if (user == null) {
      return null;
    }
    return fetchUserProfile(user.uid);
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
