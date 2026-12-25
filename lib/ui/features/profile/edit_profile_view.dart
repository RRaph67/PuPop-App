// EditProfileView: form nama/email/HP + simpan state (mengacu edit-profile.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/profile/profile_providers.dart';
import 'package:pupop/domain/entities/user_profile.dart';

class EditProfileView extends ConsumerStatefulWidget {
  const EditProfileView({super.key});

  @override
  ConsumerState<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends ConsumerState<EditProfileView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final UserProfile profile = ref.read(userProfileProvider);
    _nameController.text = profile.name;
    _emailController.text = profile.email;
    _phoneController.text = profile.phone;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  TextStyle _inputStyle() {
    return TextStyle(
      fontSize: AppTypography.textBase,
      color: appColor(AppColors.textHeading),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: appColor(AppColors.background),
        child: Column(
          children: [
            PupopHeroHeader(
              compact: true,
              child: Row(
                children: [
                  InkWell(
                    onTap: () => context.go('/profile'),
                    child: Icon(
                      Icons.arrow_back,
                      size: AppSpacing.xl,
                      color: appColor(AppColors.onPrimary),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Edit Profile',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Detail informasi & keamanan akun',
                          style: TextStyle(
                            fontSize: AppTypography.textSm,
                            color: appColor(AppColors.primaryTint),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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
                        _inputField(
                          controller: _nameController,
                          label: 'Nama Lengkap',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _inputField(
                          controller: _emailController,
                          label: 'Email',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _inputField(
                          controller: _phoneController,
                          label: 'Nomor HP',
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        PupopPillButton(
                          label: 'Simpan Perubahan',
                          full: true,
                          onPressed: _save,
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

  Widget _inputField({
    required TextEditingController controller,
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _descLabelStyle()),
        const SizedBox(height: AppSpacing.xs),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: label,
            border: InputBorder.none,
          ),
          style: _inputStyle(),
        ),
      ],
    );
  }

  TextStyle _descLabelStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textSecondary),
    );
  }

  void _save() {
    final UserProfile profile = ref.read(userProfileProvider);
    ref
        .read(userProfileProvider.notifier)
        .saveProfile(
          UserProfile(
            id: profile.id,
            name: _nameController.text,
            email: _emailController.text,
            phone: _phoneController.text,
            pointsBalance: profile.pointsBalance,
            totalWeightKg: profile.totalWeightKg,
          ),
        );
    context.go('/profile');
  }
}
