// FaqView: accordion pertanyaan umum (mengacu faq.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';

class FaqView extends ConsumerStatefulWidget {
  const FaqView({super.key});

  @override
  ConsumerState<FaqView> createState() => _FaqViewState();
}

class _FaqViewState extends ConsumerState<FaqView> {
  static const List<String> _questions = <String>[
    'Bagaimana cara setor & syarat kebersihan popok?',
    'Bagaimana mekanisme QR & timbang ulang mitra?',
    'Apakah aturan penukaran Poin?',
    'Apa arti status Ditolak atau Dibatalkan?',
  ];

  static const List<String> _answers = <String>[
    'Pastikan kotoran padat sudah dibersihkan, popok digulung rapi dengan perekatnya, lalu dikemas dalam plastik tertutup sebelum dibawa ke lokasi mitra aktif.',
    'Tunjukkan kode QR dari halaman Tiket Setor Popok kepada petugas mitra. Mitra akan menimbang ulang dan mengesahkan berat final sebelum poin ditambahkan ke saldomu.',
    'Poin yang sudah terverifikasi dapat ditukarkan dengan produk rumah tangga, pertanian, atau kesehatan di menu Tukar / Penukaran.',
    'Status Ditolak berarti setoran belum memenuhi syarat kebersihan saat diperiksa mitra. Status Dibatalkan berarti pengajuan dibatarkan oleh pengguna.',
  ];

  int? _openIndex;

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
                    onTap: () => context.go('/profile'),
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
                          'FAQ & Bantuan',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Pertanyaan umum & pusat layanan',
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
                        Text(
                          'Pertanyaan Umum',
                          style: TextStyle(
                            fontSize: AppTypography.textLg,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.textHeading),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        for (
                          int index = 0;
                          index < _questions.length;
                          index++
                        ) ...[
                          if (index > 0) const SizedBox(height: AppSpacing.md),
                          _faqItem(index),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Pusat Pengaduan',
                          style: TextStyle(
                            fontSize: AppTypography.textLg,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.textHeading),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _infoCard(
                          'Tim bantuan aktif setiap hari 08:00–20:00 WIB',
                        ),
                        _infoCard('Hubungi', '0812-3456-7890'),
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

  Widget _faqItem(int index) {
    final bool open = _openIndex == index;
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
          InkWell(
            onTap: () => setState(() => _openIndex = open ? null : index),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _questions[index],
                    style: TextStyle(
                      fontSize: AppTypography.textMd,
                      fontWeight: FontWeight.bold,
                      color: appColor(AppColors.textHeading),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  open ? Icons.expand_less : Icons.expand_more,
                  color: appColor(AppColors.textSecondary),
                ),
              ],
            ),
          ),
          if (open) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              _answers[index],
              style: TextStyle(
                fontSize: AppTypography.textSm,
                color: appColor(AppColors.textSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoCard(String title, [String? value]) {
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
          Text(
            title,
            style: TextStyle(
              fontSize: AppTypography.textMd,
              fontWeight: FontWeight.bold,
              color: appColor(AppColors.textHeading),
            ),
          ),
          if (value != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              value,
              style: TextStyle(
                fontSize: AppTypography.textSm,
                color: appColor(AppColors.textSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
