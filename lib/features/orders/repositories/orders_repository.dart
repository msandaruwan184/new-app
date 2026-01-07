import '../../../core/utils/firebase_refs.dart';
import '../models/order_model.dart';

class OrdersRepository {
  Stream<List<OrderModel>> watchOrders(String uid) {
    return ordersRef()
        .where('userId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromMap(doc.data()))
            .toList());
  }

  Future<void> createOrder(OrderModel order) async {
    await ordersRef().doc(order.id).set(order.toMap());
  }

  Stream<List<OrderModel>> watchAllOrders() {
    return ordersRef().orderBy('createdAt', descending: true).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => OrderModel.fromMap(doc.data()))
              .toList(),
        );
  }

  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
    required String paymentStatus,
  }) async {
    await ordersRef().doc(orderId).update({
      'status': status,
      'paymentStatus': paymentStatus,
    });
  }
}
