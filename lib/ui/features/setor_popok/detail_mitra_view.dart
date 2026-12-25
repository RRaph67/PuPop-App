// DetailMitraView: info lengkap mitra, kapasitas, dan tombol Konfirmasi Setor
// (mengacu detail-mitra.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_providers.dart';
import 'package:pupop/domain/entities/mitra_point.dart';

class DetailMitraView extends ConsumerWidget {
  const DetailMitraView({required this.mitraId, super.key});

  final String mitraId;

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
    final state = ref.watch(setorPopokProvider);
    final MitraPoint? mitra = state.findMitra(mitraId);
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
                    onTap: () => context.go('/pilih-mitra'),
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
                          'Detail Mitra',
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
                    if (mitra == null)
                      Text('Mitra tidak ditemukan', style: _descStyle())
                    else
                      ..._mitraInfoCard(mitra),
                    if (mitra != null) ...[
                      const SizedBox(height: AppSpacing.md),
                      _confirmButton(mitra, state, ref, context),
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

  List<Widget> _mitraInfoCard(MitraPoint mitra) {
    return <Widget>[
      _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(mitra.name, style: _sectionStyle())),
                Text(mitra.status, style: _descStyle()),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(mitra.address ?? '-', style: _descStyle()),
            const SizedBox(height: AppSpacing.md),
            _infoRow('Jarak', '${mitra.distanceKm} km'),
            _infoRow(
              'Jam Buka',
              mitra.openHour > 0
                  ? '${mitra.openHour}:00 – ${mitra.closeHour}:00 WIB'
                  : 'Tutup',
            ),
            _infoRow(
              'Kapasitas tersedia',
              '${mitra.capacityTotal} slot (${mitra.capacityUsed} terisi)',
            ),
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

  Widget _confirmButton(
    MitraPoint mitra,
    SetorPopokState state,
    WidgetRef ref,
    BuildContext context,
  ) {
    return PupopPillButton(
      label: 'Konfirmasi Setor',
      full: true,
      onPressed: () {
        final String ticketId = 'ticket-${state.tickets.length + 1}';
        ref
            .read(setorPopokProvider.notifier)
            .confirmSetor(
              mitra: mitra,
              weightKg: state.draftWeightKg,
              cleanlinessConfirmed: true,
            );
        context.go('/tiket-setor/$ticketId');
      },
    );
  }
}
