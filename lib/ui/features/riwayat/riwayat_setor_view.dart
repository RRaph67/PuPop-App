// RiwayatSetorView: daftar transaksi setoran dengan filter status
// (mengacu riwayat-setor.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/features/riwayat/riwayat_providers.dart';
import 'package:pupop/domain/entities/transaction_record.dart';

class RiwayatSetorView extends ConsumerStatefulWidget {
  const RiwayatSetorView({super.key});

  @override
  ConsumerState<RiwayatSetorView> createState() => _RiwayatSetorViewState();
}

class _RiwayatSetorViewState extends ConsumerState<RiwayatSetorView> {
  // null = Semua, sisanya cocok dengan status transaksi.
  String? _filter;

  static const List<String?> _options = <String?>[null, 'PENDING', 'VERIFIED', 'DITOLAK', 'CANCELLED'];

  static const Map<String, String> _statusLabels = <String, String>{
    'PENDING': 'Menunggu Verifikasi',
    'VERIFIED': 'Terverifikasi',
    'DITOLAK': 'Ditolak',
    'CANCELLED': 'Dibatalkan',
  };

  static const Map<String?, String> _optionLabels = <String?, String>{
    null: 'Semua',
    'PENDING': 'Menunggu Verifikasi',
    'VERIFIED': 'Terverifikasi',
    'DITOLAK': 'Ditolak',
    'CANCELLED': 'Dibatalkan',
  };

  static TextStyle _titleStyle() {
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

  String _weightLine(TransactionRecord transaction) {
    if (transaction.finalWeightKg != null) {
      return 'Berat final ${_formatWeight(transaction.finalWeightKg!)} kg • ${transaction.createdAt}';
    }
    if (transaction.estimatedWeightKg != null) {
      return 'Estimasi ${_formatWeight(transaction.estimatedWeightKg!)} kg • ${transaction.createdAt}';
    }
    return transaction.createdAt;
  }

  String _pointsLine(TransactionRecord transaction) {
    if (transaction.status == 'VERIFIED') {
      return '+${transaction.finalPoints ?? 0} Poin';
    }
    if (transaction.status == 'PENDING') {
      return '~${transaction.estimatedPoints ?? 0} Poin';
    }
    return '0 Poin';
  }

  Widget _filterChip({required String label, required bool selected, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: selected ? appColor(AppColors.primary) : appColor(AppColors.surface),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: selected ? appColor(AppColors.primary) : appColor(AppColors.border),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: AppTypography.textSm,
            fontWeight: FontWeight.bold,
            color: selected ? appColor(AppColors.onPrimary) : appColor(AppColors.textHeading),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<TransactionRecord> all = defaultTransactions;
    final List<TransactionRecord> visible = _filter == null
        ? all
        : all.where((TransactionRecord t) => t.status == _filter).toList();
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
                    onTap: () => context.go('/home'),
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
                          'Riwayat Setor',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Pantau status penyetoran',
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
                    _filterChips(),
                    const SizedBox(height: AppSpacing.md),
                    if (visible.isEmpty)
                      Text('Belum ada transaksi setoran', style: _descStyle())
                    else ...visible.map(_transactionCard),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterChips() {
    return Wrap(
      spacing: AppSpacing.xs,
      children: [
        for (final String? option in _options)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: _filterChip(
              label: _optionLabels[option] ?? 'Semua',
              selected: _filter == option,
              onTap: () => setState(() => _filter = option),
            ),
          ),
      ],
    );
  }

  Widget _transactionCard(TransactionRecord transaction) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              Text(transaction.code, style: _titleStyle()),
              Text(
                _statusLabels[transaction.status] ?? transaction.status,
                style: _descStyle(),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(findMitraName(transaction.mitraId), style: _descStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(_weightLine(transaction), style: _descStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(_pointsLine(transaction), style: _valueStyle()),
          InkWell(
            onTap: () => context.go('/detail-transaksi/${transaction.id}'),
            child: Text(
              'Lihat Detail',
              style: TextStyle(
                fontSize: AppTypography.textSm,
                fontWeight: FontWeight.w600,
                color: appColor(AppColors.primary),
              ),
          ),
          ),
        ],
      ),
    );
  }
}
