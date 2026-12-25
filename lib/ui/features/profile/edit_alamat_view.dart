// EditAlamatView: form alamat pengiriman + simpan state (mengacu edit-alamat.html).
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/config/constants.dart';
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/features/profile/profile_providers.dart';
import 'package:pupop/domain/entities/address_record.dart';

class EditAlamatView extends ConsumerStatefulWidget {
  const EditAlamatView({super.key});

  @override
  ConsumerState<EditAlamatView> createState() => _EditAlamatViewState();
}

class _EditAlamatViewState extends ConsumerState<EditAlamatView> {
  final TextEditingController _recipientController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final AddressRecord address = ref.read(addressProvider);
    _recipientController.text = address.recipient;
    _phoneController.text = address.phone;
    _addressController.text = address.address;
    _notesController.text = address.notes;
  }

  @override
  void dispose() {
    _recipientController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  TextStyle _inputStyle() {
    return TextStyle(
      fontSize: AppTypography.textBase,
      color: appColor(AppColors.textHeading),
    );
  }

  TextStyle _descLabelStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.bold,
      color: appColor(AppColors.textSecondary),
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
                          'Edit Alamat',
                          style: TextStyle(
                            fontSize: AppTypography.displaySm,
                            fontWeight: FontWeight.bold,
                            color: appColor(AppColors.onPrimary),
                          ),
                        ),
                        Text(
                          'Perbarui detail alamat pengiriman',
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
                        _inputField(
                          controller: _recipientController,
                          label: 'Nama Penerima',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _inputField(
                          controller: _phoneController,
                          label: 'Nomor HP',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _inputField(
                          controller: _addressController,
                          label: 'Alamat Lengkap',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _inputField(
                          controller: _notesController,
                          label: 'Catatan Patokan',
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        PupopPillButton(
                          label: 'Simpan Perubahan',
                          full: true,
                          onPressed: _save,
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

  Widget _inputField({
    required TextEditingController controller,
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _descLabelStyle()),
        const SizedBox(height: AppSpacing.xs),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: label,
            border: InputBorder.none,
          ),
          style: _inputStyle(),
        ),
      ],
    );
  }

  void _save() {
    final AddressRecord address = ref.read(addressProvider);
    ref
        .read(addressProvider.notifier)
        .saveAddress(
          AddressRecord(
            id: address.id,
            recipient: _recipientController.text,
            phone: _phoneController.text,
            address: _addressController.text,
            notes: _notesController.text,
          ),
        );
    context.go('/profile');
  }
}
