// ImpactAnalysisView: statistik dampak, tren setoran bulanan (bar chart), dan
// estimasi dampak sirkular (mengacu analisis-dampak.html).
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';

class ImpactAnalysisView extends StatelessWidget {
  const ImpactAnalysisView({super.key});

  static const List<String> _barLabels = <String>[
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  static const List<double> _barHeights = <double>[28, 44, 58, 70, 85, 98];
  static const List<String> _contributionLabels = <String>[
    'Kontribusi Kategori Rumah Tangga',
    'Kontribusi Kategori Pertanian',
  ];
  static const List<double> _contributionValues = <double>[65, 35];

  static TextStyle _headingStyle() {
    return TextStyle(
      fontSize: AppTypography.textXl,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _sectionStyle() {
    return TextStyle(
      fontSize: AppTypography.textLg,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _statValueStyle() {
    return TextStyle(
      fontSize: AppTypography.text2xl,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _statLabelStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      color: appColor(AppColors.textSecondary),
    );
  }

  static TextStyle _cardDescStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      color: appColor(AppColors.textSecondary),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.xxl,
        bottom: AppSpacing.sm,
      ),
      child: Text(title, style: _sectionStyle()),
    );
  }

  Widget _statCard({required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: _statLabelStyle()),
          const SizedBox(height: AppSpacing.sm),
          Text(value, style: _statValueStyle()),
        ],
      ),
    );
  }

  Widget _barChartCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tren Setoran Bulanan', style: _headingStyle()),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              for (int i = 0; i < _barLabels.length; i++)
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: _barHeights[i],
                        width: double.infinity,
                        color: i == _barLabels.length - 1
                            ? appColor(AppColors.primary)
                            : appColor(AppColors.primarySoft),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        _barLabels[i],
                        style: TextStyle(
                          fontSize: AppTypography.textXs,
                          color: appColor(AppColors.textSecondary),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _contributionRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  label,
                  style: _cardDescStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '$value%',
                style: TextStyle(
                  fontSize: AppTypography.textSm,
                  fontWeight: FontWeight.w600,
                  color: appColor(AppColors.primaryDeep),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Container(
            height: AppSpacing.sm,
            width: value,
            color: appColor(AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _impactCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Estimasi Dampak Sirkular', style: _headingStyle()),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Pengurangan Limbah Residu',
                  style: _cardDescStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text('15,4 kg', style: _statValueStyle()),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (int i = 0; i < _contributionLabels.length; i++)
            _contributionRow(_contributionLabels[i], _contributionValues[i]),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                          'Analisis & Dampak',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Kontribusi setoran popokmu',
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
                    Row(
                      children: [
                        Expanded(
                          child: _statCard(
                            label: 'Total Berat Setoran',
                            value: '15,4 kg',
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _statCard(
                            label: 'Total Poin Terkumpul',
                            value: '8.270 Poin',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    _sectionTitle('Tren Setoran Bulanan'),
                    const SizedBox(height: AppSpacing.md),
                    _barChartCard(),
                    const SizedBox(height: AppSpacing.xl),
                    _sectionTitle('Estimasi Dampak Sirkular'),
                    const SizedBox(height: AppSpacing.md),
                    _impactCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
