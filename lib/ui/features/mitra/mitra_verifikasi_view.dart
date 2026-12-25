// MitraVerifikasiSetorView: verifikasi setoran (konfirmasi PENDING ->
// VERIFIED, atau tolak) (mengacu mitra-verifikasi-setoran.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/data/repositories/app_repositories.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/usecases/setor/cancel_setor_ticket_usecase.dart';
import 'package:pupop/domain/usecases/setor/verify_setor_ticket_usecase.dart';

class MitraVerifikasiSetorView extends ConsumerStatefulWidget {
  const MitraVerifikasiSetorView({super.key});

  @override
  ConsumerState<MitraVerifikasiSetorView> createState() =>
      _MitraVerifikasiSetorViewState();
}

class _MitraVerifikasiSetorViewState
    extends ConsumerState<MitraVerifikasiSetorView> {
  String? _selectedId;
  SetorRepository? _repo;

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

  void _confirm(String ticketId) {
    final VerifySetorTicketUseCase useCase = VerifySetorTicketUseCase(
      repository: _repo!,
    );
    final DomainResult<SetorTicket> result = useCase.execute(ticketId);
    if (result is DomainSuccess<SetorTicket>) {
      setState(() => _selectedId = null);
    }
  }

  void _reject(String ticketId) {
    final CancelSetorTicketUseCase useCase = CancelSetorTicketUseCase(
      repository: _repo!,
    );
    final DomainResult<SetorTicket> result = useCase.execute(ticketId);
    if (result is DomainSuccess<SetorTicket>) {
      setState(() => _selectedId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    _repo = ref.watch(setorRepositoryProvider);
    final SetorRepository repo = _repo!;
    final List<SetorTicket> pending = repo
        .getTickets()
        .where((SetorTicket ticket) => ticket.status == 'PENDING')
        .toList();
    final SetorTicket? selected = _selectedId == null
        ? null
        : _repo!.findTicket(_selectedId!);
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
                          'Verifikasi Setoran',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Periksa & timbang setoran masuk',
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
                        if (selected == null)
                          ...pending.map(_ticketRow)
                        else
                          _selectedCard(selected),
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

  Widget _ticketRow(SetorTicket ticket) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: _card(
        child: InkWell(
          onTap: () => setState(() => _selectedId = ticket.id),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(ticket.code, style: _sectionStyle())),
                  Text(
                    _statusLabels[ticket.status] ?? ticket.status,
                    style: _descStyle(),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Estimasi ${_formatWeight(ticket.estimatedWeightKg)} kg',
                style: _descStyle(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _selectedCard(SetorTicket ticket) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(ticket.code, style: _sectionStyle()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            _statusLabels[ticket.status] ?? ticket.status,
            style: _descStyle(),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Estimasi ${_formatWeight(ticket.estimatedWeightKg)} kg',
            style: _descStyle(),
          ),
          Text('Poin estimasi: ${ticket.estimatedPoints}', style: _descStyle()),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => _confirm(ticket.id),
                  child: const Text('Konfirmasi'),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: TextButton(
                  onPressed: () => _reject(ticket.id),
                  child: const Text('Tolak Setoran'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _formatWeight(double value) {
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }
}
