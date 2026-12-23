// Dummy data transaksi setoran (mengacu riwayat-setor.html).
import 'package:pupop/domain/entities/transaction_record.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_providers.dart';
import 'package:pupop/domain/entities/mitra_point.dart';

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

// Mencari nama mitra by id.
String findMitraName(String mitraId) {
  for (final MitraPoint mitra in defaultMitraPoints) {
    if (mitra.id == mitraId) {
      return mitra.name;
    }
  }
  return '-';
}
