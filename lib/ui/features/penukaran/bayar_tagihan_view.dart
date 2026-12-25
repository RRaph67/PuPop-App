// BayarTagihanView: ringkasan pesanan, alamat, langkah pembayaran,
// lalu sukses toko / sukses pembayaran.
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';
import 'package:pupop/domain/entities/cart_item.dart';

class BayarTagihanView extends ConsumerWidget {
  const BayarTagihanView({super.key});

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

  static const List<String> _paymentSteps = <String>[
    'Simpan Kode QR',
    'Buka aplikasi e-wallet atau mobile banking pilihanmu.',
    'Pilih menu Scan QRIS dan arahkan ke kode di atas.',
    'Pastikan nominal sesuai lalu selesaikan pembayaran.',
  ];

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
                    onTap: () => context.go('/keranjang'),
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
                          'Bayar Tagihan',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Bayar Untuk Produkmu',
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
                    _totalCard(state),
                    const SizedBox(height: AppSpacing.md),
                    _summaryCard(state),
                    const SizedBox(height: AppSpacing.md),
                    _addressCard(),
                    const SizedBox(height: AppSpacing.md),
                    _paymentStepsCard(),
                    const SizedBox(height: AppSpacing.xl),
                    const SizedBox(height: AppSpacing.md),
                    PupopPillButton(
                      label: 'Bayar di Toko',
                      full: true,
                      onPressed: () => context.go('/sukses-toko'),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    PupopPillButton(
                      label: 'Bayar dengan Kurir',
                      full: true,
                      onPressed: () => context.go('/sukses-pembayaran'),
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

  Widget _totalCard(PenukaranState state) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total Tagihan', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          _infoRow('Total', '${state.totalPoints} Poin'),
        ],
      ),
    );
  }

  Widget _summaryCard(PenukaranState state) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ringkasan Pesanan', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          ...state.items.map(
            (CartItem item) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      item.name,
                      style: _descStyle(),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text('${item.totalPoints} Poin', style: _valueStyle()),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Total',
                    style: _descStyle(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('${state.totalPoints} Poin', style: _valueStyle()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _addressCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alamat Pengiriman', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          _infoRow('Mitra', 'Mitra Blimbing'),
          _infoRow('Alamat', 'Jl. Kemang Raya No. 24, Jakarta Selatan'),
        ],
      ),
    );
  }

  Widget _paymentStepsCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Cara Pembayaran', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          for (int i = 0; i < _paymentSteps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    decoration: BoxDecoration(
                      color: appColor(AppColors.primarySoft),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${i + 1}.',
                      style: TextStyle(
                        fontSize: AppTypography.textSm,
                        fontWeight: FontWeight.bold,
                        color: appColor(AppColors.primary),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(_paymentSteps[i], style: _descStyle())),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              style: _descStyle(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              value,
              style: _valueStyle(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
