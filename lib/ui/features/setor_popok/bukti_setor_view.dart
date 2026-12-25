// BuktiSetorView: ringkasan setoran terverifikasi (berat final, poin +270).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_providers.dart';
import 'package:pupop/domain/entities/mitra_point.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';

class BuktiSetorView extends ConsumerWidget {
  const BuktiSetorView({super.key});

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

  static String _formatKg(double value) {
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(setorPopokProvider);
    final List<SetorTicket> verified = state.tickets
        .where((SetorTicket ticket) => ticket.status == 'VERIFIED')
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
                          'Bukti Setor Popok',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Hasil pemeriksaan mitra',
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
                    if (verified.isEmpty)
                      Text(
                        'Belum ada setoran terverifikasi',
                        style: _descStyle(),
                      )
                    else
                      ..._evidenceCards(
                        verified.first,
                        state.findMitra(verified.first.mitraId),
                      ),
                    const SizedBox(height: AppSpacing.xl),
                    if (verified.isNotEmpty)
                      PupopPillButton(
                        label: 'Lihat Riwayat Penukaran',
                        full: true,
                        onPressed: () => context.go('/riwayat-setor'),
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

  List<Widget> _evidenceCards(SetorTicket ticket, MitraPoint? mitra) {
    return <Widget>[
      _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('Setoran Terverifikasi', style: _sectionStyle()),
                ),
                Text('+${ticket.finalPoints} Poin', style: _valueStyle()),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Berhasil ditambahkan ke saldo Poinmu (Total: 8.270 Poin)',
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
            Text('Rincian Penimbangan', style: _sectionStyle()),
            const SizedBox(height: AppSpacing.md),
            _infoRow(
              'Berat Estimasi Awal',
              '${_formatKg(ticket.estimatedWeightKg)} kg',
            ),
            _infoRow(
              'Berat Final Terverifikasi',
              '${_formatKg(ticket.finalWeightKg)} kg',
            ),
            _infoRow('Lokasi Mitra', mitra?.name ?? '-'),
            _infoRow('Waktu Transaksi', '18 Des 2026, 09:42 WIB'),
          ],
        ),
      ),
    ];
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
          Text(value, style: _valueStyle()),
        ],
      ),
    );
  }
}
