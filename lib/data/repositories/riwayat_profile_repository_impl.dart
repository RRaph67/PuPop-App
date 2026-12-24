// RiwayatProfileRepositoryImpl: implementasi kontrak
// RiwayatProfileRepository dengan data default (sambil menunggu datasource).
import 'package:pupop/domain/entities/address_record.dart';
import 'package:pupop/domain/entities/transaction_record.dart';
import 'package:pupop/domain/entities/user_profile.dart';
import 'package:pupop/domain/repositories/riwayat_profile_repository.dart';

UserProfile defaultUserProfile = UserProfile(
  id: 'user-1',
  name: 'Nadia Putri',
  email: 'nadia.putri@email.id',
  phone: '0812-3456-7890',
  pointsBalance: 8000,
  totalWeightKg: 10.0,
);

AddressRecord defaultAddress = AddressRecord(
  id: 'addr-1',
  recipient: 'Nadia Putri',
  phone: '0812-3456-7890',
  address: 'Jl. Kemang Raya No. 24, Jakarta Selatan',
  notes: 'Patokan: pastikan alamat tepat sebelum pengambilan produk',
);

List<TransactionRecord> defaultTransactions = <TransactionRecord>[
  TransactionRecord(
    id: 'txn-1',
    code: '#STR-20261218-04',
    status: 'PENDING',
    mitraId: 'mitra-1',
    createdAt: '18 Des 2026',
    estimatedWeightKg: 5.0,
    estimatedPoints: 250,
  ),
  TransactionRecord(
    id: 'txn-2',
    code: '#STR-20261216-02',
    status: 'VERIFIED',
    mitraId: 'mitra-1',
    createdAt: '16 Des 2026',
    finalWeightKg: 5.4,
    finalPoints: 270,
  ),
  TransactionRecord(
    id: 'txn-3',
    code: '#STR-20261212-01',
    status: 'DITOLAK',
    mitraId: 'mitra-2',
    createdAt: '12 Des 2026',
  ),
  TransactionRecord(
    id: 'txn-4',
    code: '#STR-20261209-03',
    status: 'CANCELLED',
    mitraId: 'mitra-2',
    createdAt: '9 Des 2026',
  ),
];

class RiwayatProfileRepositoryImpl implements RiwayatProfileRepository {
  @override
  UserProfile getProfile() => defaultUserProfile;

  @override
  AddressRecord getAddress() => defaultAddress;

  @override
  List<TransactionRecord> getTransactions() => List<TransactionRecord>.from(defaultTransactions);

  @override
  void saveProfile(UserProfile profile) {
    // TODO(Scope): sinkronkan dengan datasource pada fase berikutnya.
  }

  @override
  void saveAddress(AddressRecord address) {
    // TODO(Scope): sinkronkan dengan datasource pada fase berikutnya.
  }
}
