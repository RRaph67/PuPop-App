// TiketSetorView: tiket setor dengan kode, status, detail pengajuan,
// aksi Batalkan Setoran (butuh konfirmasi untuk PENDING) dan
// Verifikasi Simulasi (PENDING -> VERIFIED).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_providers.dart';
import 'package:pupop/domain/entities/mitra_point.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';

class TiketSetorView extends ConsumerWidget {
  const TiketSetorView({required this.ticketId, super.key});

  final String ticketId;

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

  static String _formatAmount(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }

  Widget _statusPill(SetorTicket ticket) {
    String label;
    Color backgroundColor;
    Color foregroundColor;
    switch (ticket.status) {
      case 'PENDING':
        label = 'Menunggu Verifikasi Mitra';
        backgroundColor = appColor(AppColors.warningSoft);
        foregroundColor = appColor(AppColors.warning);
        break;
      case 'VERIFIED':
        label = 'Terverifikasi';
        backgroundColor = appColor(AppColors.success);
        foregroundColor = appColor(AppColors.onPrimary);
        break;
      default:
        label = 'Ditolak';
        backgroundColor = appColor(AppColors.dangerSoft);
        foregroundColor = appColor(AppColors.danger);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: AppTypography.textSm,
          fontWeight: FontWeight.bold,
          color: foregroundColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(setorPopokProvider);
    final SetorTicket? ticket = state.findTicket(ticketId);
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
                    onTap: () => context.go('/setor-popok'),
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
                          'Tiket Setor Popok',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Tunjukkan kode QR ke mitra',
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
                    if (ticket == null)
                      Text('Tiket tidak ditemukan', style: _descStyle())
                    else
                      ..._ticketCards(ticket, context, ref),
                    if (ticket != null) ...[
                      const SizedBox(height: AppSpacing.md),
                      _statusLink(context),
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

  List<Widget> _ticketCards(
    SetorTicket ticket,
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.read(setorPopokProvider);
    final MitraPoint? mitra = state.findMitra(ticket.mitraId);
    return <Widget>[
      _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _statusPill(ticket),
            const SizedBox(height: AppSpacing.md),
            _qrBox(),
            const SizedBox(height: AppSpacing.md),
            _infoRow('Kode Transaksi', ticket.code),
            const SizedBox(height: AppSpacing.md),
            _detailCard(ticket, mitra),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      if (ticket.status == 'PENDING') ...[
        PupopPillButton(
          label: 'Batalkan Setoran',
          full: true,
          onPressed: () => _confirmCancel(context, ref, ticket.id),
        ),
        const SizedBox(height: AppSpacing.sm),
        PupopPillButton(
          label: 'Verifikasi Simulasi',
          full: true,
          onPressed: () {
            ref.read(setorPopokProvider.notifier).verifyTicket(ticket.id);
            context.go('/bukti-setor');
          },
        ),
      ] else if (ticket.status == 'VERIFIED') ...[
        PupopPillButton(
          label: 'Lihat Bukti Setor',
          full: true,
          onPressed: () => context.go('/bukti-setor'),
        ),
      ],
    ];
  }

  Widget _qrBox() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.qr_code,
            size: AppSpacing.xxxl,
            color: appColor(AppColors.primary),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text('Kode QR', style: _descStyle()),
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
          Text(value, style: _valueStyle()),
        ],
      ),
    );
  }

  Widget _detailCard(SetorTicket ticket, MitraPoint? mitra) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Detail Pengajuan', style: _sectionStyle()),
          const SizedBox(height: AppSpacing.md),
          _infoRow('Mitra Tujuan', mitra?.name ?? '-'),
          _infoRow(
            'Estimasi Berat',
            '${_formatAmount(ticket.estimatedWeightKg)} kg',
          ),
          _infoRow('Estimasi Poin', '${ticket.estimatedPoints} Poin'),
        ],
      ),
    );
  }

  void _confirmCancel(BuildContext context, WidgetRef ref, String ticketId) {
    showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Batalkan Setoran?'),
          content: const Text(
            'Setoran ini belum diverifikasi mitra. Batalkan setoran?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Batalkan Setoran'),
            ),
          ],
        );
      },
    ).then((bool? result) {
      if (result == true) {
        // Hanya tiket PENDING yang boleh dibatalkan.
        ref.read(setorPopokProvider.notifier).cancelTicket(ticketId);
        if (context.mounted) {
          context.go('/setor-popok');
        }
      }
    });
  }

  Widget _statusLink(BuildContext context) {
    return InkWell(
      onTap: () => context.go('/home'),
      child: Text(
        'Cek Status / Kembali ke Beranda',
        style: TextStyle(
          fontSize: AppTypography.textSm,
          fontWeight: FontWeight.w600,
          color: appColor(AppColors.primary),
        ),
      ),
    );
  }
}
