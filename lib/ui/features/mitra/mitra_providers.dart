// Mitra: wiring data layer SetorRepository (Batch 6).
export 'package:pupop/data/repositories/setor_repository_impl.dart';
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/order_record.dart';

// Pesanan untuk detail transaksi Mitra.
List<OrderRecord> defaultMitraOrders = <OrderRecord>[
  OrderRecord(
    id: 'order-9',
    number: '#PKR-20261218-01',
    status: 'Sudah Diterima',
    items: <CartItem>[
      CartItem(
        id: 'item-1',
        productId: 'prod-1',
        name: 'Keripik Kelapa Renyah',
        quantity: 2,
        totalPoints: 900,
      ),
      CartItem(
        id: 'item-2',
        productId: 'prod-2',
        name: 'Fillet Ikan Kakap',
        quantity: 1,
        totalPoints: 450,
      ),
    ],
    totalPoints: 1350,
    address: 'Jl. Kemang Raya No. 24, Jakarta Selatan',
    createdAt: '18 Des 2026, 09:42 WIB',
  ),
];

