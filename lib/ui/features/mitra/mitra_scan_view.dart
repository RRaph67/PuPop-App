// MitraScanView: simulasi scan QR / input kode tiket (mengacu mitra-scan-qr.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/data/repositories/app_repositories.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';

class MitraScanView extends ConsumerStatefulWidget {
  const MitraScanView({super.key});

  @override
  ConsumerState<MitraScanView> createState() => _MitraScanViewState();
}

class _MitraScanViewState extends ConsumerState<MitraScanView> {
  final TextEditingController _codeController = TextEditingController();
  SetorTicket? _result;
  SetorRepository? _repo;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  static const Map<String, String> _statusLabels = <String, String>{
    'PENDING': 'Menunggu Verifikasi',
    'VERIFIED': 'Terverifikasi',
    'DITOLAK': 'Ditolak',
    'CANCELLED': 'Dibatalkan',
  };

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

  void _check() {
    final String code = _codeController.text.trim();
    SetorTicket? found;
    final SetorRepository repo = _repo!;
    for (final SetorTicket ticket in repo.getTickets()) {
      if (ticket.code == code) {
        found = ticket;
        break;
      }
    }
    setState(() => _result = found);
  }

  String _mitraName(String mitraId) {
    final SetorRepository repo = _repo!;
    for (final mitra in repo.getMitraPoints()) {
      if (mitra.id == mitraId) {
        return mitra.name;
      }
    }
    return mitraId;
  }

  @override
  Widget build(BuildContext context) {
    _repo = ref.watch(setorRepositoryProvider);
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
                          'Scan QR Disini',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Pemindai QR Setoran',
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
                        _card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(AppSpacing.md),
                                decoration: BoxDecoration(
                                  color: appColor(AppColors.primaryTint),
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.md,
                                  ),
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  size: AppSpacing.xl,
                                  color: appColor(AppColors.primaryDeep),
                                ),
                              ),
                              Text('Kamera Aktif', style: _descStyle()),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                controller: _codeController,
                                decoration: const InputDecoration(
                                  hintText: 'Masukkan kode tiket',
                                  border: InputBorder.none,
                                ),
                                style: TextStyle(
                                  fontSize: AppTypography.textBase,
                                  color: appColor(AppColors.textHeading),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              PupopPillButton(
                                label: 'Cek',
                                full: true,
                                onPressed: _check,
                              ),
                            ],
                          ),
                        ),
                        if (_result != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          _card(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(_result!.code, style: _sectionStyle()),
                                Text(
                                  _statusLabels[_result!.status] ??
                                      _result!.status,
                                  style: _descStyle(),
                                ),
                                Text(
                                  'Mitra: ${_mitraName(_result!.mitraId)}',
                                  style: _descStyle(),
                                ),
                              ],
                            ),
                          ),
                        ] else if (_codeController.text.trim().isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.md),
                            child: Text(
                              'Tiket tidak ditemukan',
                              style: _descStyle(),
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
