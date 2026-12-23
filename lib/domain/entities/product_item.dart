// ProductItem: produk tukar poin (entitas domain, key JSON snake_case).
class ProductItem {
  ProductItem({
    required this.id,
    required this.name,
    required this.description,
    required this.pricePoints,
    required this.stock,
    required this.popular,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) {
    return ProductItem(
      id: json['id'] as String,
      name: json['name'] as String,
      description: (json['description'] as String?) ?? '',
      pricePoints: (json['price_points'] as num?)?.toInt() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      popular: json['popular'] as bool? ?? false,
    );
  }

  final String id;
  final String name;
  final String description;
  final int pricePoints;
  final int stock;
  final bool popular;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'price_points': pricePoints,
      'stock': stock,
      'popular': popular,
    };
  }
}
