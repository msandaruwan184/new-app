class FavoriteItem {
  const FavoriteItem({
    required this.productId,
    required this.addedAt,
  });

  final String productId;
  final DateTime addedAt;

  FavoriteItem copyWith({
    String? productId,
    DateTime? addedAt,
  }) {
    return FavoriteItem(
      productId: productId ?? this.productId,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  factory FavoriteItem.fromMap(Map<String, dynamic> map) {
    return FavoriteItem(
      productId: map['productId'] as String,
      addedAt: DateTime.parse(map['addedAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'addedAt': addedAt.toIso8601String(),
    };
  }
}
