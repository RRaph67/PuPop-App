// PupopHeroHeader: header utama berbentuk curva bawah (prototype .hero-header).
// Menyediakan slot trailingAction (mis. tombol notifikasi + indikator unread)
// dan mode compact (header ringkas untuk tab shell).
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';

class PupopHeroHeader extends StatelessWidget {
  const PupopHeroHeader({
    super.key,
    required this.child,
    this.trailingAction,
    this.compact = false,
  });

  final Widget child;
  final Widget? trailingAction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          minHeight: AppConstants.heroHeaderHeight,
        ),
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          compact ? AppSpacing.lg : AppSpacing.xl,
        ),
        decoration: BoxDecoration(
          color: appColor(AppColors.primary),
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(AppRadius.header),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: child),
            if (trailingAction != null) ...[
              const SizedBox(width: AppSpacing.md),
              trailingAction!,
            ],
          ],
        ),
      ),
    );
  }
}
