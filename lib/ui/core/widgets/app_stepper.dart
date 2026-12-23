// Indikator langkah (1/3 -> 3/3) untuk form multi-step (Mitra register).
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';

class AppStepper extends StatelessWidget {
  const AppStepper({
    super.key,
    required this.current,
    required this.total,
    this.title,
  });

  final int current;
  final int total;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final double progress = total > 0 ? current / total : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Langkah $current/$total',
              style: TextStyle(
                fontSize: AppTypography.textSm,
                fontWeight: FontWeight.w600,
                color: appColor(AppColors.textPrimary),
              ),
            ),
            Text(
              '$current/$total',
              style: TextStyle(
                fontSize: AppTypography.textSm,
                fontWeight: FontWeight.w600,
                color: appColor(AppColors.textSecondary),
              ),
            ),
          ],
        ),
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              title!,
              style: TextStyle(
                fontSize: AppTypography.textXs,
                color: appColor(AppColors.textSecondary),
              ),
            ),
          ),
        LinearProgressIndicator(
          value: progress,
          minHeight: AppSpacing.xs,
          color: appColor(AppColors.primary),
          backgroundColor: appColor(AppColors.border),
        ),
      ],
    );
  }
}
