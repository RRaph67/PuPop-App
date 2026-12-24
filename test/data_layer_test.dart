// Uji Batch 6: LocalStorageDataSource, ApiClient, repository impl
// (auth, setor, penukaran, riwayat), round-trip snake_case JSON,
// dan guard role rute Mitra.
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// ignore: always_use_package_imports
import 'package:pupop/data/datasources/local_storage_datasource.dart';
// ignore: always_use_package_imports
import 'package:pupop/data/repositories/app_repositories.dart';
// ignore: always_use_package_imports
import 'package:pupop/data/repositories/auth_repository_impl.dart';
// ignore: always_use_package_imports
import 'package:pupop/data/repositories/penukaran_repository_impl.dart';
// ignore: always_use_package_imports
import 'package:pupop/data/repositories/riwayat_profile_repository_impl.dart';
// ignore: always_use_package_imports
import 'package:pupop/data/repositories/setor_repository_impl.dart';
// ignore: always_use_package_imports
import 'package:pupop/data/services/api_client.dart';
// ignore: always_use_package_imports
import 'package:pupop/domain/entities/cart_item.dart';
// ignore: always_use_package_imports
import 'package:pupop/domain/entities/order_record.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
// ignore: always_use_package_imports
import 'package:pupop/domain/failures/domain_result.dart';
// ignore: always_use_package_imports
import 'package:pupop/domain/usecases/setor/confirm_setor_usecase.dart';
// ignore: always_use_package_imports
import 'package:pupop/domain/usecases/setor/verify_setor_ticket_usecase.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/core/router/app_router.dart';

