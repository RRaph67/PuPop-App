// DetailTransaksiView: rincian transaksi setoran (kode tiket, status,
// mitra, berat, poin, waktu) (mengacu detail-transaksi.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/features/riwayat/riwayat_providers.dart';
import 'package:pupop/domain/entities/transaction_record.dart';

class DetailTransaksiView extends ConsumerWidget {
  const DetailTransaksiView({required this.transactionId, super.key});

  final String transactionId;

  static TextStyle _sectionStyle() {
    return TextStyle(
      fontSize: AppTypography.textLg,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _descStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      color: appColor(AppColors.textSecondary),
    );
  }

  static TextStyle _valueStyle() {
    return TextStyle(
      fontSize: AppTypography.textLg,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: child,
    );
  }

  static String _formatWeight(double value) {
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<TransactionRecord> transactions = defaultTransactions;
    TransactionRecord? transaction;
    for (final TransactionRecord candidate in transactions) {
      if (candidate.id == transactionId) {
        transaction = candidate;
        break;
      }
    }
    return Scaffold(
      body: Container(
        color: appColor(AppColors.background),
        child: Column(
          children: [
            PupopHeroHeader(
              compact: true,
              child: Row(
                children: [
                  InkWell(
                    onTap: () => context.go('/riwayat-setor'),
                    child: Icon(
                      Icons.arrow_back,
                      size: AppSpacing.xl,
                      color: appColor(AppColors.onPrimary),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Detail Transaksi',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Rincian setoran',
                          style: TextStyle(
                            fontSize: AppTypography.textSm,
                            color: appColor(AppColors.primaryTint),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (transaction == null)
                      Text('Transaksi tidak ditemukan', style: _descStyle())
                    else
                      ..._transactionRows(transaction),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _transactionRows(TransactionRecord transaction) {
    final double? weight =
        transaction.finalWeightKg ?? transaction.estimatedWeightKg;
    final int points =
        transaction.finalPoints ?? transaction.estimatedPoints ?? 0;
    return <Widget>[
      _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Detail Transaksi', style: _sectionStyle()),
            const SizedBox(height: AppSpacing.md),
            _infoRow('Kode Tiket', transaction.code),
            _infoRow('Status', _statusLabel(transaction.status)),
            _infoRow('Mitra', findMitraName(transaction.mitraId)),
            if (weight != null)
              _infoRow('Berat', '${_formatWeight(weight)} kg'),
            _infoRow('Poin', '$points Poin'),
            _infoRow('Waktu', transaction.createdAt),
          ],
        ),
      ),
    ];
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'PENDING':
        return 'Menunggu Verifikasi';
      case 'VERIFIED':
        return 'Terverifikasi';
      case 'DITOLAK':
        return 'Ditolak';
      case 'CANCELLED':
        return 'Dibatalkan';
      default:
        return status;
    }
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              style: _descStyle(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(value, style: _valueStyle()),
        ],
      ),
    );
  }
}
