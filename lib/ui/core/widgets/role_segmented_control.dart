// RoleSegmentedControl (.segmented / .role-tab di components.css dan register.html).
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';
import 'package:pupop/ui/core/theme/app_radius.dart';

class RoleSegmentedControl extends StatelessWidget {
  const RoleSegmentedControl({
    super.key,
    required this.selectedRole,
    required this.onChanged,
    this.disabled = false,
  });

  static const List<String> roles = <String>['User', 'Mitra'];

  final String selectedRole;
  final ValueChanged<String>? onChanged;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.xl),
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: appColor(AppColors.primaryTint),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        children: [
          for (final role in roles)
            Expanded(
              child: _RoleSegmentedTabButton(
                label: role,
                selected: role == selectedRole,
                disabled: disabled,
                onTap: () => onChanged?.call(role),
              ),
            ),
        ],
      ),
    );
  }
}

class _RoleSegmentedTabButton extends StatelessWidget {
  const _RoleSegmentedTabButton({
    required this.label,
    required this.selected,
    required this.disabled,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool disabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget button = InkWell(
      onTap: disabled ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: AppSpacing.md,
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? appColor(AppColors.primary) : null,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: AppTypography.textSm,
            fontWeight: selected ? FontWeight.bold : FontWeight.w600,
            color: selected
                ? appColor(AppColors.onPrimary)
                : appColor(AppColors.textPrimary),
          ),
        ),
      ),
    );

    if (disabled) {
      return Opacity(opacity: 0.45, child: button);
    }
    return button;
  }
}
