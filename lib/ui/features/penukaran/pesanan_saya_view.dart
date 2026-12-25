// PesananSayaView: daftar pesanan dengan filter status (mengacu pesanan-saya.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/features/penukaran/penukaran_providers.dart';
import 'package:pupop/domain/entities/cart_item.dart';
import 'package:pupop/domain/entities/order_record.dart';

class PesananSayaView extends ConsumerStatefulWidget {
  const PesananSayaView({super.key});

  @override
  ConsumerState<PesananSayaView> createState() => _PesananSayaViewState();
}

class _PesananSayaViewState extends ConsumerState<PesananSayaView> {
  // null = Semua, sisanya cocok dengan status pesanan.
  String? _filter;

  static const List<String?> _options = <String?>[
    null,
    'Sedang Dikemas',
    'Dalam Pengiriman',
    'Sudah Diterima',
  ];

  static const Map<String, String> _subtexts = <String, String>{
    'Sedang Dikemas': 'Sedang Dikemas',
    'Dalam Pengiriman': 'Kurir menuju rumah',
    'Sudah Diterima': 'Pesanan Selesai',
  };

  static TextStyle _titleStyle() {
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
  Widget build(BuildContext context) {
    final List<OrderRecord> allOrders = ref.watch(penukaranOrdersProvider);
    final List<OrderRecord> orders = _filter == null
        ? allOrders
        : allOrders
              .where((OrderRecord order) => order.status == _filter)
              .toList();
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
                          'Pesanan Saya',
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
                    _filterChips(),
                    const SizedBox(height: AppSpacing.md),
                    if (orders.isEmpty)
                      Text('Belum ada pesanan', style: _descStyle())
                    else
                      ...orders.map(_orderCard),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterChips() {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final String? option in _options)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: InkWell(
              onTap: () => setState(() => _filter = option),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: _filter == option
                      ? appColor(AppColors.primary)
                      : appColor(AppColors.surface),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(
                    color: _filter == option
                        ? appColor(AppColors.primary)
                        : appColor(AppColors.border),
                  ),
                ),
                child: Text(
                  option ?? 'Semua',
                  style: TextStyle(
                    fontSize: AppTypography.textSm,
                    fontWeight: FontWeight.bold,
                    color: _filter == option
                        ? appColor(AppColors.onPrimary)
                        : appColor(AppColors.textHeading),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _orderCard(OrderRecord order) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(order.number, style: _titleStyle())),
              Text(order.status, style: _descStyle()),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  order.status,
                  style: _descStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text('${order.totalPoints} Poin', style: _valueStyle()),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(_subtexts[order.status] ?? order.status, style: _descStyle()),
          InkWell(
            onTap: () => context.go('/rincian-pesanan/${order.id}'),
            child: Text(
              'Lihat Detail',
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
}
