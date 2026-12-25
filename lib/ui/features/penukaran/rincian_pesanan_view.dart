// RincianPesananView: detail pesanan (alamat, item, total, meta).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/order_record.dart';

class RincianPesananView extends ConsumerWidget {
  const RincianPesananView({required this.orderId, super.key});

  final String orderId;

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
    final List<OrderRecord> orders = ref.watch(penukaranOrdersProvider);
    OrderRecord? order;
    for (final OrderRecord candidate in orders) {
      if (candidate.id == orderId) {
        order = candidate;
        break;
      }
    }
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
                    onTap: () => context.go('/pesanan-saya'),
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
                          'Rincian Pesanan',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Detail status pesanan',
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
                    if (order == null)
                      Text('Pesanan tidak ditemukan', style: _descStyle())
                    else
                      ..._orderCards(order),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _orderCards(OrderRecord order) {
    return <Widget>[
      _statusCard(order),
      const SizedBox(height: AppSpacing.md),
      _addressCard(order),
      const SizedBox(height: AppSpacing.md),
      _itemsCard(order),
      const SizedBox(height: AppSpacing.md),
      _metaCard(order),
      if (order.status == 'Sudah Diterima') ...[
        const SizedBox(height: AppSpacing.md),
        _receivedCard(),
      ],
    ];
  }

  Widget _statusCard(OrderRecord order) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(order.status, style: _sectionStyle()),
          const SizedBox(height: AppSpacing.xs),
          if (order.status == 'Dalam Pengiriman')
            Text('Estimasi 25–35 mnt', style: _descStyle()),
        ],
      ),
    );
  }

  Widget _addressCard(OrderRecord order) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alamat Pengiriman', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          _infoRow('Alamat', order.address),
          _infoRow('Keranjang', '${order.items.length} produk'),
        ],
      ),
    );
  }

  Widget _itemsCard(OrderRecord order) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Keranjang', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          for (final CartItem item in order.items)
            Padding(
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
                  Text(
                    '${item.quantity} pcs • Penukaran Poin',
                    style: _descStyle(),
                  ),
                ],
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
                    'Subtotal Produk',
                    style: _descStyle(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('${order.totalPoints} Poin', style: _valueStyle()),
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
                    'Ongkos Kirim',
                    style: _descStyle(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('Gratis', style: _valueStyle()),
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
                    'Total Penukaran',
                    style: _descStyle(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('${order.totalPoints} Poin', style: _valueStyle()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metaCard(OrderRecord order) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Detail Pesanan', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          _infoRow('No. Pesanan', order.number),
          _infoRow('Waktu Pemesanan', order.createdAt),
        ],
      ),
    );
  }

  Widget _receivedCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pesanan Diterima', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text('Butuh Bantuan?', style: _descStyle()),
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
