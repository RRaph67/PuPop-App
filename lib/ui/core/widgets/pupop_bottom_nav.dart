// PupopBottomNav: navigasi utama berbasis bottomNavHeight (68.0).
// Tab: Beranda, Tukar, Riwayat, Profil.
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';

class PupopBottomNav extends StatelessWidget {
  const PupopBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<String> labels = <String>[
    'Beranda',
    'Tukar',
    'Riwayat',
    'Profil',
  ];

  final int currentIndex;
  final ValueChanged<int> onTap;

  IconData _iconFor(int index) {
    switch (index) {
      case 0:
        return Icons.home;
      case 1:
        return Icons.swap_horiz;
      case 2:
        return Icons.history;
      default:
        return Icons.person;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppConstants.bottomNavHeight,
      color: appColor(AppColors.surface),
      child: Row(
        children: [
          for (int i = 0; i < labels.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _iconFor(i),
                        size: AppSpacing.xs + 12,
                        color: i == currentIndex
                            ? appColor(AppColors.primary)
                            : appColor(AppColors.iconMuted),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        labels[i],
                        style: TextStyle(
                          fontSize: AppTypography.textXs,
                          fontWeight: i == currentIndex
                              ? FontWeight.bold
                              : FontWeight.w600,
                          color: i == currentIndex
                              ? appColor(AppColors.primary)
                              : appColor(AppColors.textSecondary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
