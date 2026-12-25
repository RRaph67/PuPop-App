// Dummy data & provider untuk alur penukaran (Batch 4B).
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/product_item.dart';

// Produk default (grid 2 kolom, badge Populer/Baru).
List<ProductItem> defaultProductItems = <ProductItem>[
  ProductItem(
    id: 'prod-1',
    name: 'Sabun Bayi Lembut',
    description: 'Lembut untuk kulit sensitif bayi, kemasan 250 ml.',
    pricePoints: 500,
    stock: 42,
    popular: true,
  ),
  ProductItem(
    id: 'prod-2',
    name: 'Detergen Wangi',
    description: 'Detergen ringan untuk cuci pakaian.',
    pricePoints: 900,
    stock: 8,
    popular: false,
  ),
  ProductItem(
    id: 'prod-3',
    name: 'Fillet Ikan Kakap',
    description: 'Ikan kering fillet, kemasan 500 g.',
    pricePoints: 450,
    stock: 15,
    popular: false,
  ),
  ProductItem(
    id: 'prod-4',
    name: 'Cheesecake Karamel',
    description: 'Milky cake coklat karamel.',
    pricePoints: 9999,
    stock: 5,
    popular: false,
  ),
];

// Membuat baris keranjang dari produk & jumlah.
CartItem buildOrderLine(String productId, int quantity) {
  for (final ProductItem product in defaultProductItems) {
    if (product.id == productId) {
      return CartItem(
        id: productId,
        productId: productId,
        name: product.name,
        quantity: quantity,
        totalPoints: product.pricePoints * quantity,
      );
    }
  }
  throw ArgumentError('Produk tidak ditemukan: $productId');
}

// Mencari produk by id.
ProductItem? findProduct(String productId) {
  for (final ProductItem product in defaultProductItems) {
    if (product.id == productId) {
      return product;
    }
  }
  return null;
}

// Pesanan default.
List<OrderRecord> defaultOrders = <OrderRecord>[
  OrderRecord(
    id: 'order-1',
    number: '#PKR-20261217-01',
    status: 'Sedang Dikemas',
    items: <CartItem>[buildOrderLine('prod-1', 2)],
    totalPoints: 1000,
    address:
        'Nadia Putri / 0812-3456-7890, Jl. Kemang Raya No. 24, Jakarta Selatan',
    createdAt: '17 Des 2026, 14:05 WIB',
  ),
  OrderRecord(
    id: 'order-2',
    number: '#PKR-20261218-05',
    status: 'Dalam Pengiriman',
    items: <CartItem>[buildOrderLine('prod-1', 2)],
    totalPoints: 1000,
    address:
        'Nadia Putri / 0812-3456-7890, Jl. Kemang Raya No. 24, Jakarta Selatan',
    createdAt: '18 Des 2026, 09:42 WIB',
  ),
  OrderRecord(
    id: 'order-3',
    number: '#PKR-20261216-02',
    status: 'Sudah Diterima',
    items: <CartItem>[buildOrderLine('prod-1', 1)],
    totalPoints: 500,
    address:
        'Nadia Putri / 0812-3456-7890, Jl. Kemang Raya No. 24, Jakarta Selatan',
    createdAt: '16 Des 2026, 10:20 WIB',
  ),
];

// State keranjang: daftar CartItem + total poin.
class PenukaranState {
  PenukaranState({List<CartItem>? items}) : items = items ?? const <CartItem>[];

  final List<CartItem> items;

  int get totalPoints =>
      items.fold<int>(0, (int sum, CartItem item) => sum + item.totalPoints);

  PenukaranState copyWith({List<CartItem>? items}) {
    return PenukaranState(items: items ?? this.items);
  }

  // Menambah produk (jika sudah ada, jumlah +1).
  PenukaranState addItem(ProductItem product) {
    for (int i = 0; i < items.length; i++) {
      if (items[i].productId == product.id) {
        return copyWith(
          items: <CartItem>[...items]
            ..[i] = _cartItemWithQuantity(items[i], items[i].quantity + 1),
        );
      }
    }
    return copyWith(
      items: <CartItem>[
        ...items,
        CartItem(
          id: product.id,
          productId: product.id,
          name: product.name,
          quantity: 1,
          totalPoints: product.pricePoints,
        ),
      ],
    );
  }

  // Mengatur jumlah; quantity <= 0 menghapus item.
  PenukaranState updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      return copyWith(
        items: items
            .where((CartItem item) => item.productId != productId)
            .toList(),
      );
    }
    return copyWith(
      items: items.map<CartItem>((CartItem item) {
        if (item.productId == productId) {
          return _cartItemWithQuantity(item, quantity);
        }
        return item;
      }).toList(),
    );
  }

  PenukaranState removeItem(String productId) {
    return copyWith(
      items: items
          .where((CartItem item) => item.productId != productId)
          .toList(),
    );
  }

  static CartItem _cartItemWithQuantity(CartItem item, int quantity) {
    final ProductItem product = defaultProductItems.firstWhere(
      (ProductItem candidate) => candidate.id == item.productId,
    );
    return CartItem(
      id: item.id,
      productId: item.productId,
      name: item.name,
      quantity: quantity,
      totalPoints: product.pricePoints * quantity,
    );
  }
}

class PenukaranNotifier extends Notifier<PenukaranState> {
  @override
  PenukaranState build() => PenukaranState();

  void addItem(ProductItem product) => state = state.addItem(product);

  void updateQuantity(String productId, int quantity) =>
      state = state.updateQuantity(productId, quantity);

  void removeItem(String productId) => state = state.removeItem(productId);
}

final penukaranCartProvider =
    NotifierProvider<PenukaranNotifier, PenukaranState>(PenukaranNotifier.new);

// Provider pesanan (dummy, dari defaultOrders).
class PenukaranOrdersNotifier extends Notifier<List<OrderRecord>> {
  @override
  List<OrderRecord> build() => defaultOrders;
}

final penukaranOrdersProvider =
    NotifierProvider<PenukaranOrdersNotifier, List<OrderRecord>>(
      PenukaranOrdersNotifier.new,
    );
