// Uji alur setor popok: perkiraan poin, konfirmasi setor (draft+tiket PENDING),
// verifikasi simulasi, dan JSON key snake_case pada entity domain.
import 'package:flutter_test/flutter_test.dart';
import 'package:pupop/domain/entities/mitra_point.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_providers.dart';

void main() {
  test('estimatePointsForWeight: 50 poin per kg', () {
    expect(estimatePointsForWeight(5.0), 250);
    expect(estimatePointsForWeight(15.0), 750);
  });

  test('confirmSetor membuat draft dan tiket PENDING', () {
    final state = SetorPopokState();
    final mitra = defaultMitraPoints.first;
    final next = state.confirmSetor(
      mitra: mitra,
      weightKg: 5.0,
      cleanlinessConfirmed: true,
    );
    expect(next.drafts, hasLength(1));
    expect(next.tickets, hasLength(1));
    final ticket = next.findTicket('ticket-1');
    expect(ticket, isNotNull);
    expect(ticket!.status, 'PENDING');
    expect(ticket.code, '#STR-20261218-01');
    expect(ticket.estimatedPoints, 250);
    expect(next.drafts.first.cleanlinessConfirmed, isTrue);
  });

  test('verifyTicket mengubah tiket PENDING menjadi VERIFIED', () {
    final state = SetorPopokState();
    final mitra = defaultMitraPoints.first;
    final next = state.confirmSetor(
      mitra: mitra,
      weightKg: 5.0,
      cleanlinessConfirmed: true,
    );
    final verified = next.verifyTicket('ticket-1');
    final ticket = verified.findTicket('ticket-1');
    expect(ticket!.status, 'VERIFIED');
    expect(ticket.finalWeightKg, 5.4);
    expect(ticket.finalPoints, 270);
  });

  test('cancelTicket menghapus tiket', () {
    final state = SetorPopokState();
    final mitra = defaultMitraPoints.first;
    final next = state.confirmSetor(
      mitra: mitra,
      weightKg: 5.0,
      cleanlinessConfirmed: true,
    );
    final cancelled = next.cancelTicket('ticket-1');
    expect(cancelled.tickets, isEmpty);
  });

  test('entity domain pakai JSON key snake_case', () {
    final mitra = MitraPoint(
      id: 'm1',
      name: 'Bank Popok',
      address: 'Jl. X',
      distanceKm: 1.2,
      status: 'Buka',
      openHour: 8,
      closeHour: 17,
      capacityTotal: 20,
      capacityUsed: 17,
    );
    final json = mitra.toJson();
    expect(json['distance_km'], 1.2);
    expect(json['open_hour'], 8);
    expect(json['capacity_used'], 17);
    final roundTrip = MitraPoint.fromJson(json);
    expect(roundTrip.id, 'm1');
    expect(roundTrip.name, 'Bank Popok');

    final draft = SetorDraft(
      id: 'd1',
      mitraId: 'm1',
      weightKg: 5.0,
      cleanlinessConfirmed: true,
      estimatedPoints: 250,
    );
    expect(draft.toJson()['mitra_id'], 'm1');
    expect(SetorDraft.fromJson(draft.toJson()).estimatedPoints, 250);

    final ticket = SetorTicket(
      id: 't1',
      code: '#STR-1',
      status: 'PENDING',
      mitraId: 'm1',
      estimatedWeightKg: 5.0,
      finalWeightKg: 5.0,
      estimatedPoints: 250,
      finalPoints: 250,
    );
    expect(ticket.toJson()['estimated_weight_kg'], 5.0);
    expect(SetorTicket.fromJson(ticket.toJson()).code, '#STR-1');
  });
}
