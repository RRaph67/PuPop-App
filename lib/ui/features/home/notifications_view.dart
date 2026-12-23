// NotificationsView: daftar notifikasi (Hari Ini / Sebelumnya) dengan state unread.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';

class _NotificationItem {
  const _NotificationItem({
    required this.title,
    required this.desc,
    required this.time,
    required this.unread,
  });

  final String title;
  final String desc;
  final String time;
  final bool unread;
}

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  static const List<_NotificationItem> _hariIni = <_NotificationItem>[
    _NotificationItem(
      title: 'Setoran Terverifikasi (+270 Poin)',
      desc: 'Berat final 5,4 kg disahkan oleh Bank Popok Bekasi Utara. Saldo Poinmu kini 8.270 Poin.',
      time: '10 menit lalu',
      unread: true,
    ),
    _NotificationItem(
      title: 'Kurir Menuju Alamatmu',
      desc: 'Pesanan #KRJ-20261217 sedang diantar Budi Santoso. Estimasi tiba 25–35 menit.',
      time: '35 menit lalu',
      unread: true,
    ),
    _NotificationItem(
      title: 'Tiket Setor Berhasil Dibuat',
      desc: 'Kode QR #STR-20261218-04 siap dipandai di Bank Popok Bekasi Utara.',
      time: '2 jam lalu',
      unread: false,
    ),
  ];

  static const List<_NotificationItem> _sebelumnya = <_NotificationItem>[
    _NotificationItem(
      title: 'Setoran #STR-20261212-01 Ditolak',
      desc: 'Kemasan plastik belum tertutup rapat. Silakan kemas ulang dan setor kembali.',
      time: '12 Des 2026',
      unread: false,
    ),
  ];

  static TextStyle _sectionStyle() {
    return TextStyle(
      fontSize: AppTypography.textLg,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _titleStyle() {
    return TextStyle(
      fontSize: AppTypography.textMd,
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

  static TextStyle _timeStyle() {
    return TextStyle(
      fontSize: AppTypography.textXs,
      color: appColor(AppColors.textMuted),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xxl, bottom: AppSpacing.sm),
      child: Text(title, style: _sectionStyle()),
    );
  }

  Widget _buildNotificationCard(_NotificationItem item) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: appColor(AppColors.surface),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColor(AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(item.title, style: _titleStyle())),
              if (item.unread)
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.sm),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      width: AppSpacing.xs,
                      height: AppSpacing.xs,
                      decoration: BoxDecoration(
                        color: appColor(AppColors.primary),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(item.desc, style: _descStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(item.time, style: _timeStyle()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                          'Notifikasi',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Info setoran, Poin & pesanan',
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
                    _sectionTitle('Hari Ini'),
                    const SizedBox(height: AppSpacing.md),
                    ..._hariIni.map(_buildNotificationCard),
                    const SizedBox(height: AppSpacing.xl),
                    _sectionTitle('Sebelumnya'),
                    const SizedBox(height: AppSpacing.md),
                    ..._sebelumnya.map(_buildNotificationCard),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
