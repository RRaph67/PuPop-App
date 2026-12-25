// LoginView: form unified login (Email atau Nomor HP, Kata Sandi), toggle password,
// opsi "Ingat saya", link Lupa kata sandi & Daftar, aksi Google.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_radius.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _remember = false;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  static TextStyle _labelStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.w600,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _linkStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.w600,
      color: appColor(AppColors.primary),
    );
  }

  static Widget _formLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Text(label, style: _labelStyle()),
    );
  }

  static TextStyle _inputStyle() {
    return TextStyle(
      fontSize: AppTypography.textBase,
      color: appColor(AppColors.textPrimary),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: appColor(AppColors.primary),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.header),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Puppop',
            style: TextStyle(
              fontSize: AppTypography.textBase,
              fontWeight: FontWeight.bold,
              color: appColor(AppColors.onPrimary),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Selamat Datang',
            style: TextStyle(
              fontSize: AppTypography.displaySm,
              fontWeight: FontWeight.bold,
              color: appColor(AppColors.onPrimary),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Kelola popokmu, Hijaukan kotamu',
            style: TextStyle(
              fontSize: AppTypography.textSm,
              color: appColor(AppColors.primaryTint),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: appColor(AppColors.background),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.xl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _formLabel('Email atau Nomor HP'),
                        TextField(
                          controller: _identifierController,
                          decoration: const InputDecoration(
                            hintText: 'contoh@email.com atau 0812xxxx',
                          ),
                          style: _inputStyle(),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _formLabel('Kata Sandi'),
                        TextField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            hintText: 'Masukkan kata sandi',
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          style: _inputStyle(),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Checkbox(
                              value: _remember,
                              onChanged: (bool? value) {
                                setState(() {
                                  _remember = value ?? false;
                                });
                              },
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Flexible(
                              child: Text(
                                'Ingat saya',
                                style: TextStyle(
                                  fontSize: AppTypography.textSm,
                                  color: appColor(AppColors.textSecondary),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.lg),
                            InkWell(
                              onTap: () => context.go('/forgot-password'),
                              child: Text(
                                'Lupa kata sandi?',
                                style: _linkStyle(),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        PupopPillButton(
                          label: 'Masuk',
                          full: true,
                          onPressed: () => context.go('/home'),
                        ),
                        Row(
                          children: [
                            const Expanded(child: Divider()),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.xs,
                              ),
                              child: Text(
                                'atau',
                                style: TextStyle(
                                  fontSize: AppTypography.textSm,
                                  color: appColor(AppColors.textSecondary),
                                ),
                              ),
                            ),
                            const Expanded(child: Divider()),
                          ],
                        ),
                        InkWell(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.lg,
                              vertical: AppSpacing.md,
                            ),
                            decoration: BoxDecoration(
                              color: appColor(AppColors.surface),
                              borderRadius: BorderRadius.circular(
                                AppRadius.pill,
                              ),
                              border: Border.all(
                                color: appColor(AppColors.border),
                              ),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: AppSpacing.xs),
                                  child: Text(
                                    'G',
                                    style: TextStyle(
                                      fontSize: AppTypography.textMd,
                                      fontWeight: FontWeight.bold,
                                      color: appColor(AppColors.primary),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Flexible(
                                  child: Text(
                                    'Lanjutkan dengan Google',
                                    style: TextStyle(
                                      fontSize: AppTypography.textSm,
                                      fontWeight: FontWeight.w600,
                                      color: appColor(AppColors.textHeading),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Belum punya akun?',
                          style: TextStyle(
                            fontSize: AppTypography.textSm,
                            color: appColor(AppColors.textSecondary),
                          ),
                        ),
                        InkWell(
                          onTap: () => context.go('/register'),
                          child: Text('Daftar di sini', style: _linkStyle()),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
