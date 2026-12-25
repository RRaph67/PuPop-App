// ForgotPasswordView: input email/HP -> stub sukses (link pemulihan).
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final TextEditingController _identifierController = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _identifierController.dispose();
    super.dispose();
  }

  static TextStyle _labelStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.w600,
      color: appColor(AppColors.textHeading),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: appColor(AppColors.background),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lupa Kata Sandi',
                    style: TextStyle(
                      fontSize: AppTypography.displaySm,
                      fontWeight: FontWeight.bold,
                      color: appColor(AppColors.textHeading),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Masukkan email atau nomor HP Anda.',
                    style: TextStyle(
                      fontSize: AppTypography.textSm,
                      color: appColor(AppColors.textSecondary),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Email atau Nomor HP', style: _labelStyle()),
                  TextField(
                    controller: _identifierController,
                    decoration: const InputDecoration(
                      hintText: 'contoh@email.com atau 0812xxxx',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  PupopPillButton(
                    label: 'Kirim Reset',
                    full: true,
                    onPressed: () {
                      setState(() {
                        _sent = true;
                      });
                    },
                  ),
                  if (_sent) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Jika email/nomor HP terdaftar, link pemulihan dikirim.',
                      style: TextStyle(
                        fontSize: AppTypography.textSm,
                        color: appColor(AppColors.success),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
