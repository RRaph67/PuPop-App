// Uji minimal flow Mitra: confirm draft -> tiket PENDING -> verifikasi
// (PENDING -> VERIFIED, +0.4 kg & +20 poin) -> cancel menghapus tiket.
import 'package:flutter_test/flutter_test.dart';
// ignore: always_use_package_imports
import 'fakes/fake_repositories.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/usecases/setor/confirm_setor_usecase.dart';
import 'package:pupop/domain/usecases/setor/cancel_setor_ticket_usecase.dart';
import 'package:pupop/domain/usecases/setor/verify_setor_ticket_usecase.dart';

void main() {
  SetorDraft draft(int id) {
    return SetorDraft(
      id: 'draft-$id',
      mitraId: 'mitra-1',
      weightKg: 5.0,
      cleanlinessConfirmed: true,
      estimatedPoints: 250,
    );
  }

  test('confirm membuat tiket PENDING dari draft', () {
    final repo = FakeSetorRepository();
    final result = ConfirmSetorTicketUseCase(repository: repo)
        .execute(draft: draft(1), code: '#STR-TEST-1');
    expect(result, isA<DomainSuccess<SetorTicket>>());
    final ticket = (result as DomainSuccess<SetorTicket>).value;
    expect(ticket.status, 'PENDING');
    expect(ticket.code, '#STR-TEST-1');
    expect(ticket.estimatedWeightKg, 5.0);
    expect(ticket.estimatedPoints, 250);
  });

  test('verify: finalWeightKg +0.4 dan finalPoints +20', () {
    final repo = FakeSetorRepository();
    ConfirmSetorTicketUseCase(repository: repo)
        .execute(draft: draft(1), code: '#STR-TEST-1');
    final ticketId = repo.tickets.first.id;
    final result = VerifySetorTicketUseCase(repository: repo).execute(ticketId);
    expect(result, isA<DomainSuccess<SetorTicket>>());
    final ticket = (result as DomainSuccess<SetorTicket>).value;
    expect(ticket.status, 'VERIFIED');
    expect(ticket.finalWeightKg, 5.4);
    expect(ticket.finalPoints, 270);
  });

  test('cancel menghapus tiket', () {
    final repo = FakeSetorRepository();
    ConfirmSetorTicketUseCase(repository: repo)
        .execute(draft: draft(1), code: '#STR-TEST-1');
    final ticketId = repo.tickets.first.id;
    final result = CancelSetorTicketUseCase(repository: repo).execute(ticketId);
    expect(result, isA<DomainSuccess<SetorTicket>>());
    expect(repo.tickets, isEmpty);
  });

  test('verify tiket non-PENDING gagal', () {
    final repo = FakeSetorRepository();
    ConfirmSetorTicketUseCase(repository: repo)
        .execute(draft: draft(1), code: '#STR-TEST-1');
    VerifySetorTicketUseCase(repository: repo).execute(repo.tickets.first.id);
    final second = VerifySetorTicketUseCase(repository: repo).execute(repo.tickets.first.id);
    expect(second, isA<DomainFailure>());
  });
}
