// MitraHomeView: dashboard mitra (ringkasan antrean tiket, kapasitas,
// aksi cepat) (mengacu mitra-home.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/data/repositories/app_repositories.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';

class MitraHomeView extends ConsumerWidget {
  const MitraHomeView({super.key});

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

  Widget _summaryCard(String tag, String value) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tag, style: _descStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(value, style: _valueStyle()),
        ],
      ),
    );
  }

  Widget _quickAction(
    BuildContext context,
    String title,
    String subtitle,
    String route,
  ) {
    return InkWell(
      onTap: () => context.go(route),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: _sectionStyle(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              style: _descStyle(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _ticketRow(BuildContext context, SetorTicket ticket) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: InkWell(
        onTap: () => context.go('/mitra-verifikasi-setor'),
        child: Row(
          children: [
            Flexible(
              child: Text(
                ticket.code,
                style: TextStyle(
                  fontSize: AppTypography.textSm,
                  fontWeight: FontWeight.w600,
                  color: appColor(AppColors.textHeading),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(ticket.status, style: _descStyle()),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SetorRepository repo = ref.watch(setorRepositoryProvider);
    final List<SetorTicket> pending = repo
        .getTickets()
        .where((SetorTicket ticket) => ticket.status == 'PENDING')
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
                          'Mitra',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Hallo, Mitra',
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
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _summaryCard(
                                'Saldo Fee Operasional',
                                'Rp 42.500',
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: _summaryCard('Bisa Ditarik', 'Rp 110.000'),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Kapasitas Penampungan',
                                style: _sectionStyle(),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                '42,5 / 50 kg terpakai',
                                style: _descStyle(),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Aksi Cepat', style: _sectionStyle()),
                              const SizedBox(height: AppSpacing.sm),
                              _quickAction(
                                context,
                                'Scan QR Setoran',
                                'Pindai kode tiket',
                                '/mitra-scan-qr',
                              ),
                              _quickAction(
                                context,
                                'Verifikasi Setoran Masih',
                                'Konfirmasi tiket PENDING',
                                '/mitra-verifikasi-setor',
                              ),
                              _quickAction(
                                context,
                                'Detail Transaksi',
                                'Rincian pesanan',
                                '/detail-transaksi-mitra/order-9',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Antrean Tiket', style: _sectionStyle()),
                              const SizedBox(height: AppSpacing.sm),
                              if (pending.isEmpty)
                                Text(
                                  'Tidak ada antrean tiket',
                                  style: _descStyle(),
                                )
                              else
                                ...pending.map(
                                  (SetorTicket ticket) =>
                                      _ticketRow(context, ticket),
                                ),
                            ],
                          ),
                        ),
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
