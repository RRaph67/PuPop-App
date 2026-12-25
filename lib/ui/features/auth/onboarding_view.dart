// OnboardingView: 3 slide, tombol Lewati / Lanjut / Mulai (sesuai docs/APP_FLOW.md).
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_radius.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  static const List<String> _titles = <String>[
    'Kumpul Popok Bekas Lebih Rapi, Tidak Lagi Menumpuk',
    'Pengelolaan Sampah Lebih Terukur & Tercatat Transparan',
    'Wujudkan Aksi Bersih Bersama untuk Lingkungan Lebih Sehat',
  ];

  static const List<String> _descs = <String>[
    'Pisahkan dan setorkan popok bekas lewat titik kumpul atau penjemputan terjadwal dengan alur yang lebih tertib.',
    'Pantau proses penimbangan, scan QR, hingga status setoran dan pencairan mitra dalam satu sistem.',
    'Gabung untuk mengurangi limbah lingkungan dan menjaga kebersihan sekitar.',
  ];

  int _index = 0;

  static TextStyle _headingStyle(String text) {
    return TextStyle(
      fontSize: AppTypography.displaySm,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _descStyle(String text) {
    return TextStyle(
      fontSize: AppTypography.textMd,
      color: appColor(AppColors.textSecondary),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool last = _index == _titles.length - 1;
    return Scaffold(
      body: Container(
        color: appColor(AppColors.background),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _titles[_index],
                            style: _headingStyle(_titles[_index]),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            _descs[_index],
                            style: _descStyle(_descs[_index]),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (int i = 0; i < _titles.length; i++)
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: i == 0 ? 0 : AppSpacing.sm,
                                  ),
                                  child: Container(
                                    width: AppSpacing.xs,
                                    height: AppSpacing.xs,
                                    decoration: BoxDecoration(
                                      color: i == _index
                                          ? appColor(AppColors.primary)
                                          : appColor(AppColors.border),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.pill,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PupopPillButton(
                      label: 'Lewati',
                      full: true,
                      onPressed: () => context.go('/login'),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    PupopPillButton(
                      label: last ? 'Mulai' : 'Lanjut',
                      full: true,
                      onPressed: () {
                        if (last) {
                          context.go('/login');
                        } else {
                          setState(() {
                            _index += 1;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
