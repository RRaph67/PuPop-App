// Dummy state & provider untuk alur setor popok (Batch 4A).
// Data awal kosong; draft & tiket dibuat saat alur dikonfirmasi.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pupop/domain/entities/mitra_point.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';

// Titik kumpul mitra (mengacu pilih-mitra.html).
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
  MitraPoint(
    id: 'mitra-3',
    name: 'Bank Sampah Kemang Hijau',
    address: 'Jl. Kemang Selatan VIII No. 14, Jakarta',
    distanceKm: 3.1,
    status: 'Buka',
    openHour: 8,
    closeHour: 16,
    capacityTotal: 20,
    capacityUsed: 9,
  ),
  MitraPoint(
    id: 'mitra-4',
    name: 'Mitra Eco Summarecon',
    address: 'Jl. Kemang Raya No. 24, Kota Malang',
    distanceKm: 4.0,
    status: 'Tutup',
    openHour: 0,
    closeHour: 0,
    capacityTotal: 0,
    capacityUsed: 0,
  ),
];

// Poin estimasi: 50 poin per kg.
int estimatePointsForWeight(double weightKg) => (weightKg * 50).round();

// Membuat draft dari bobot setor (dipakai saat detail mitra dikonfirmasi).
SetorDraft buildDraft({
  required String id,
  required String mitraId,
  required double weightKg,
  required bool cleanlinessConfirmed,
  required int estimatedPoints,
}) {
  return SetorDraft(
    id: id,
    mitraId: mitraId,
    weightKg: weightKg,
    cleanlinessConfirmed: cleanlinessConfirmed,
    estimatedPoints: estimatedPoints,
  );
}

// Membuat tiket PENDING dari draft.
SetorTicket buildTicket({
  required String id,
  required String code,
  required String mitraId,
  required double weightKg,
  required int estimatedPoints,
}) {
  return SetorTicket(
    id: id,
    code: code,
    status: 'PENDING',
    mitraId: mitraId,
    estimatedWeightKg: weightKg,
    finalWeightKg: weightKg,
    estimatedPoints: estimatedPoints,
    finalPoints: estimatedPoints,
  );
}

class SetorPopokState {
  SetorPopokState({
    List<MitraPoint>? mitraPoints,
    List<SetorDraft>? drafts,
    List<SetorTicket>? tickets,
    double? draftWeightKg,
  }) : mitraPoints = mitraPoints ?? defaultMitraPoints,
       drafts = drafts ?? const <SetorDraft>[],
       tickets = tickets ?? const <SetorTicket>[],
       draftWeightKg = draftWeightKg ?? 5.0;

  final List<MitraPoint> mitraPoints;
  final List<SetorDraft> drafts;
  final List<SetorTicket> tickets;
  double draftWeightKg;

  SetorPopokState copyWith({
    List<MitraPoint>? mitraPoints,
    List<SetorDraft>? drafts,
    List<SetorTicket>? tickets,
    double? draftWeightKg,
  }) {
    return SetorPopokState(
      mitraPoints: mitraPoints ?? this.mitraPoints,
      drafts: drafts ?? this.drafts,
      tickets: tickets ?? this.tickets,
      draftWeightKg: draftWeightKg ?? this.draftWeightKg,
    );
  }

  SetorPopokState setDraftWeight(double kg) => copyWith(draftWeightKg: kg);

  SetorPopokState addDraft(SetorDraft draft) => copyWith(drafts: <SetorDraft>[...drafts, draft]);

  SetorPopokState addTicket(SetorTicket ticket) => copyWith(tickets: <SetorTicket>[...tickets, ticket]);

  SetorPopokState cancelTicket(String ticketId) => copyWith(
        tickets: tickets.where((SetorTicket ticket) => ticket.id != ticketId).toList(),
      );

  SetorPopokState verifyTicket(String ticketId) => copyWith(
        tickets: tickets.map<SetorTicket>((SetorTicket ticket) {
          if (ticket.id == ticketId && ticket.status == 'PENDING') {
            return SetorTicket(
              id: ticket.id,
              code: ticket.code,
              status: 'VERIFIED',
              mitraId: ticket.mitraId,
              estimatedWeightKg: ticket.estimatedWeightKg,
              finalWeightKg: ticket.estimatedWeightKg + 0.4,
              estimatedPoints: ticket.estimatedPoints,
              finalPoints: ticket.estimatedPoints + 20,
            );
          }
          return ticket;
        }).toList(),
      );

  // Membuat draft + tiket sekaligus untuk mitra & bobot yang dipilih.
  SetorPopokState confirmSetor({
    required MitraPoint mitra,
    required double weightKg,
    required bool cleanlinessConfirmed,
  }) {
    final int estimatedPoints = estimatePointsForWeight(weightKg);
    final SetorDraft draft = buildDraft(
      id: 'draft-${drafts.length + 1}',
      mitraId: mitra.id,
      weightKg: weightKg,
      cleanlinessConfirmed: cleanlinessConfirmed,
      estimatedPoints: estimatedPoints,
    );
    final SetorTicket ticket = buildTicket(
      id: 'ticket-${tickets.length + 1}',
      code: '#STR-20261218-${(tickets.length + 1).toString().padLeft(2, '0')}',
      mitraId: mitra.id,
      weightKg: weightKg,
      estimatedPoints: estimatedPoints,
    );
    return addDraft(draft).addTicket(ticket);
  }

  SetorTicket? findTicket(String ticketId) {
    for (final SetorTicket ticket in tickets) {
      if (ticket.id == ticketId) {
        return ticket;
      }
    }
    return null;
  }

  MitraPoint? findMitra(String mitraId) {
    for (final MitraPoint mitra in mitraPoints) {
      if (mitra.id == mitraId) {
        return mitra;
      }
    }
    return null;
  }
}

class SetorPopokNotifier extends Notifier<SetorPopokState> {
  @override
  SetorPopokState build() => SetorPopokState();

  void setDraftWeight(double kg) => state = state.setDraftWeight(kg);

  void addDraft(SetorDraft draft) => state = state.addDraft(draft);

  void addTicket(SetorTicket ticket) => state = state.addTicket(ticket);

  void cancelTicket(String ticketId) => state = state.cancelTicket(ticketId);

  void verifyTicket(String ticketId) => state = state.verifyTicket(ticketId);

  void confirmSetor({
    required MitraPoint mitra,
    required double weightKg,
    required bool cleanlinessConfirmed,
  }) => state = state.confirmSetor(
        mitra: mitra,
        weightKg: weightKg,
        cleanlinessConfirmed: cleanlinessConfirmed,
      );
}

final setorPopokProvider =
    NotifierProvider<SetorPopokNotifier, SetorPopokState>(SetorPopokNotifier.new);
