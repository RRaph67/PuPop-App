// Uji alur penukaran (Batch 4B): kalkulasi keranjang, mutator keranjang,
// status pesanan, dan JSON key snake_case pada entity domain.
import 'package:flutter_test/flutter_test.dart';
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/product_item.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';

void main() {
  test('buildOrderLine menghitung total poin dari harga x qty', () {
    final CartItem line = buildOrderLine('prod-2', 2);
    expect(line.totalPoints, 1800);
    expect(line.quantity, 2);
    expect(buildOrderLine('prod-1', 3).totalPoints, 1500);
  });

  test('PenukaranState add/update/remove menghitung total', () {
    var state = PenukaranState();
    expect(state.totalPoints, 0);
    final ProductItem soap = findProduct('prod-1')!;
    state = state.addItem(soap);
    expect(state.totalPoints, 500);
    state = state.addItem(soap);
    expect(state.totalPoints, 1000);
    state = state.updateQuantity('prod-1', 4);
    expect(state.totalPoints, 2000);
    state = state.updateQuantity('prod-1', 0);
    expect(state.items, isEmpty);
    expect(state.totalPoints, 0);
  });

  test('defaultOrders memiliki status Bertahap', () {
    expect(
      defaultOrders.map((OrderRecord order) => order.status).toList(),
      <String>['Sedang Dikemas', 'Dalam Pengiriman', 'Sudah Diterima'],
    );
  });

  test('OrderRecord JSON round trip memakai key snake_case', () {
    final OrderRecord order = defaultOrders.first;
    final Map<String, dynamic> json = order.toJson();
    expect(json['total_points'], 1000);
    expect(json['items'].first['total_points'], 1000);
    final OrderRecord restored = OrderRecord.fromJson(json);
    expect(restored.id, order.id);
    expect(restored.items, hasLength(1));
    expect(restored.items.first.quantity, 2);
  });
}
