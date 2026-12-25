// ProfileView: data pengguna, menu (Edit Profil, Edit Alamat, Pesanan Saya,
// Riwayat Setor, FAQ) dan logout dengan konfirmasi (mengacu profile.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/features/auth/auth_providers.dart';
import 'package:pupop/ui/features/profile/profile_providers.dart';
import 'package:pupop/domain/entities/user_profile.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  static TextStyle _sectionStyle() {
    return TextStyle(
      fontSize: AppTypography.textLg,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _descStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      color: appColor(AppColors.textSecondary),
    );
  }

  static TextStyle _valueStyle() {
    return TextStyle(
      fontSize: AppTypography.textLg,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final UserProfile profile = ref.watch(userProfileProvider);
    return Scaffold(
      body: Container(
        color: appColor(AppColors.background),
        child: Column(
          children: [
            PupopHeroHeader(
              compact: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile',
                    style: TextStyle(
                      fontSize: AppTypography.displaySm,
                      fontWeight: FontWeight.bold,
                      color: appColor(AppColors.onPrimary),
                    ),
                  ),
                  Text(
                    'Informasi Pengguna',
                    style: TextStyle(
                      fontSize: AppTypography.textSm,
                      color: appColor(AppColors.primaryTint),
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
                  AppConstants.bottomNavHeight + AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _userCard(profile),
                    const SizedBox(height: AppSpacing.md),
                    ..._menuItems(context, ref),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _userCard(UserProfile profile) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: appColor(AppColors.primarySoft),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  'NP',
                  style: TextStyle(
                    fontSize: AppTypography.textLg,
                    fontWeight: FontWeight.bold,
                    color: appColor(AppColors.primaryDeep),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.name,
                      style: _sectionStyle(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      profile.email,
                      style: _descStyle(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      profile.phone,
                      style: _descStyle(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Icon(
                Icons.chevron_right,
                size: AppSpacing.xl,
                color: appColor(AppColors.iconMuted),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Poin Saya',
                    style: _descStyle(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('${profile.pointsBalance} Poin', style: _valueStyle()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Total Popok',
                    style: _descStyle(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '${_formatWeight(profile.totalWeightKg)} Kg',
                  style: _valueStyle(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _formatWeight(double value) {
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }

  List<Widget> _menuItems(BuildContext context, WidgetRef ref) {
    return <Widget>[
      _menuItem(
        context,
        'Edit Profil',
        'Detail Informasi Pengguna',
        () => context.go('/edit-profile'),
        Icons.person_outline,
      ),
      _menuItem(
        context,
        'Alamat Saya',
        'Kelola alamat pengiriman',
        () => context.go('/edit-alamat'),
        Icons.location_on_outlined,
      ),
      _menuItem(
        context,
        'Pesanan Saya',
        'Detail status pesanan',
        () => context.go('/pesanan-saya'),
        Icons.receipt_long_outlined,
      ),
      _menuItem(
        context,
        'Riwayat Setor',
        'Pantau status penyetoran',
        () => context.go('/riwayat-setor'),
        Icons.history_outlined,
      ),
      _menuItem(
        context,
        'FAQ',
        'Informasi sering yang ditanyakan',
        () => context.go('/faq'),
        Icons.help_outline,
      ),
      _menuItem(
        context,
        'Keluar',
        'Logout dari akun ini',
        () => _confirmLogout(context, ref),
        Icons.logout,
      ),
    ];
  }

  Widget _menuItem(
    BuildContext context,
    String title,
    String subtitle,
    VoidCallback onTap,
    IconData leadingIcon,
  ) {
    return _card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: appColor(AppColors.primarySoft),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(
                  leadingIcon,
                  size: AppSpacing.md,
                  color: appColor(AppColors.primaryDeep),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: _sectionStyle()),
                    const SizedBox(height: 2),
                    Text(subtitle, style: _descStyle()),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Icon(
                Icons.chevron_right,
                size: AppSpacing.xl,
                color: appColor(AppColors.iconMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context, WidgetRef ref) {
    showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Keluar dari Akun?'),
          content: const Text(
            'Kamu perlu masuk kembali dengan akun nadia.putri@email.id untuk melihat Poin dan riwayat setoranmu.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Keluar'),
            ),
          ],
        );
      },
    ).then((bool? result) {
      if (result == true) {
        ref.read(hasSessionProvider.notifier).clearSession();
        if (context.mounted) {
          context.go('/login');
        }
      }
    });
  }
}
