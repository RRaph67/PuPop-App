// PenukaranView: grid 2 kolom produk tukar poin (badge Populer/Baru),
// poin tersedia & kedaluwarsa (mengacu penukaran.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';
import 'package:pupop/domain/entities/product_item.dart';

class PenukaranView extends ConsumerWidget {
  const PenukaranView({super.key});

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
    final List<ProductItem> products = defaultProductItems;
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
                    onTap: () => context.go('/home'),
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
                          'Penukaran',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Tukar poinmu sekarang',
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
                    _pointsBanner(context),
                    const SizedBox(height: AppSpacing.md),
                    _sectionTitle('List Produk'),
                    Text('${products.length} produk', style: _descStyle()),
                    const SizedBox(height: AppSpacing.md),
                    ..._productRows(context, products),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pointsBanner(BuildContext context) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: appColor(AppColors.primarySoft),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.savings,
                  size: AppSpacing.md,
                  color: appColor(AppColors.primary),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Poin tersedia', style: _descStyle()),
                  Text('8.000 Poin', style: _valueStyle()),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              Text('Kedaluwarsa', style: _descStyle()),
              const SizedBox(width: AppSpacing.md),
              Text('31 Des 2025', style: _valueStyle()),
            ],
          ),
          InkWell(
            onTap: () => context.go('/setor-popok'),
            child: Text(
              'Tukar →',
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

  Widget _sectionTitle(String label) {
    return Text(label, style: _sectionStyle());
  }

  List<Widget> _productRows(BuildContext context, List<ProductItem> products) {
    final List<Widget> rows = <Widget>[];
    for (int i = 0; i < products.length; i += 2) {
      final int end = i + 2 > products.length ? products.length : i + 2;
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int j = i; j < end; j++)
              Expanded(child: _productCard(context, products[j])),
          ],
        ),
      );
    }
    return rows;
  }

  Widget _productCard(BuildContext context, ProductItem product) {
    return _card(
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
          Text(product.description, style: _descStyle()),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              Text('${product.pricePoints} Poin', style: _valueStyle()),
              InkWell(
                onTap: () => context.go('/detail-produk/${product.id}'),
                child: Icon(
                  Icons.add,
                  size: AppSpacing.md,
                  color: appColor(AppColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text('Stok: ${product.stock}', style: _descStyle()),
        ],
      ),
    );
  }
}
