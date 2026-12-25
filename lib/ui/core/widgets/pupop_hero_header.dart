// PupopHeroHeader: header hero dengan lengkung di bawah (sesuai .hero-header).
// Variasi compact mengurangi padding bawah; tinggi minimal tetap heroHeaderHeight.
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';

class PupopHeroHeader extends StatelessWidget {
  const PupopHeroHeader({
    super.key,
    required this.child,
    this.compact = false,
  });

  final Widget child;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: AppConstants.heroHeaderHeight),
      padding: compact ? const EdgeInsets.only(bottom: AppSpacing.lg) : const EdgeInsets.only(bottom: AppSpacing.xl),
      decoration: BoxDecoration(
        color: appColor(AppColors.primary),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.header),
        ),
      ),
      child: child,
    );
  }
}
