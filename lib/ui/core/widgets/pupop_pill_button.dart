// Widget tombol aksi berpill (.btn-pill di components.css).
// Modifikasi: [full] (--full), [large] (--lg), [split] (space-between).
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';
import 'package:pupop/ui/core/theme/app_radius.dart';

class PupopPillButton extends StatelessWidget {
  const PupopPillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.full = false,
    this.large = false,
    this.split = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool full;
  final bool large;
  final bool split;

  @override
  Widget build(BuildContext context) {
    double fontSize;
    FontWeight fontWeight;
    EdgeInsetsGeometry padding;

    if (full || split) {
      // --full / --split: font-size text-base, bold, padding 14px 20px.
      fontSize = AppTypography.textBase;
      fontWeight = FontWeight.bold;
      padding = const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.md);
    } else if (large) {
      // --lg: font-size text-base, bold, padding 14px 22px.
      fontSize = AppTypography.textBase;
      fontWeight = FontWeight.bold;
      padding = const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.md);
    } else {
      // Base: font-size text-xs, semibold, padding 6px 14px.
      fontSize = AppTypography.textXs;
      fontWeight = FontWeight.w600;
      padding = const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xs);
    }

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          constraints:
              (full || split) ? const BoxConstraints(minWidth: double.infinity) : null,
          padding: padding,
          decoration: BoxDecoration(
            color: appColor(AppColors.primary),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: split
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: fontSize,
                        fontWeight: fontWeight,
                        color: appColor(AppColors.onPrimary),
                      ),
                    ),
                  ],
                )
              : Text(
                  label,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                    color: appColor(AppColors.onPrimary),
                  ),
                ),
        ),
      ),
    );
  }
}
