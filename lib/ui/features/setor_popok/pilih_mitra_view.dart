// PilihMitraView: daftar mitra dengan filter Semua / Sedang Buka / Terdekat
// (mengacu pilih-mitra.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_providers.dart';
import 'package:pupop/domain/entities/mitra_point.dart';

class PilihMitraView extends ConsumerStatefulWidget {
  const PilihMitraView({super.key});

  @override
  ConsumerState<PilihMitraView> createState() => _PilihMitraViewState();
}

class _PilihMitraViewState extends ConsumerState<PilihMitraView> {
  // null = Semua, 'open' = Sedang Buka, 'near' = Terdekat.
  String? _filter;

  List<MitraPoint> _filteredMitraPoints(List<MitraPoint> points) {
    if (_filter == 'open') {
      return points
          .where((MitraPoint mitra) => mitra.status == 'Buka')
          .toList();
    }
    if (_filter == 'near') {
      return points
          .where((MitraPoint mitra) => mitra.distanceKm <= 2.4)
          .toList();
    }
    return points;
  }

  static TextStyle _titleStyle() {
    return TextStyle(
      fontSize: AppTypography.textMd,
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

  static String _formatDistance(double distanceKm) {
    return distanceKm.toStringAsFixed(1).replaceAll('.', ',');
  }

  static String _formatHours(MitraPoint mitra) {
    if (mitra.openHour == 0 || mitra.closeHour == 0) {
      return 'Tutup';
    }
    return '${mitra.openHour}:00 – ${mitra.closeHour}:00 WIB';
  }

  static String _formatCapacity(MitraPoint mitra) {
    if (mitra.capacityTotal == 0) {
      return 'Kapasitas 0 slot';
    }
    final int percent = (mitra.capacityUsed * 100) ~/ mitra.capacityTotal;
    return '$percent% (${mitra.capacityUsed}/${mitra.capacityTotal} slot)';
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(setorPopokProvider);
    final List<MitraPoint> mitraPoints = _filteredMitraPoints(
      state.mitraPoints,
    );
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
                    onTap: () => context.go('/setor-popok'),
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
                          'Tentukan Lokasi Mitra',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Temukan pos setor popok terdekat',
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
                    ...mitraPoints.map(_mitraCard),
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
    final List<String?> options = <String?>[null, 'open', 'near'];
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final String? option in options)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: _filterChip(
              label: option == null
                  ? 'Semua'
                  : option == 'open'
                  ? 'Sedang Buka'
                  : 'Terdekat',
              selected: _filter == option,
              onTap: () => setState(() => _filter = option),
            ),
          ),
      ],
    );
  }

  Widget _filterChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: selected
              ? appColor(AppColors.primary)
              : appColor(AppColors.surface),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: selected
                ? appColor(AppColors.primary)
                : appColor(AppColors.border),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: AppTypography.textSm,
            fontWeight: FontWeight.bold,
            color: selected
                ? appColor(AppColors.onPrimary)
                : appColor(AppColors.textHeading),
          ),
        ),
      ),
    );
  }

  Widget _mitraCard(MitraPoint mitra) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(mitra.name, style: _titleStyle())),
              Text(mitra.status, style: _descStyle()),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(mitra.address ?? '-', style: _descStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${_formatDistance(mitra.distanceKm)} • ${_formatHours(mitra)}',
            style: _descStyle(),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Kapasitas tersedia ${_formatCapacity(mitra)}',
            style: _descStyle(),
          ),
          const SizedBox(height: AppSpacing.md),
          PupopPillButton(
            label: mitra.status == 'Buka'
                ? 'Konfirmasi Mitra'
                : 'Mitra dipilih',
            onPressed: mitra.status == 'Buka'
                ? () => context.go('/detail-mitra/${mitra.id}')
                : null,
          ),
        ],
      ),
    );
  }
}
