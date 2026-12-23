// CartItem: baris keranjang (produk + jumlah + total poin).
class CartItem {
  CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.quantity,
    required this.totalPoints,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      name: (json['name'] as String?) ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      totalPoints: (json['total_points'] as num?)?.toInt() ?? 0,
    );
  }

  final String id;
  final String productId;
  final String name;
  final int quantity;
  final int totalPoints;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'product_id': productId,
      'name': name,
      'quantity': quantity,
      'total_points': totalPoints,
    };
  }
}
