import 'package:cloud_firestore/cloud_firestore.dart';

import '../constants/app_constants.dart';

final FirebaseFirestore firestore = FirebaseFirestore.instance;

CollectionReference<Map<String, dynamic>> usersRef() =>
    firestore.collection(AppConstants.usersCollection);

CollectionReference<Map<String, dynamic>> productsRef() =>
    firestore.collection(AppConstants.productsCollection);

CollectionReference<Map<String, dynamic>> categoriesRef() =>
    firestore.collection(AppConstants.categoriesCollection);

CollectionReference<Map<String, dynamic>> cartsRef() =>
    firestore.collection(AppConstants.cartsCollection);

CollectionReference<Map<String, dynamic>> favoritesRef() =>
    firestore.collection(AppConstants.favoritesCollection);

CollectionReference<Map<String, dynamic>> addressesRef() =>
    firestore.collection(AppConstants.addressesCollection);

CollectionReference<Map<String, dynamic>> ordersRef() =>
    firestore.collection(AppConstants.ordersCollection);
