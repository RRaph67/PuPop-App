// DetailProdukView: galeri, info produk, mitra mini, CTA Tambah ke Keranjang
// (mengacu detail-produk.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';
import 'package:pupop/domain/entities/product_item.dart';

class DetailProdukView extends ConsumerWidget {
  const DetailProdukView({required this.productId, super.key});

  final String productId;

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
    final ProductItem? product = findProduct(productId);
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
                    onTap: () => context.go('/penukaran'),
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
                          'Detail Produk',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Lihat Lebih Detail',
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (product == null) ...[
                      Text('Produk tidak ditemukan', style: _descStyle()),
                    ] else ...[
                      ..._productInfoCard(product),
                      const SizedBox(height: AppSpacing.md),
                      _mitraMiniCard(),
                      const SizedBox(height: AppSpacing.md),
                      _totalRow(product),
                      const SizedBox(height: AppSpacing.md),
                      PupopPillButton(
                        label: 'Tambah ke Keranjang',
                        full: true,
                        onPressed: () {
                          ref
                              .read(penukaranCartProvider.notifier)
                              .addItem(product);
                          context.go('/keranjang');
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _productInfoCard(ProductItem product) {
    return <Widget>[
      _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(product.name, style: _sectionStyle())),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: appColor(AppColors.primarySoft),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    product.popular ? 'Populer' : 'Baru',
                    style: TextStyle(
                      fontSize: AppTypography.textXs,
                      fontWeight: FontWeight.bold,
                      color: appColor(AppColors.primaryDeep),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text('Stok : ${product.stock}', style: _descStyle()),
            const SizedBox(height: AppSpacing.md),
            Text('Deskripsi', style: _sectionStyle()),
            const SizedBox(height: AppSpacing.md),
            Text(product.description, style: _descStyle()),
          ],
        ),
      ),
    ];
  }

  Widget _mitraMiniCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.person,
                size: AppSpacing.md,
                color: appColor(AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mitra Blimbing', style: _sectionStyle()),
                    const SizedBox(height: AppSpacing.xs),
                    Text('Jl. Kemang Raya No. 24', style: _descStyle()),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _totalRow(ProductItem product) {
    return _card(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              'Total Poin',
              style: _descStyle(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text('${product.pricePoints} Poin', style: _valueStyle()),
        ],
      ),
    );
  }
}
