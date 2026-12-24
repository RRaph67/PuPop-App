// SetorRepositoryImpl: implementasi kontrak SetorRepository (Batch 6).
// Data in-memory (cache sementara sampai datasource tersedia).
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/mitra_point.dart';
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';

// Titik kumpul mitra (subset dari data existing).
List<MitraPoint> defaultMitraPoints = <MitraPoint>[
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
  MitraPoint(
    id: 'mitra-2',
    name: 'Pos Setor Harapan Indah',
    address: 'Ruko Boulevard Blok C2, Medan Satria',
    distanceKm: 2.4,
    status: 'Buka',
    openHour: 9,
    closeHour: 18,
    capacityTotal: 20,
    capacityUsed: 12,
  ),
];

// Tiket setor PENDING (antrean mitra).
List<SetorTicket> defaultPendingTickets = <SetorTicket>[
  SetorTicket(
    id: 'ticket-1',
    code: '#STR-20261218-04',
    status: 'PENDING',
    mitraId: 'mitra-1',
    estimatedWeightKg: 5.0,
    finalWeightKg: 5.0,
    estimatedPoints: 250,
    finalPoints: 250,
  ),
  SetorTicket(
    id: 'ticket-2',
    code: '#STR-20261216-02',
    status: 'PENDING',
    mitraId: 'mitra-2',
    estimatedWeightKg: 3.0,
    finalWeightKg: 3.0,
    estimatedPoints: 150,
    finalPoints: 150,
  ),
];

// Kapasitas titik kumpul mitra.
double mitraCapacityTotalKg = 50;
double mitraCapacityUsedKg = 42.5;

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

// Implementasi in-memory SetorRepository (dummy, untuk UI mitra).
class SetorRepositoryImpl implements SetorRepository {
  final List<MitraPoint> mitraPoints = List<MitraPoint>.from(defaultMitraPoints);
  final List<SetorDraft> drafts = <SetorDraft>[];
  final List<SetorTicket> tickets = List<SetorTicket>.from(defaultPendingTickets);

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

// Instance global untuk dipakai oleh use case di view.
final SetorRepository mitraSetorRepository = SetorRepositoryImpl();
