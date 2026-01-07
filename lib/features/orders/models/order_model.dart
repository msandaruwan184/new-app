class OrderItemModel {
  const OrderItemModel({
    required this.productId,
    required this.title,
    required this.imageUrl,
    required this.qty,
    required this.unitPrice,
  });

  final String productId;
  final String title;
  final String imageUrl;
  final int qty;
  final double unitPrice;

  OrderItemModel copyWith({
    String? productId,
    String? title,
    String? imageUrl,
    int? qty,
    double? unitPrice,
  }) {
    return OrderItemModel(
      productId: productId ?? this.productId,
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      qty: qty ?? this.qty,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      productId: map['productId'] as String,
      title: map['title'] as String,
      imageUrl: map['imageUrl'] as String,
      qty: map['qty'] as int,
      unitPrice: (map['unitPrice'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'title': title,
      'imageUrl': imageUrl,
      'qty': qty,
      'unitPrice': unitPrice,
    };
  }
}

class OrderModel {
  const OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.addressSnapshot,
    required this.createdAt,
    this.stripePaymentIntentId,
    this.paidAt,
  });

  final String id;
  final String userId;
  final List<OrderItemModel> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final Map<String, dynamic> addressSnapshot;
  final DateTime createdAt;
  final String? stripePaymentIntentId;
  final DateTime? paidAt;

  OrderModel copyWith({
    String? id,
    String? userId,
    List<OrderItemModel>? items,
    double? subtotal,
    double? deliveryFee,
    double? total,
    String? status,
    String? paymentMethod,
    String? paymentStatus,
    Map<String, dynamic>? addressSnapshot,
    DateTime? createdAt,
    String? stripePaymentIntentId,
    DateTime? paidAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      total: total ?? this.total,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      addressSnapshot: addressSnapshot ?? this.addressSnapshot,
      createdAt: createdAt ?? this.createdAt,
      stripePaymentIntentId: stripePaymentIntentId ?? this.stripePaymentIntentId,
      paidAt: paidAt ?? this.paidAt,
    );
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] as String,
      userId: map['userId'] as String,
      items: (map['items'] as List<dynamic>)
          .map((item) => OrderItemModel.fromMap(item as Map<String, dynamic>))
          .toList(),
      subtotal: (map['subtotal'] as num).toDouble(),
      deliveryFee: (map['deliveryFee'] as num).toDouble(),
      total: (map['total'] as num).toDouble(),
      status: map['status'] as String,
      paymentMethod: map['paymentMethod'] as String,
      paymentStatus: map['paymentStatus'] as String,
      addressSnapshot: Map<String, dynamic>.from(
          map['addressSnapshot'] as Map<String, dynamic>),
      createdAt: DateTime.parse(map['createdAt'] as String),
      stripePaymentIntentId: map['stripePaymentIntentId'] as String?,
      paidAt: map['paidAt'] == null
          ? null
          : DateTime.parse(map['paidAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'total': total,
      'status': status,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'addressSnapshot': addressSnapshot,
      'createdAt': createdAt.toIso8601String(),
      'stripePaymentIntentId': stripePaymentIntentId,
      'paidAt': paidAt?.toIso8601String(),
    };
  }
}
