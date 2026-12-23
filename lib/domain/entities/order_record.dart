// OrderRecord: pesanan pengguna (status: Sedang Dikemas | Dalam Pengiriman | Sudah Diterima).
import 'package:pupop/domain/entities/cart_item.dart';

class OrderRecord {
  OrderRecord({
    required this.id,
    required this.number,
    required this.status,
    required this.items,
    required this.totalPoints,
    required this.address,
    required this.createdAt,
  });

  factory OrderRecord.fromJson(Map<String, dynamic> json) {
    final List<dynamic> rawItems = (json['items'] as List?) ?? const <dynamic>[];
    final List<CartItem> parsedItems = <CartItem>[];
    for (final dynamic item in rawItems) {
      parsedItems.add(CartItem.fromJson(item as Map<String, dynamic>));
    }
    return OrderRecord(
      id: json['id'] as String,
      number: json['number'] as String,
      status: json['status'] as String? ?? 'Sedang Dikemas',
      items: parsedItems,
      totalPoints: (json['total_points'] as num?)?.toInt() ?? 0,
      address: json['address'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
    );
  }

  final String id;
  final String number;
  final String status;
  final List<CartItem> items;
  final int totalPoints;
  final String address;
  final String createdAt;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'number': number,
      'status': status,
      'items': items.map((CartItem item) => item.toJson()).toList(),
      'total_points': totalPoints,
      'address': address,
      'created_at': createdAt,
    };
  }
}
