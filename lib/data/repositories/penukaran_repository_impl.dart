// PenukaranRepositoryImpl: implementasi kontrak PenukaranRepository
// dengan data produk/keranjang in-memory.
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/product_item.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/repositories/penukaran_repository.dart';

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

class PenukaranRepositoryImpl implements PenukaranRepository {
  final List<ProductItem> products = List<ProductItem>.from(defaultProductItems);
  final List<CartItem> cart = <CartItem>[];

  @override
  List<ProductItem> getProducts() => products;

  @override
  List<CartItem> getCart() => cart;

  @override
  void addToCart(ProductItem product) {
    for (int i = 0; i < cart.length; i++) {
      if (cart[i].productId == product.id) {
        final CartItem updated = CartItem(
          id: cart[i].id,
          productId: product.id,
          name: cart[i].name,
          quantity: cart[i].quantity + 1,
          totalPoints: cart[i].totalPoints + product.pricePoints,
        );
        cart[i] = updated;
        return;
      }
    }
    cart.add(
      CartItem(
        id: product.id,
        productId: product.id,
        name: product.name,
        quantity: 1,
        totalPoints: product.pricePoints,
      ),
    );
  }

  @override
  void updateQuantity(String productId, int quantity) {
    for (int i = 0; i < cart.length; i++) {
      if (cart[i].productId == productId) {
        if (quantity <= 0) {
          cart.removeAt(i);
          return;
        }
        ProductItem? product;
        for (final ProductItem candidate in products) {
          if (candidate.id == productId) {
            product = candidate;
            break;
          }
        }
        if (product == null) {
          return;
        }
        cart[i] = CartItem(
          id: cart[i].id,
          productId: productId,
          name: cart[i].name,
          quantity: quantity,
          totalPoints: product.pricePoints * quantity,
        );
        return;
      }
    }
  }

  @override
  void removeFromCart(String productId) {
    for (int i = 0; i < cart.length; i++) {
      if (cart[i].productId == productId) {
        cart.removeAt(i);
        return;
      }
    }
  }

  @override
  int getTotalPoints() {
    int total = 0;
    for (final CartItem item in cart) {
      total += item.totalPoints;
    }
    return total;
  }

  @override
  DomainResult<OrderRecord> checkoutCart() {
    if (cart.isEmpty) {
      return const DomainFailure(
        code: 'CART_EMPTY',
        message: 'Keranjang kosong',
      );
    }
    final OrderRecord order = OrderRecord(
      id: 'order-${products.length + cart.length + 1}',
      number: '#PKR-20261218-${cart.length + 1}',
      status: 'Sudah Diterima',
      items: List<CartItem>.from(cart),
      totalPoints: getTotalPoints(),
      address: 'Nadia Putri / 0812-3456-7890, Jl. Kemang Raya No. 24, Jakarta Selatan',
      createdAt: '18 Des 2026, 10:00 WIB',
    );
    cart.clear();
    return DomainSuccess(order);
  }
}
