// Fake sederhana untuk pengujian use case (test-only).
import 'package:pupop/domain/entities/address_record.dart';
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/mitra_point.dart';
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/product_item.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/entities/transaction_record.dart';
import 'package:pupop/domain/entities/user_profile.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/repositories/auth_repository.dart';
import 'package:pupop/domain/repositories/penukaran_repository.dart';
import 'package:pupop/domain/repositories/riwayat_profile_repository.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';

class FakeSetorRepository implements SetorRepository {
  final List<MitraPoint> mitraPoints = <MitraPoint>[
    MitraPoint(
      id: 'mitra-1',
      name: 'Bank Popok Bekasi Utara',
      address: 'Jl. Kaliabang Tengah No. 69, Bekasi Utara',
      distanceKm: 1.2,
      status: 'Buka',
      openHour: 8,
      closeHour: 17,
      capacityTotal: 20,
      capacityUsed: 17,
    ),
  ];
  final List<SetorDraft> drafts = <SetorDraft>[];
  final List<SetorTicket> tickets = <SetorTicket>[];

  @override
  List<MitraPoint> getMitraPoints() => mitraPoints;

  @override
  List<SetorDraft> getDrafts() => drafts;

  @override
  List<SetorTicket> getTickets() => tickets;

  @override
  SetorTicket? findTicket(String ticketId) {
    for (final SetorTicket ticket in tickets) {
      if (ticket.id == ticketId) {
        return ticket;
      }
    }
    return null;
  }

  @override
  DomainResult<SetorTicket> confirmSetorTicket({
    required SetorDraft draft,
    required String code,
  }) {
    final SetorTicket ticket = SetorTicket(
      id: 'ticket-${tickets.length + 1}',
      code: code,
      status: 'PENDING',
      mitraId: draft.mitraId,
      estimatedWeightKg: draft.weightKg,
      finalWeightKg: draft.weightKg,
      estimatedPoints: draft.estimatedPoints,
      finalPoints: draft.estimatedPoints,
    );
    drafts.add(draft);
    tickets.add(ticket);
    return DomainSuccess(ticket);
  }

  @override
  DomainResult<SetorTicket> cancelTicket(String ticketId) {
    for (final SetorTicket ticket in tickets) {
      if (ticket.id == ticketId) {
        tickets.remove(ticket);
        return DomainSuccess(ticket);
      }
    }
    return const DomainFailure(
      code: 'TICKET_NOT_FOUND',
      message: 'Tiket tidak ditemukan',
    );
  }

  @override
  DomainResult<SetorTicket> verifyTicket(String ticketId) {
    for (final SetorTicket ticket in tickets) {
      if (ticket.id == ticketId && ticket.status == 'PENDING') {
        final SetorTicket verified = SetorTicket(
          id: ticket.id,
          code: ticket.code,
          status: 'VERIFIED',
          mitraId: ticket.mitraId,
          estimatedWeightKg: ticket.estimatedWeightKg,
          finalWeightKg: ticket.estimatedWeightKg + 0.4,
          estimatedPoints: ticket.estimatedPoints,
          finalPoints: ticket.estimatedPoints + 20,
        );
        tickets[tickets.indexOf(ticket)] = verified;
        return DomainSuccess(verified);
      }
    }
    return const DomainFailure(
      code: 'TICKET_NOT_FOUND',
      message: 'Tiket tidak ditemukan',
    );
  }
}

class FakePenukaranRepository implements PenukaranRepository {
  final List<ProductItem> products = <ProductItem>[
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
      description: 'Detergen ringan untuk rumah tangga.',
      pricePoints: 900,
      stock: 20,
      popular: false,
    ),
  ];
  final List<CartItem> cart = <CartItem>[];

  @override
  List<ProductItem> getProducts() => products;

  @override
  List<CartItem> getCart() => cart;

  @override
  void addToCart(ProductItem product) {
    for (int i = 0; i < cart.length; i++) {
      if (cart[i].productId == product.id) {
        final int newQuantity = cart[i].quantity + 1;
        cart[i] = CartItem(
          id: cart[i].id,
          productId: product.id,
          name: cart[i].name,
          quantity: newQuantity,
          totalPoints: product.pricePoints * newQuantity,
        );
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
        final int pricePoints = products
            .firstWhere((ProductItem p) => p.id == productId)
            .pricePoints;
        cart[i] = CartItem(
          id: cart[i].id,
          productId: productId,
          name: cart[i].name,
          quantity: quantity,
          totalPoints: pricePoints * quantity,
        );
        return;
      }
    }
  }

  @override
  void removeFromCart(String productId) {
    cart.removeWhere((CartItem item) => item.productId == productId);
  }

  @override
  int getTotalPoints() {
    return cart.fold<int>(
      0,
      (int sum, CartItem item) => sum + item.totalPoints,
    );
  }

  @override
  DomainResult<OrderRecord> checkoutCart() {
    if (cart.isEmpty) {
      return const DomainFailure(
        code: 'EMPTY_CART',
        message: 'Keranjang kosong',
      );
    }
    final OrderRecord order = OrderRecord(
      id: 'order-${cart.length}',
      number: '#PKR-20261224-01',
      status: 'Sedang Dikemas',
      items: List<CartItem>.from(cart),
      totalPoints: getTotalPoints(),
      address: 'Nadia Putri / 0812-3456-7890',
      createdAt: '24 Des 2026, 10:00 WIB',
    );
    cart.clear();
    return DomainSuccess(order);
  }
}

class FakeAuthRepository implements AuthRepository {
  bool _hasSession = false;
  String _role = 'user';

  @override
  bool get hasSession => _hasSession;

  @override
  String get role => _role;

  @override
  Future<bool> login({required String identifier, required String password}) async {
    _hasSession = true;
    return true;
  }

  @override
  Future<void> logout() async {
    _hasSession = false;
  }

  @override
  Future<void> selectRole(String role) async {
    _role = role;
  }
}

class FakeRiwayatProfileRepository implements RiwayatProfileRepository {
  UserProfile profile = UserProfile(
    id: 'user-1',
    name: 'Nadia Putri',
    email: 'nadia.putri@email.id',
    phone: '0812-3456-7890',
    pointsBalance: 8000,
    totalWeightKg: 10.0,
  );

  AddressRecord address = AddressRecord(
    id: 'addr-1',
    recipient: 'Nadia Putri',
    phone: '0812-3456-7890',
    address: 'Jl. Kemang Raya No. 24, Jakarta Selatan',
    notes: 'Patokan: pastikan alamat tepat',
  );

  final List<TransactionRecord> transactions = <TransactionRecord>[];

  @override
  UserProfile getProfile() => profile;

  @override
  AddressRecord getAddress() => address;

  @override
  List<TransactionRecord> getTransactions() => transactions;

  @override
  void saveProfile(UserProfile value) {
    profile = value;
  }

  @override
  void saveAddress(AddressRecord value) {
    address = value;
  }
}
