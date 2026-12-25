// HomeView: ringkasan akun, aksi cepat, lokasi mitra, dan produk Tukar Poin
// (mengacu index.html).
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static TextStyle _headingStyle() {
    return TextStyle(
      fontSize: AppTypography.textXl,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _sectionStyle() {
    return TextStyle(
      fontSize: AppTypography.textLg,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _cardTitleStyle() {
    return TextStyle(
      fontSize: AppTypography.textMd,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _cardDescStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      color: appColor(AppColors.textSecondary),
    );
  }

  static Widget _sectionTitle(String title, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xxl,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              title,
              style: _sectionStyle(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          InkWell(
            onTap: onTap ?? () {},
            child: Text(
              'Lihat semua',
              style: TextStyle(
                fontSize: AppTypography.textSm,
                fontWeight: FontWeight.w600,
                color: appColor(AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _summaryCard({
    required String tag,
    required String value,
    required String link,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: appColor(AppColors.primaryTint),
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 12, color: appColor(AppColors.primaryDeep)),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    tag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: AppTypography.textXs,
                      fontWeight: FontWeight.bold,
                      color: appColor(AppColors.primaryDeep),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(value, style: _headingStyle()),
          const SizedBox(height: AppSpacing.sm),
          InkWell(
            onTap: onTap,
            child: Text(
              link,
              style: TextStyle(
                fontSize: AppTypography.textSm,
                fontWeight: FontWeight.w600,
                color: appColor(AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _quickCard({
    required String title,
    required String subtitle,
    required IconData icon,
    String? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: iconColor != null
                  ? appColor(iconColor).withValues(alpha: 0.1)
                  : appColor(AppColors.primaryTint),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              icon,
              size: AppSpacing.xl,
              color: iconColor != null
                  ? appColor(iconColor)
                  : appColor(AppColors.primary),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: _cardTitleStyle()),
                const SizedBox(height: 2),
                Text(subtitle, style: _cardDescStyle()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _mitraCard({
    required String name,
    required String address,
    required String distance,
  }) {
    return Container(
      width: 212,
      margin: const EdgeInsets.only(right: AppSpacing.md),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: appColor(AppColors.primaryTint),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
            ),
            child: Icon(
              Icons.store,
              size: 40,
              color: appColor(AppColors.primary).withValues(alpha: 0.5),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: _cardTitleStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  address,
                  style: _cardDescStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      distance,
                      style: TextStyle(
                        fontSize: AppTypography.textSm,
                        fontWeight: FontWeight.bold,
                        color: appColor(AppColors.primary),
                      ),
                    ),
                    PupopPillButton(label: 'Lihat'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _productCard({
    required String title,
    required String desc,
    required String price,
    String? badge,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 72,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: appColor(AppColors.primaryTint),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppRadius.lg),
                  ),
                ),
                child: Icon(
                  Icons.redeem,
                  size: 32,
                  color: appColor(AppColors.primary).withValues(alpha: 0.5),
                ),
              ),
              if (badge != null)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: appColor(AppColors.primaryDeep),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      badge,
                      style: TextStyle(
                        fontSize: AppTypography.textXs,
                        fontWeight: FontWeight.bold,
                        color: appColor(AppColors.onPrimary),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: _cardTitleStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: _cardDescStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        price,
                        style: TextStyle(
                          fontSize: AppTypography.textSm,
                          fontWeight: FontWeight.bold,
                          color: appColor(AppColors.textHeading),
                        ),
                      ),
                    ),
                    PupopPillButton(label: 'Tukar'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerAction(BuildContext context) {
    return Stack(
      children: [
        InkWell(
          onTap: () => context.go('/notifications'),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: appColor(AppColors.primary).withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_none,
              size: AppSpacing.xl,
              color: appColor(AppColors.onPrimary),
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: appColor(AppColors.danger),
              shape: BoxShape.circle,
              border: Border.all(
                color: appColor(AppColors.primary),
                width: 1.5,
              ),
            ),
            child: Text(
              '3',
              style: TextStyle(
                fontSize: AppTypography.textXs,
                fontWeight: FontWeight.bold,
                color: appColor(AppColors.onPrimary),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Header
          Column(
            children: [
              PupopHeroHeader(
                trailingAction: _headerAction(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Hallo, Vicent',
                      style: _headingStyle().copyWith(
                        color: appColor(AppColors.onPrimary),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Mau setor popok hari ini?',
                      style: _cardDescStyle().copyWith(
                        color: appColor(AppColors.onPrimary)
                            .withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Content starts at bottom of hero header (no negative overlap)
          // but summary cards get a small top offset so their tag pill stays visible.
          Positioned.fill(
            top: AppConstants.heroHeaderHeight,
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: AppConstants.bottomNavHeight + AppSpacing.xxl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppRadius.header,
                      AppSpacing.lg,
                      0,
                    ),
                    child: Row(
                      children: [
                        Flexible(
                          child: _summaryCard(
                            tag: 'Poin Anda',
                            value: '8.000',
                            link: 'Tukar Poin',
                            icon: Icons.stars,
                            onTap: () => context.go('/penukaran'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Flexible(
                          child: _summaryCard(
                            tag: 'Total Popok',
                            value: '10 Kg',
                            link: 'Popok disetor',
                            icon: Icons.recycling,
                            onTap: () => context.go('/setor-popok'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _sectionTitle('Aksi Cepat'),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => context.go('/setor-popok'),
                            child: _quickCard(
                              title: 'Setor Popok',
                              subtitle: 'Setor Sekarang',
                              icon: Icons.check_circle_outline,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: InkWell(
                            onTap: () => context.go('/penukaran'),
                            child: _quickCard(
                              title: 'Penukaran',
                              subtitle: 'Jadikan Poin',
                              icon: Icons.stars_outlined,
                              iconColor: AppColors.warning,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _sectionTitle('Lokasi Mitra'),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: Row(
                      children: [
                        _mitraCard(
                          name: 'Mitra 1 – Sudimoro',
                          address: 'Jl. In dulu aja, No. 69,',
                          distance: '1.2 km',
                        ),
                        _mitraCard(
                          name: 'Mitra 2 – Blimbing',
                          address: 'Jl. Utama No. 12',
                          distance: '2.5 km',
                        ),
                        _mitraCard(
                          name: 'Mitra 3 – Klojen',
                          address: 'Pasar Besar No. 5',
                          distance: '3.1 km',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _sectionTitle('Tukar Poin'),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: AppSpacing.md,
                      crossAxisSpacing: AppSpacing.md,
                      childAspectRatio: 0.7,
                      children: [
                        _productCard(
                          title: 'Sabun Mandi Bayi',
                          desc: 'Lembut untuk kulit bayi',
                          price: '500 Poin',
                          badge: 'POPULER',
                        ),
                        _productCard(
                          title: 'Popok Kain',
                          desc: 'Dapat dicuci kembali',
                          price: '1.200 Poin',
                          badge: 'BARU',
                        ),
                        _productCard(
                          title: 'Tisu Basah',
                          desc: 'Isi 50 lembar',
                          price: '300 Poin',
                        ),
                        _productCard(
                          title: 'Minyak Telon',
                          desc: 'Menghangatkan tubuh',
                          price: '750 Poin',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxxl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
