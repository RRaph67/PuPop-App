// CheckoutCartUseCase: serah terima keranjang menjadi pesanan (domain murni).
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/repositories/penukaran_repository.dart';

class CheckoutCartUseCase {
  const CheckoutCartUseCase({required this.repository});

  final PenukaranRepository repository;

  DomainResult<OrderRecord> execute() {
    return repository.checkoutCart();
  }
}
