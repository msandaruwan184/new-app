class CartItem {
  const CartItem({
    required this.productId,
    required this.qty,
    required this.priceAtAddTime,
    required this.addedAt,
  });

  final String productId;
  final int qty;
  final double priceAtAddTime;
  final DateTime addedAt;

  CartItem copyWith({
    String? productId,
    int? qty,
    double? priceAtAddTime,
    DateTime? addedAt,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      qty: qty ?? this.qty,
      priceAtAddTime: priceAtAddTime ?? this.priceAtAddTime,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      productId: map['productId'] as String,
      qty: map['qty'] as int,
      priceAtAddTime: (map['priceAtAddTime'] as num).toDouble(),
      addedAt: DateTime.parse(map['addedAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'qty': qty,
      'priceAtAddTime': priceAtAddTime,
      'addedAt': addedAt.toIso8601String(),
    };
  }
}
