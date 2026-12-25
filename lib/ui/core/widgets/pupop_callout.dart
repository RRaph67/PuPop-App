// Widget puputan informasi/warning (.info-callout, .callout-amber di prototype).
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';
import 'package:pupop/ui/core/theme/app_radius.dart';

enum PupopCalloutAccent { info, warning }

class PupopCallout extends StatelessWidget {
  const PupopCallout({
    super.key,
    required this.message,
    this.accent = PupopCalloutAccent.info,
  });

  final String message;
  final PupopCalloutAccent accent;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    final Color iconColor;
    final String icon;
    if (accent == PupopCalloutAccent.warning) {
      // Akses warning (sesuai .callout-amber di prototype).
      backgroundColor = appColor(AppColors.warningSoft);
      iconColor = appColor(AppColors.warning);
      icon = '⚠️';
    } else {
      // .info-callout: background var(--color-primary-soft).
      backgroundColor = appColor(AppColors.primarySoft);
      iconColor = appColor(AppColors.primaryText);
      icon = 'ℹ️';
    }

    return Container(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: AppTypography.textXs,
                color: iconColor,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
