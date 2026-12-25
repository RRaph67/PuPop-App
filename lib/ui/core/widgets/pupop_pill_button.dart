// Widget tombol aksi berpill (.btn-pill di components.css).
// Varian: [full] (--full), [large] (--lg).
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
  });

  final String label;
  final VoidCallback? onPressed;
  final bool full;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final bool expand = full || large;
    final double fontSize;
    final FontWeight fontWeight;
    final EdgeInsetsGeometry padding;

    if (expand) {
      // --full / --lg: font-size text-base, bold.
      fontSize = AppTypography.textBase;
      fontWeight = FontWeight.bold;
      // --lg memakai padding 14px 22px; --full memakai padding 14px 20px.
      padding = EdgeInsets.symmetric(
        horizontal: full ? AppSpacing.xl : AppSpacing.xl + AppSpacing.xs,
        vertical: AppSpacing.md,
      );
    } else {
      // Base: font-size text-xs, semibold, padding 6px 14px.
      fontSize = AppTypography.textXs;
      fontWeight = FontWeight.w600;
      padding = const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      );
    }

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          constraints: full
              ? const BoxConstraints(minWidth: double.infinity)
              : null,
          padding: padding,
          decoration: BoxDecoration(
            color: appColor(AppColors.primary),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Text(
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
