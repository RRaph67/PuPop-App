// ProfileView: data pengguna, kartu pesanan, menu (Analisis & Dampak,
// Edit Profile, Edit Alamat, FAQ) dan logout dengan konfirmasi
// (mengacu profile.html).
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
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _userCard(profile),
                        const SizedBox(height: AppSpacing.md),
                        _ordersCard(context),
                        const SizedBox(height: AppSpacing.md),
                        _menuCard(context, ref),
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

  Widget _userCard(UserProfile profile) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _formatThousand(profile.pointsBalance),
                        style: _valueStyle(),
                      ),
                      Text('Poin Saya', style: _descStyle()),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_formatWeight(profile.totalWeightKg)} Kg',
                        style: _valueStyle(),
                      ),
                      Text('Setor Popok', style: _descStyle()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
      ),
    );
  }

  static String _formatThousand(int value) {
    final digits = value.toString();
    final buffer = StringBuffer();
    for (int index = 0; index < digits.length; index++) {
      buffer.write(digits[index]);
      if (index < digits.length - 1 && (digits.length - index - 1) % 3 == 0) {
        buffer.write('.');
      }
    }
    return buffer.toString();
  }

  static String _formatWeight(double value) {
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }

  Widget _ordersCard(BuildContext context) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  'Pesanan Saya',
                  style: _sectionStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              InkWell(
                onTap: () => context.go('/pesanan-saya'),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Lihat Riwayat', style: _descStyle()),
                    const SizedBox(width: AppSpacing.xs),
                    Icon(
                      Icons.chevron_right,
                      size: AppSpacing.sm,
                      color: appColor(AppColors.iconMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: _orderStep(
                  icon: Icons.receipt_long_outlined,
                  label: 'Belum Bayar',
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 1,
                child: _orderStep(icon: Icons.recycling, label: 'Dikemas'),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 1,
                child: _orderStep(
                  icon: Icons.history_outlined,
                  label: 'Dikirim',
                  badge: '1',
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 1,
                child: _orderStep(
                  icon: Icons.check_circle_outline,
                  label: 'Selesai',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: appColor(AppColors.primarySoft),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Kurir menuju rumah', style: _sectionStyle()),
                      const SizedBox(height: AppSpacing.xs),
                      Text('Estimasi tiba 25–35 menit', style: _descStyle()),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Icon(
                  Icons.chevron_right,
                  size: AppSpacing.xl,
                  color: appColor(AppColors.iconMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderStep({
    required IconData icon,
    required String label,
    String? badge,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: appColor(AppColors.primaryTint),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(
            icon,
            size: AppSpacing.md,
            color: appColor(AppColors.primaryDeep),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          style: _descStyle(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (badge != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(badge, style: _valueStyle()),
        ],
      ],
    );
  }

  Widget _menuCard(BuildContext context, WidgetRef ref) {
    final List<Widget> items = _menuItems(context, ref);
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int index = 0; index < items.length; index++) ...[
            items[index],
            if (index < items.length - 1)
              SizedBox(
                width: double.infinity,
                height: AppSpacing.xs,
                child: Container(height: 1, color: appColor(AppColors.border)),
              ),
          ],
        ],
      ),
    );
  }

  List<Widget> _menuItems(BuildContext context, WidgetRef ref) {
    return <Widget>[
      _menuItem(
        context,
        'Analisis & Dampak',
        'Kontribusi setoran popokmu',
        () => context.go('/impact-analysis'),
        Icons.stars,
      ),
      _menuItem(
        context,
        'Edit Profile',
        'Detail Informasi Pengguna',
        () => context.go('/edit-profile'),
        Icons.person_outline,
      ),
      _menuItem(
        context,
        'Edit Alamat',
        'Kelola alamat pengiriman',
        () => context.go('/edit-alamat'),
        Icons.location_on_outlined,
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
        danger: true,
      ),
    ];
  }

  Widget _menuItem(
    BuildContext context,
    String title,
    String subtitle,
    VoidCallback onTap,
    IconData leadingIcon, {
    bool danger = false,
  }) {
    final Color iconColor = danger
        ? appColor(AppColors.danger)
        : appColor(AppColors.primaryDeep);
    final Color chevronColor = danger
        ? appColor(AppColors.danger)
        : appColor(AppColors.iconMuted);
    return InkWell(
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
                color: danger
                    ? appColor(AppColors.dangerSoft)
                    : appColor(AppColors.primarySoft),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(leadingIcon, size: AppSpacing.md, color: iconColor),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: AppTypography.textLg,
                      fontWeight: FontWeight.bold,
                      color: danger
                          ? appColor(AppColors.danger)
                          : appColor(AppColors.textHeading),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(subtitle, style: _descStyle()),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Icon(Icons.chevron_right, size: AppSpacing.xl, color: chevronColor),
          ],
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
