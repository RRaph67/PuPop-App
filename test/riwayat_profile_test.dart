// Uji domain & state Batch 4C: entity JSON snake_case, status transaksi,
// nama mitra, mutator profil/alamat, dan reset session saat logout.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pupop/domain/entities/address_record.dart';
import 'package:pupop/domain/entities/transaction_record.dart';
import 'package:pupop/domain/entities/user_profile.dart';
import 'package:pupop/ui/features/auth/auth_providers.dart';
import 'package:pupop/ui/features/profile/profile_providers.dart';
import 'package:pupop/ui/features/riwayat/riwayat_providers.dart';

void main() {
  test('TransactionRecord JSON round trip memakai key snake_case', () {
    final TransactionRecord transaction = defaultTransactions.first;
    final Map<String, dynamic> json = transaction.toJson();
    expect(json['code'], '#STR-20261218-04');
    expect(json['mitra_id'], 'mitra-1');
    expect(json['estimated_weight_kg'], 5.0);
    expect(json['estimated_points'], 250);
    final TransactionRecord restored = TransactionRecord.fromJson(json);
    expect(restored.id, transaction.id);
    expect(restored.code, transaction.code);
    expect(restored.status, transaction.status);
  });

  test('defaultTransactions memiliki status Beratap', () {
    expect(
      defaultTransactions.map((TransactionRecord t) => t.status).toList(),
      <String>['PENDING', 'VERIFIED', 'DITOLAK', 'CANCELLED'],
    );
  });

  test('findMitraName mencari nama mitra by id', () {
    expect(findMitraName('mitra-1'), 'Bank Popok Bekasi Utara');
    expect(findMitraName('mitra-unknown'), '-');
  });

  test('UserProfile dan AddressRecord JSON round trip', () {
    final UserProfile profile = defaultUserProfile;
    final Map<String, dynamic> profileJson = profile.toJson();
    expect(profileJson['points_balance'], 8000);
    expect(profileJson['total_weight_kg'], 10.0);
    final UserProfile restoredProfile = UserProfile.fromJson(profileJson);
    expect(restoredProfile.name, profile.name);

    final AddressRecord address = defaultAddress;
    final Map<String, dynamic> addressJson = address.toJson();
    expect(addressJson['address'], address.address);
    final AddressRecord restoredAddress = AddressRecord.fromJson(addressJson);
    expect(restoredAddress.recipient, address.recipient);
  });

  test('ProfileNotifier saveProfile mengubah state', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(userProfileProvider).name, 'Nadia Putri');
    container.read(userProfileProvider.notifier).saveProfile(
          UserProfile(
            id: 'user-1',
            name: 'Ahmad Santoso',
            email: 'ahmad@email.id',
            phone: '0811-1111-2222',
            pointsBalance: 8000,
            totalWeightKg: 10.0,
          ),
        );
    expect(container.read(userProfileProvider).name, 'Ahmad Santoso');
  });

  test('AddressNotifier saveAddress mengubah state', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(addressProvider).address, defaultAddress.address);
    container.read(addressProvider.notifier).saveAddress(
          AddressRecord(
            id: 'addr-1',
            recipient: 'Ahmad Santoso',
            phone: '0811-1111-2222',
            address: 'Jl. Contoh No. 1, Jakarta',
            notes: 'Patokan baru',
          ),
        );
    expect(container.read(addressProvider).recipient, 'Ahmad Santoso');
  });

  test('reset session saat logout', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(hasSessionProvider), false);
    container.read(hasSessionProvider.notifier).setSession(true);
    expect(container.read(hasSessionProvider), true);
    container.read(hasSessionProvider.notifier).clearSession();
    expect(container.read(hasSessionProvider), false);
  });
}
