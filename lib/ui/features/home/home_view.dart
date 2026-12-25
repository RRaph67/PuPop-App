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

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xxl, bottom: AppSpacing.sm),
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
            onTap: () {},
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

  static Widget _summaryCard({required String tag, required String value, required String link, required VoidCallback onTap}) {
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
          Text(tag, style: _cardDescStyle()),
          const SizedBox(height: AppSpacing.sm),
          Text(value, style: _cardTitleStyle()),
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

  static Widget _quickCard({required String title, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.add_circle,
            size: AppSpacing.xxxl,
            color: appColor(AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: _cardTitleStyle()),
                const SizedBox(height: AppSpacing.xs),
                Text(subtitle, style: _cardDescStyle()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _mitraCard({required String name, required String address, required String distance}) {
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
          Text(name, style: _cardTitleStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(address, style: _cardDescStyle()),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  distance,
                  style: _cardDescStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              PupopPillButton(label: 'Lihat'),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _productCard({required String title, required String desc, required String price}) {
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
          Text(title, style: _cardTitleStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(desc, style: _cardDescStyle()),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  price,
                  style: _cardDescStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              PupopPillButton(label: 'Tukar'),
            ],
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
            PupopHeroHeader(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hallo, Vicent',
                          style: _headingStyle(),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Mau setor popok hari ini?',
                          style: _cardDescStyle(),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () => context.go('/notifications'),
                    child: Icon(
                      Icons.notifications,
                      size: AppSpacing.xl,
                      color: appColor(AppColors.onPrimary),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle('Ringkasan Akun'),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(child: _summaryCard(
                          tag: 'Poin Anda',
                          value: '8.000',
                          link: 'Tukar Poin',
                          onTap: () => context.go('/penukaran'),
                        )),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(child: _summaryCard(
                          tag: 'Total Popok',
                          value: '10 Kilo Gram',
                          link: 'Popok disetor',
                          onTap: () => context.go('/setor-popok'),
                        )),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    _sectionTitle('Aksi Cepat'),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => context.go('/setor-popok'),
                            child: _quickCard(title: 'Setor Popok', subtitle: 'Setor Sekarang'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: InkWell(
                            onTap: () => context.go('/penukaran'),
                            child: _quickCard(title: 'Penukaran', subtitle: 'Jadikan Poin'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    _sectionTitle('Lokasi Mitra'),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(child: _mitraCard(name: 'Mitra 1 – Sudimoro', address: 'Jl. In dulu aja, No. 69,', distance: '1.2 km')),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(child: _mitraCard(name: 'Mitra 1 – Sudimoro', address: 'Jl. In dulu aja, No. 69,', distance: '1.2 km')),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    _sectionTitle('Tukar Poin'),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(child: _productCard(title: 'Sabun Mandi Bayi', desc: 'Tukar coin dari setor popok', price: '500 Poin')),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(child: _productCard(title: 'Sabun Mandi Bayi', desc: 'Tukar coin dari setor popok', price: '500 Poin')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