void main() {
  late Directory tempDir;
  late LocalStorageDataSource storage;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('pupop_b6');
    storage = LocalStorageDataSource(
      file: File('${tempDir.path}/storage.json'),
    );
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('LocalStorageDataSource menyimpan dan membaca JSON', () async {
    await storage.save('key-1', <String, dynamic>{'a': 1});
    final loaded = await storage.load('key-1');
    expect(loaded, <String, dynamic>{'a': 1});
    await storage.remove('key-1');
    expect(await storage.load('key-1'), isNull);
  });

  test('OrderRecord JSON round trip memakai key snake_case', () {
    final order = OrderRecord(
      id: 'order-1',
      number: '#PKR-1',
      status: 'Sudah Diterima',
      items: <CartItem>[
        CartItem(
          id: 'item-1',
          productId: 'prod-1',
          name: 'Sabun Bayi Lembut',
          quantity: 2,
          totalPoints: 1000,
        ),
      ],
      totalPoints: 1000,
      address: 'Jl. Kemang Raya No. 24',
      createdAt: '18 Des 2026',
    );
    final json = order.toJson();
    expect(json['total_points'], 1000);
    expect(json['created_at'], '18 Des 2026');
    final restored = OrderRecord.fromJson(json);
    expect(restored.totalPoints, 1000);
    expect(restored.items.first.totalPoints, 1000);
  });

  test('AuthRepositoryImpl: login, role, logout', () async {
    final repo = AuthRepositoryImpl(localStorage: storage);
    expect(repo.hasSession, false);
    expect(await repo.login(identifier: '', password: 'x'), false);
    expect(await repo.login(identifier: 'a@b.c', password: ''), false);
    expect(await repo.login(identifier: 'a@b.c', password: 'pw'), true);
    expect(repo.hasSession, true);
    expect(repo.role, 'user');
    await repo.selectRole('mitra');
    expect(repo.role, 'mitra');
    await repo.selectRole('user');
    expect(repo.role, 'user');
    final repo2 = AuthRepositoryImpl(localStorage: storage);
    await Future<void>.delayed(Duration.zero);
    expect(repo2.hasSession, true);
    expect(repo2.role, 'user');
    await repo2.logout();
    expect(repo2.hasSession, false);
    final repo3 = AuthRepositoryImpl(localStorage: storage);
    await Future<void>.delayed(Duration.zero);
    expect(repo3.hasSession, false);
    expect(repo3.role, 'user');
  });

  test('SetorRepositoryImpl: confirm -> PENDING, verify -> VERIFIED (+0.4 kg, +20 poin)', () {
    final repo = SetorRepositoryImpl();
    final draft = SetorDraft(
      id: 'draft-1',
      mitraId: 'mitra-1',
      weightKg: 5.0,
      cleanlinessConfirmed: true,
      estimatedPoints: 250,
    );
    final confirm = ConfirmSetorTicketUseCase(repository: repo)
        .execute(draft: draft, code: '#STR-B6-1');
    expect(confirm, isA<DomainSuccess<SetorTicket>>());
    final ticket = (confirm as DomainSuccess<SetorTicket>).value;
    expect(ticket.status, 'PENDING');

    final verified = VerifySetorTicketUseCase(repository: repo).execute(ticket.id);
    expect(verified, isA<DomainSuccess<SetorTicket>>());
    final verifiedTicket = (verified as DomainSuccess<SetorTicket>).value;
    expect(verifiedTicket.status, 'VERIFIED');
    expect(verifiedTicket.finalWeightKg, 5.4);
    expect(verifiedTicket.finalPoints, 270);

    final again = VerifySetorTicketUseCase(repository: repo).execute(ticket.id);
    expect(again, isA<DomainFailure>());
  });

  test('PenukaranRepositoryImpl: keranjang, total poin, checkout', () {
    final repo = PenukaranRepositoryImpl();
    expect(repo.getProducts().length, 4);
    final product = repo.getProducts().first;
    repo.addToCart(product);
    repo.addToCart(product);
    expect(repo.getCart().length, 1);
    expect(repo.getCart().first.quantity, 2);
    expect(repo.getTotalPoints(), product.pricePoints * 2);
    final result = repo.checkoutCart();
    expect(result, isA<DomainSuccess<OrderRecord>>());
    if (result is DomainSuccess<OrderRecord>) {
      expect(result.value.totalPoints, product.pricePoints * 2);
    }
    expect(repo.getCart(), isEmpty);
  });

  test('RiwayatProfileRepositoryImpl: data default', () {
    final repo = RiwayatProfileRepositoryImpl();
    expect(repo.getProfile().id, 'user-1');
    expect(repo.getAddress().id, 'addr-1');
    expect(repo.getTransactions().length, 4);
  });

  test('ApiClient tersedia dengan Dio', () {
    final client = ApiClient(accessToken: 'token-test');
    expect(client.dio, isNotNull);
  });

  testWidgets('MitraSessionGuard: tanpa sesi -> LoginView', (tester) async {
    final repo = AuthRepositoryImpl(localStorage: storage);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(repo)],
        child: const MaterialApp(
          home: MitraSessionGuard(child: Text('Mitra Child')),
        ),
      ),
    );
    expect(find.text('Mitra Child'), findsNothing);
  });

  testWidgets('MitraSessionGuard: sesi + role user -> LoginView (tolak akses /mitra)', (tester) async {
    final repo = _FakeRoleUserRepo();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(repo)],
        child: const MaterialApp(
          home: MitraSessionGuard(child: Text('Mitra Child')),
        ),
      ),
    );
    expect(find.text('Mitra Child'), findsNothing);
  });

  testWidgets('MitraSessionGuard: sesi + role mitra -> child tampil', (tester) async {
    final repo = _FakeRoleMitraRepo();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(repo)],
        child: const MaterialApp(
          home: MitraSessionGuard(child: Text('Mitra Child')),
        ),
      ),
    );
    expect(find.text('Mitra Child'), findsOneWidget);
  });
}

class _FakeRoleUserRepo extends AuthRepositoryImpl {
  _FakeRoleUserRepo() : super();

  @override
  bool get hasSession => true;

  @override
  String get role => 'user';
}

class _FakeRoleMitraRepo extends AuthRepositoryImpl {
  _FakeRoleMitraRepo() : super();

  @override
  bool get hasSession => true;

  @override
  String get role => 'mitra';
}
