// PenukaranRepository: antarmuka keranjang & produk (domain murni).
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/product_item.dart';
import 'package:pupop/domain/failures/domain_result.dart';

abstract class PenukaranRepository {
  List<ProductItem> getProducts();
  List<CartItem> getCart();
  void addToCart(ProductItem product);
  void updateQuantity(String productId, int quantity);
  void removeFromCart(String productId);
  int getTotalPoints();
  DomainResult<OrderRecord> checkoutCart();
}
