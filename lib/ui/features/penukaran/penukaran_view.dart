// PenukaranView: grid 2 kolom produk tukar poin (badge Populer/Baru),
// poin tersedia & kedaluwarsa (mengacu penukaran.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';
import 'package:pupop/domain/entities/product_item.dart';
import 'package:pupop/domain/entities/cart_item.dart';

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
                    ..._productRows(context, ref, products),
                    const SizedBox(height: AppSpacing.xxxl),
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

  List<Widget> _productRows(
    BuildContext context,
    WidgetRef ref,
    List<ProductItem> products,
  ) {
    final List<Widget> rows = <Widget>[];
    for (int i = 0; i < products.length; i += 2) {
      final int end = i + 2 > products.length ? products.length : i + 2;
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int j = i; j < end; j++)
              Expanded(
                child: _productCard(
                  context,
                  products[j],
                  ref.read(penukaranCartProvider).items,
                ),
              ),
          ],
        ),
      );
    }
    return rows;
  }

  Widget _productCard(
    BuildContext context,
    ProductItem product,
    List<CartItem> cartItems,
  ) {
    final bool inCart = cartItems.any(
      (CartItem item) => item.productId == product.id,
    );
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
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
                  Icons.redeem,
                  size: 36,
                  color: appColor(AppColors.primary).withValues(alpha: 0.5),
                ),
              ),
              Positioned(
                top: AppSpacing.sm,
                left: AppSpacing.sm,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: appColor(
                      product.popular ? AppColors.primary : AppColors.warning,
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    product.popular ? 'Populer' : 'Baru',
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
          const SizedBox(height: AppSpacing.md),
          Text(
            product.name,
            style: _sectionStyle(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            product.description,
            style: _descStyle(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  '${product.pricePoints} Poin',
                  style: _valueStyle(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              InkWell(
                onTap: () => context.go('/detail-produk/${product.id}'),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: inCart
                        ? appColor(AppColors.success)
                        : appColor(AppColors.primarySoft),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: inCart
                          ? appColor(AppColors.success)
                          : appColor(AppColors.primary),
                    ),
                  ),
                  child: Icon(
                    inCart ? Icons.check : Icons.add,
                    size: AppSpacing.md,
                    color: inCart
                        ? appColor(AppColors.onPrimary)
                        : appColor(AppColors.primaryDeep),
                  ),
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
