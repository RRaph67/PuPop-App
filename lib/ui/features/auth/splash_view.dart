// SplashView: cek session lokal, lalu arahkan ke Onboarding / Home placeholder.
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/features/auth/auth_providers.dart';
import 'package:pupop/ui/features/home/home_placeholder.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';

class SplashView extends ConsumerWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Cek session lokal (dummy: hasSessionProvider).
    final bool hasSession = ref.watch(hasSessionProvider);

    if (hasSession) {
      // Ada sesi -> arahkan ke placeholder Home.
      return const HomePlaceholderView();
    }

    return _buildSplashUi(context);
  }
}

Widget _buildSplashUi(BuildContext context) {
  return Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('💧'),
          Text(
            'PuPop',
            style: TextStyle(
              fontSize: AppTypography.displaySm,
              fontWeight: FontWeight.bold,
              color: appColor(AppColors.textHeading),
            ),
          ),
          Text(
            'Ubah Pupuk jadi Popok',
            style: TextStyle(
              fontSize: AppTypography.textLg,
              color: appColor(AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          PupopPillButton(
            label: 'Lanjut ke Onboarding',
            onPressed: () => context.go('/onboarding'),
          ),
        ],
      ),
    ),
  );
}
