// HomeView: ringkasan akun, aksi cepat, lokasi mitra, dan produk Tukar Poin
// (mengacu index.html).
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const double _mediaMitraHeight = 98;
  static const double _mediaProductHeight = 120;

  static TextStyle _sectionTitleStyle() {
    return TextStyle(
      fontSize: AppTypography.textBase,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _sectionLinkStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.w600,
      color: appColor(AppColors.primary),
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
      fontSize: AppTypography.textXs,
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

  static TextStyle _linkStyle() {
    return TextStyle(
      fontSize: AppTypography.textXs,
      fontWeight: FontWeight.w600,
      color: appColor(AppColors.primary),
    );
  }

  static Widget _summaryCard({
    required String tag,
    required String value,
    required String link,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            decoration: BoxDecoration(
              color: appColor(AppColors.primarySoft),
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 12, color: appColor(AppColors.primaryText)),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    tag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: AppTypography.textXs,
                      fontWeight: FontWeight.w500,
                      color: appColor(AppColors.primaryText),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(value, style: _valueStyle()),
          const SizedBox(height: AppSpacing.xs),
          InkWell(
            onTap: onTap,
            child: Text(link, style: _linkStyle()),
          ),
        ],
      ),
    );
  }

  static Widget _quickCard({
    required String title,
    required String subtitle,
    required IconData icon,
    bool orange = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: appColor(AppColors.surface),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: orange
                    ? appColor(AppColors.warningSoft)
                    : appColor(AppColors.primaryTint),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                icon,
                size: 20,
                color: orange
                    ? appColor(AppColors.warning)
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
      ),
    );
  }

  static Widget _sectionHeader(
    String title, {
    String? actionLabel,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              title,
              style: _sectionTitleStyle(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (actionLabel != null)
            InkWell(
              onTap: onTap ?? () {},
              child: Text(actionLabel, style: _sectionLinkStyle()),
            ),
        ],
      ),
    );
  }

  static Widget _mitraCard({
    required String name,
    required String address,
    required String distance,
    VoidCallback? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: _mediaMitraHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              color: appColor(AppColors.primaryTint),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              Icons.home,
              size: 40,
              color: appColor(AppColors.primary).withValues(alpha: 0.5),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: _cardTitleStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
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
                    Flexible(
                      child: Text(
                        distance,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: AppTypography.textSm,
                          fontWeight: FontWeight.bold,
                          color: appColor(AppColors.primary),
                        ),
                      ),
                    ),
                    if (onTap != null)
                      PupopPillButton(label: 'Lihat', onPressed: onTap),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static const int _maxDescChars = 30;

  static String _truncateDesc(String desc) {
    if (desc.length <= _maxDescChars) return desc;
    return '${desc.substring(0, _maxDescChars)}...';
  }

  static Widget _productCard({
    required String title,
    required String desc,
    required String price,
    String? badge,
    VoidCallback? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: _mediaProductHeight,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: appColor(AppColors.primaryTint),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(
                  Icons.swap_horiz,
                  size: 40,
                  color: appColor(AppColors.primary).withValues(alpha: 0.5),
                ),
              ),
              if (badge != null)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: badge == 'POPULER'
                          ? appColor(AppColors.danger)
                          : appColor(AppColors.warning),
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
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: _cardTitleStyle(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(_truncateDesc(desc), style: _cardDescStyle()),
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
                    if (onTap != null)
                      PupopPillButton(label: 'Tukar', onPressed: onTap),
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
      clipBehavior: Clip.none,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            InkWell(
              onTap: () => context.go('/notifications'),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: appColor(AppColors.onPrimary).withValues(alpha: 0.24),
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
                width: AppSpacing.sm,
                height: AppSpacing.sm,
                decoration: BoxDecoration(
                  color: appColor(AppColors.danger),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appColor(AppColors.primary),
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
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
              trailingAction: _headerAction(context),
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Hallo, Vicent',
                          style: TextStyle(
                            fontSize: AppTypography.textXl,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text('💧'),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Mau setor popok hari ini?',
                      style: TextStyle(
                        fontSize: AppTypography.textSm,
                        color: appColor(AppColors.onPrimary)
                            .withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  top: AppSpacing.xl,
                  bottom: AppConstants.bottomNavHeight + AppSpacing.xxl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: _summaryCard(
                                  tag: 'Poin Anda',
                                  value: '8.000',
                                  link: 'Tukar Poin',
                                  icon: Icons.stars,
                                  onTap: () => context.go('/penukaran'),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: _summaryCard(
                                  tag: 'Total Popok',
                                  value: '10 Kilo Gram',
                                  link: 'Popok disetor',
                                  icon: Icons.recycling,
                                  onTap: () => context.go('/riwayat-setor'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        _sectionHeader('Aksi Cepat'),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: _quickCard(
                                  title: 'Setor Popok',
                                  subtitle: 'Setor Sekarang',
                                  icon: Icons.check_circle_outline,
                                  onTap: () => context.go('/setor-popok'),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: _quickCard(
                                  title: 'Penukaran',
                                  subtitle: 'Jadukan Poin',
                                  icon: Icons.stars_outlined,
                                  orange: true,
                                  onTap: () => context.go('/penukaran'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        _sectionHeader(
                          'Lokasi Mitra',
                          actionLabel: 'Lihat semua',
                          onTap: () => context.go('/pilih-mitra'),
                        ),
                        SizedBox(
                          height: 210,
                          child: PageView(
                            padEnds: false,
                            controller: PageController(viewportFraction: 0.86),
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: AppSpacing.lg,
                                  right: AppSpacing.sm,
                                ),
                                child: _mitraCard(
                                  name: 'Mitra 1 – Sudimoro',
                                  address: 'Jl. In dulu aja, No. 69,',
                                  distance: '1.2 km',
                                  onTap: () => context.go('/detail-mitra/m1'),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: AppSpacing.sm,
                                ),
                                child: _mitraCard(
                                  name: 'Mitra 2 – Blimbing',
                                  address: 'Jl. Utama No. 12',
                                  distance: '2.5 km',
                                  onTap: () => context.go('/detail-mitra/m2'),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: AppSpacing.lg,
                                ),
                                child: _mitraCard(
                                  name: 'Mitra 3 – Klojen',
                                  address: 'Pasar Besar No. 5',
                                  distance: '3.1 km',
                                  onTap: () => context.go('/detail-mitra/m3'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        _sectionHeader(
                          'Tukar Poin',
                          actionLabel: 'Lihat semua',
                          onTap: () => context.go('/penukaran'),
                        ),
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
                            childAspectRatio: 0.5,
                            children: [
                              _productCard(
                                title: 'Sabun Mandi Bayi',
                                desc: 'Tukar coin dari setor popok',
                                price: '500 Poin',
                                badge: 'POPULER',
                                onTap: () => context.go('/detail-produk/p1'),
                              ),
                              _productCard(
                                title: 'Sabun Mandi Bayi',
                                desc: 'Tukar coin dari setor popok',
                                price: '500 Poin',
                                badge: 'POPULER',
                                onTap: () => context.go('/detail-produk/p1'),
                              ),
                              _productCard(
                                title: 'Sabun Mandi Bayi',
                                desc: 'Tukar coin dari setor popok',
                                price: '500 Poin',
                                badge: 'BARU',
                                onTap: () => context.go('/detail-produk/p2'),
                              ),
                              _productCard(
                                title: 'Sabun Mandi Bayi',
                                desc: 'Tukar coin dari setor popok',
                                price: '500 Poin',
                                badge: 'BARU',
                                onTap: () => context.go('/detail-produk/p2'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxxl),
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
