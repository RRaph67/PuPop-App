// SetorPopokView: input berat (preset 5/15/25/30 Kg), syarat kebersihan,
// info lokasi mitra, perkiraan poin (mengacu setor-popok.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_callout.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_providers.dart';

class SetorPopokView extends ConsumerWidget {
  const SetorPopokView({super.key});

  static const List<double> _presets = <double>[5, 15, 25, 30];
  static const List<String> _cleanlinessRules = <String>[
    'Bersihkan kotoran padat sebelum popok dilipat.',
    'Gulung rapi dan rekatkan perekat popok.',
    'Kemas dalam kantong plastik tertutup agar higienis.',
  ];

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

  static TextStyle _linkStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.w600,
      color: appColor(AppColors.primary),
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(setorPopokProvider);
    final double weightKg = state.draftWeightKg;
    final int estimatedPoints = estimatePointsForWeight(weightKg);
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
                          'Setor Popok',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Setor popokmu disini',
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
                    _pointsBanner(context),
                    const SizedBox(height: AppSpacing.md),
                    _weightCard(weightKg, ref),
                    const SizedBox(height: AppSpacing.md),
                    _cleanlinessCard(),
                    const SizedBox(height: AppSpacing.md),
                    _locationCard(context),
                    const SizedBox(height: AppSpacing.md),
                    _detailSetorCard(weightKg, estimatedPoints),
                    const SizedBox(height: AppSpacing.xl),
                    PupopPillButton(
                      label: 'Setor Sekarang',
                      full: true,
                      onPressed: () => context.go('/pilih-mitra'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pointsBanner(BuildContext context) {
    return _card(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: appColor(AppColors.primarySoft),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.savings,
                  size: AppSpacing.md,
                  color: appColor(AppColors.primary),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Poin saat ini', style: _descStyle()),
                  Text('8.000 Poin', style: _valueStyle()),
                ],
              ),
            ],
          ),
          InkWell(
            onTap: () => context.go('/penukaran'),
            child: Text('Tukar →', style: _linkStyle()),
          ),
        ],
      ),
    );
  }

  Widget _weightCard(double weightKg, WidgetRef ref) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Masukan Jumlah Popok', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              Text('${_formatAmount(weightKg)} Kg', style: _valueStyle()),
              const SizedBox(width: AppSpacing.sm),
              Text('Masukan berat popok', style: _descStyle()),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              for (final double preset in _presets)
                Padding(
                  padding: EdgeInsets.only(
                    left: preset == _presets.first ? 0 : AppSpacing.xs,
                  ),
                  child: InkWell(
                    onTap: () => ref
                        .read(setorPopokProvider.notifier)
                        .setDraftWeight(preset),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: preset == weightKg
                            ? appColor(AppColors.primary)
                            : appColor(AppColors.surface),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        border: Border.all(
                          color: preset == weightKg
                              ? appColor(AppColors.primary)
                              : appColor(AppColors.border),
                        ),
                      ),
                      child: Text(
                        '$preset',
                        style: TextStyle(
                          fontSize: AppTypography.textSm,
                          fontWeight: FontWeight.bold,
                          color: preset == weightKg
                              ? appColor(AppColors.onPrimary)
                              : appColor(AppColors.textHeading),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cleanlinessCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Syarat Kebersihan Setoran', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          ..._cleanlinessRules.map(
            (String rule) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                children: [
                  Icon(
                    Icons.check,
                    size: AppSpacing.md,
                    color: appColor(AppColors.primary),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(rule, style: _descStyle())),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _locationCard(BuildContext context) {
    return _card(
      child: Row(
        children: [
          Icon(
            Icons.map,
            size: AppSpacing.xl,
            color: appColor(AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Lokasi Mitra', style: _sectionStyle()),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Jl. In dulu aja, No. 69, Bekasi Utara',
                  style: _descStyle(),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('1.2 km', style: _descStyle()),
              PupopPillButton(
                label: 'Pilih Lokasi',
                onPressed: () => context.go('/pilih-mitra'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _detailSetorCard(double weightKg, int estimatedPoints) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Detail Setor', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Jumlah setor popok',
                  style: _descStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text('${_formatAmount(weightKg)} Kg', style: _valueStyle()),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          PupopCallout(
            message: 'Kamu akan mendapat $estimatedPoints Poin dari setor ini',
            accent: PupopCalloutAccent.info,
          ),
        ],
      ),
    );
  }

  static String _formatAmount(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }
}
