// Uji minimal use case dengan fake repository (Batch domain abstraction).
import 'package:flutter_test/flutter_test.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/product_item.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/usecases/penukaran/checkout_cart_usecase.dart';
import 'package:pupop/domain/usecases/profile/logout_usecase.dart';
import 'package:pupop/domain/usecases/setor/cancel_setor_ticket_usecase.dart';
import 'package:pupop/domain/usecases/setor/confirm_setor_usecase.dart';
import 'package:pupop/domain/usecases/setor/verify_setor_ticket_usecase.dart';
// ignore: always_use_package_imports
import 'fakes/fake_repositories.dart';

void main() {
  test('ConfirmSetorTicketUseCase membuat tiket PENDING dari draft', () {
    final FakeSetorRepository repository = FakeSetorRepository();
    final SetorDraft draft = SetorDraft(
      id: 'draft-1',
      mitraId: 'mitra-1',
      weightKg: 5.0,
      cleanlinessConfirmed: true,
      estimatedPoints: 250,
    );
    final ConfirmSetorTicketUseCase useCase = ConfirmSetorTicketUseCase(
      repository: repository,
    );
    final DomainResult<SetorTicket> result = useCase.execute(
      draft: draft,
      code: '#STR-20261224-01',
    );
    expect(result, isA<DomainSuccess<SetorTicket>>());
    final DomainSuccess<SetorTicket> success = result as DomainSuccess<SetorTicket>;
    expect(success.value.status, 'PENDING');
    expect(repository.findTicket(success.value.id), isNotNull);
  });

  test('VerifySetorTicketUseCase mengubah PENDING menjadi VERIFIED', () {
    final FakeSetorRepository repository = FakeSetorRepository();
    final ConfirmSetorTicketUseCase confirmUseCase = ConfirmSetorTicketUseCase(
      repository: repository,
    );
    confirmUseCase.execute(
      draft: SetorDraft(
        id: 'draft-1',
        mitraId: 'mitra-1',
        weightKg: 5.0,
        cleanlinessConfirmed: true,
        estimatedPoints: 250,
      ),
      code: '#STR-20261224-01',
    );
    final VerifySetorTicketUseCase verifyUseCase = VerifySetorTicketUseCase(
      repository: repository,
    );
    final DomainResult<SetorTicket> result = verifyUseCase.execute('ticket-1');
    expect(result, isA<DomainSuccess<SetorTicket>>());
    final DomainSuccess<SetorTicket> success = result as DomainSuccess<SetorTicket>;
    expect(success.value.status, 'VERIFIED');
    expect(success.value.finalWeightKg, 5.4);
    expect(success.value.finalPoints, 270);
  });

  test('CancelSetorTicketUseCase gagal untuk tiket tidak ada', () {
    final FakeSetorRepository repository = FakeSetorRepository();
    final CancelSetorTicketUseCase useCase = CancelSetorTicketUseCase(
      repository: repository,
    );
    final DomainResult<SetorTicket> result = useCase.execute('ticket-x');
    expect(result, isA<DomainFailure>());
    expect((result as DomainFailure).code, 'TICKET_NOT_FOUND');
  });

  test('CheckoutCartUseCase membuat pesanan dari keranjang', () {
    final FakePenukaranRepository repository = FakePenukaranRepository();
    final ProductItem soap = ProductItem(
      id: 'prod-1',
      name: 'Sabun Bayi Lembut',
      description: 'Lembut.',
      pricePoints: 500,
      stock: 42,
      popular: true,
    );
    repository.addToCart(soap);
    final CheckoutCartUseCase useCase = CheckoutCartUseCase(
      repository: repository,
    );
    final DomainResult<OrderRecord> result = useCase.execute();
    expect(result, isA<DomainSuccess<OrderRecord>>());
    final DomainSuccess<OrderRecord> success = result as DomainSuccess<OrderRecord>;
    expect(success.value.totalPoints, 500);
    expect(success.value.items, hasLength(1));
    expect(repository.getCart(), isEmpty);
  });

  test('CheckoutCartUseCase gagal untuk keranjang kosong', () {
    final FakePenukaranRepository repository = FakePenukaranRepository();
    final CheckoutCartUseCase useCase = CheckoutCartUseCase(
      repository: repository,
    );
    final DomainResult<OrderRecord> result = useCase.execute();
    expect(result, isA<DomainFailure>());
  });

  test('LogoutUseCase reset sesi', () async {
    final FakeAuthRepository repository = FakeAuthRepository();
    expect(repository.hasSession, isFalse);
    final LogoutUseCase useCase = LogoutUseCase(repository: repository);
    await useCase.execute();
    expect(repository.hasSession, isFalse);
  });
}
