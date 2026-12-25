// KeranjangView: daftar item keranjang, stepper jumlah, aksi hapus,
// dan lanjut ke bayar (mengacu keranjang.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';
import 'package:pupop/domain/entities/cart_item.dart';

class KeranjangView extends ConsumerWidget {
  const KeranjangView({super.key});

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
    final PenukaranState state = ref.watch(penukaranCartProvider);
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
                          'Keranjang',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Wujudkan Rencanamu',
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
                    _mitraMiniCard(),
                    const SizedBox(height: AppSpacing.md),
                    if (state.items.isEmpty)
                      Text('Keranjang kosong', style: _descStyle())
                    else
                      ...state.items.map(
                        (CartItem item) => _itemCard(item, ref),
                      ),
                    const SizedBox(height: AppSpacing.xl),
                    _bottomBar(state, context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mitraMiniCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mitra Blimbing', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text('Jl. Kemang Raya No. 24', style: _descStyle()),
        ],
      ),
    );
  }

  Widget _itemCard(CartItem item, WidgetRef ref) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(item.name, style: _sectionStyle())),
              InkWell(
                onTap: () => ref
                    .read(penukaranCartProvider.notifier)
                    .removeItem(item.productId),
                child: Icon(
                  Icons.delete,
                  size: AppSpacing.md,
                  color: appColor(AppColors.danger),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text('${item.totalPoints} Poin', style: _valueStyle()),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _qtyButton(ref, item.productId, item.quantity - 1, '-'),
              Text('${item.quantity}', style: _sectionStyle()),
              _qtyButton(ref, item.productId, item.quantity + 1, '+'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(
    WidgetRef ref,
    String productId,
    int quantity,
    String sign,
  ) {
    return InkWell(
      onTap: () => ref
          .read(penukaranCartProvider.notifier)
          .updateQuantity(productId, quantity),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: appColor(AppColors.border)),
        ),
        child: Text(
          sign,
          style: TextStyle(
            fontSize: AppTypography.textSm,
            fontWeight: FontWeight.bold,
            color: appColor(AppColors.primary),
          ),
        ),
      ),
    );
  }

  Widget _bottomBar(PenukaranState state, BuildContext context) {
    return _card(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total', style: _descStyle()),
              Text('${state.totalPoints} Poin', style: _valueStyle()),
            ],
          ),
          Expanded(
            child: PupopPillButton(
              label: 'Lanjut Bayar',
              full: true,
              onPressed: () => context.go('/bayar-tagihan'),
            ),
          ),
        ],
      ),
    );
  }
}
