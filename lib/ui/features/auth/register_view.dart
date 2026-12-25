// RegisterView: tab User (1 form ringkas) & tab Mitra (3 step multi-step).
// Tab User dikunci saat Mitra berada di step 2-3.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_colors.dart';
import 'package:pupop/ui/core/theme/app_radius.dart';
import 'package:pupop/ui/core/theme/app_spacing.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';
import 'package:pupop/ui/core/widgets/app_stepper.dart';
import 'package:pupop/ui/core/widgets/pupop_callout.dart';
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';
import 'package:pupop/ui/core/widgets/role_segmented_control.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  String _role = 'Mitra';
  int _step = 1;
  bool _submitted = false;
  bool _mitraTerms = false;

  final TextEditingController _mitraNameController = TextEditingController();
  final TextEditingController _mitraEmailController = TextEditingController();
  final TextEditingController _mitraWaController = TextEditingController();
  final TextEditingController _mitraPassController = TextEditingController();
  final TextEditingController _titikNameController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _kapasitasController = TextEditingController();
  final TextEditingController _bankAccountController = TextEditingController();
  final TextEditingController _rekController = TextEditingController();
  final TextEditingController _pemilikController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _userContactController = TextEditingController();
  final TextEditingController _userPassController = TextEditingController();
  String _metodePencairan = 'bank';

  @override
  void dispose() {
    _mitraNameController.dispose();
    _mitraEmailController.dispose();
    _mitraWaController.dispose();
    _mitraPassController.dispose();
    _titikNameController.dispose();
    _alamatController.dispose();
    _kapasitasController.dispose();
    _bankAccountController.dispose();
    _rekController.dispose();
    _pemilikController.dispose();
    _userNameController.dispose();
    _userContactController.dispose();
    _userPassController.dispose();
    super.dispose();
  }

  static TextStyle _labelStyle() {
    return TextStyle(
      fontSize: AppTypography.textSm,
      fontWeight: FontWeight.w600,
      color: appColor(AppColors.textHeading),
    );
  }

  static TextStyle _hintStyle() {
    return TextStyle(
      fontSize: AppTypography.textXs,
      color: appColor(AppColors.textSecondary),
    );
  }

  static TextStyle _inputStyle() {
    return TextStyle(
      fontSize: AppTypography.textBase,
      color: appColor(AppColors.textPrimary),
    );
  }

  Widget _formLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Text(label, style: _labelStyle()),
    );
  }

  Widget _hint(String hint) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Text(hint, style: _hintStyle()),
    );
  }

  Widget _textField(
    TextEditingController controller, {
    String? hint,
    bool obscure = false,
    int? maxLines,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      maxLines: maxLines ?? (obscure ? 1 : null),
      decoration: InputDecoration(hintText: hint),
      style: _inputStyle(),
    );
  }

  String get _stepTitle {
    switch (_step) {
      case 1:
        return 'Akun & Penanggung Jawab';
      case 2:
        return 'Titik Kumpul';
      default:
        return 'Pencairan';
    }
  }

  void _selectRole(String role) {
    setState(() {
      _role = role;
      _step = 1;
    });
  }

  Widget _userForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _formLabel('Nama Lengkap'),
        _textField(_userNameController, hint: 'Nama lengkap Anda'),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Nomor HP (08xx / +62) atau Email'),
        _textField(
          _userContactController,
          hint: 'contoh@email.com atau 0812xxxx',
        ),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Kata Sandi'),
        _textField(
          _userPassController,
          hint: 'Minimal 6 karakter',
          obscure: true,
        ),
        const SizedBox(height: AppSpacing.md),
        PupopPillButton(
          label: 'Buat Akun User',
          full: true,
          onPressed: () => setState(() => _submitted = true),
        ),
      ],
    );
  }

  Widget _mitraStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _formLabel('Nama Penanggung Jawab'),
        _textField(_mitraNameController, hint: 'Nama lengkap penanggung jawab'),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Email'),
        _textField(_mitraEmailController, hint: 'mitra@titikkumpul.id'),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Nomor HP WhatsApp'),
        _textField(_mitraWaController, hint: '0812xxxx atau +62'),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Kata Sandi'),
        _textField(
          _mitraPassController,
          hint: 'Minimal 6 karakter',
          obscure: true,
        ),
        const SizedBox(height: AppSpacing.md),
        const PupopCallout(
          message:
              'Perubahan rekening & pin lokasi memerlukan verifikasi admin.',
          accent: PupopCalloutAccent.warning,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: _mitraTerms,
              onChanged: (bool? value) {
                setState(() {
                  _mitraTerms = value ?? false;
                });
              },
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                'Saya menyetujui Syarat & Ketentuan Mitra serta menyatakan data yang diisi benar.',
                style: _hintStyle(),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        PupopPillButton(
          label: 'Lanjut ke Titik Kumpul',
          full: true,
          onPressed: () => setState(() => _step = 2),
        ),
      ],
    );
  }

  Widget _mitraStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _formLabel('Nama Titik Kumpul'),
        _textField(
          _titikNameController,
          hint: 'Contoh: Bank Popok Bekasi Utara',
        ),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Alamat Lengkap'),
        _textField(
          _alamatController,
          hint: 'Jalan, RT/RW, Kelurahan, Kecamatan, Kota',
          maxLines: 2,
        ),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Pin Lokasi'),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            border: Border.all(color: appColor(AppColors.border)),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Column(
            children: [
              PupopPillButton(
                label: '📍 Ambil Lokasi / Atur Pin',
                onPressed: () {},
              ),
              const SizedBox(height: AppSpacing.xs),
              Text('Koordinat: -6.2088, 106.8456', style: _hintStyle()),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Jam Operasional'),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(hintText: '08:00'),
                style: _inputStyle(),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: TextField(
                decoration: const InputDecoration(hintText: '17:00'),
                style: _inputStyle(),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Kapasitas Maksimal (kg)'),
        _textField(_kapasitasController, hint: 'Contoh: 100'),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            PupopPillButton(
              label: 'Kembali',
              onPressed: () => setState(() => _step = 1),
            ),
            const SizedBox(width: AppSpacing.sm),
            PupopPillButton(
              label: 'Lanjut ke Pencairan',
              onPressed: () => setState(() => _step = 3),
            ),
          ],
        ),
      ],
    );
  }

  Widget _mitraStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _formLabel('Metode Pencairan'),
        DropdownButton<String>(
          value: _metodePencairan,
          items: <DropdownMenuItem<String>>[
            const DropdownMenuItem(value: 'bank', child: Text('Bank')),
            const DropdownMenuItem(value: 'ewallet', child: Text('E-Wallet')),
          ],
          onChanged: (String? value) {
            setState(() {
              _metodePencairan = value ?? 'bank';
            });
          },
        ),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Nama Bank atau E-Wallet'),
        _textField(
          _bankAccountController,
          hint: 'Contoh: BCA / Mandiri / DANA / OVO',
        ),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Nomor Rekening / Akun'),
        _textField(_rekController, hint: 'Masukkan nomor rekening atau akun'),
        const SizedBox(height: AppSpacing.md),
        _formLabel('Nama Pemilik Rekening'),
        _textField(_pemilikController, hint: 'Sesuai buku tabungan / akun'),
        _hint('Harus sama dengan nama penanggung jawab untuk audit trail.'),
        const SizedBox(height: AppSpacing.md),
        const PupopCallout(
          message: 'Perubahan rekening & pin lokasi setelah aktif memerlukan verifikasi admin.',
          accent: PupopCalloutAccent.warning,
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            PupopPillButton(
              label: 'Kembali',
              onPressed: () => setState(() => _step = 2),
            ),
            const SizedBox(width: AppSpacing.sm),
            PupopPillButton(
              label: 'Kirim Pendaftaran Mitra',
              onPressed: () => setState(() => _submitted = true),
            ),
          ],
        ),
      ],
    );
  }

  Widget _mitraForm() {
    switch (_step) {
      case 1:
        return _mitraStep1();
      case 2:
        return _mitraStep2();
      default:
        return _mitraStep3();
    }
  }

  Widget _submittedPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Menunggu Verifikasi',
          style: TextStyle(
            fontSize: AppTypography.displaySm,
            fontWeight: FontWeight.bold,
            color: appColor(AppColors.textHeading),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Data pendaftaran Anda telah diterima. Kami akan mengirim notifikasi setelah akun aktif.',
          style: TextStyle(
            fontSize: AppTypography.textSm,
            color: appColor(AppColors.textSecondary),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        PupopPillButton(
          label: 'Kembali ke Beranda',
          full: true,
          onPressed: () => context.go('/home'),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: appColor(AppColors.primary),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.header),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Puppop',
            style: TextStyle(
              fontSize: AppTypography.textBase,
              fontWeight: FontWeight.bold,
              color: appColor(AppColors.onPrimary),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Buat Akun Baru',
            style: TextStyle(
              fontSize: AppTypography.displaySm,
              fontWeight: FontWeight.bold,
              color: appColor(AppColors.onPrimary),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Pilih peran dan lengkapi data pendaftaranmu.',
            style: TextStyle(
              fontSize: AppTypography.textSm,
              color: appColor(AppColors.primaryTint),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool roleUserLocked = _step > 1 && _role == 'Mitra';
    return Scaffold(
      body: Container(
        color: appColor(AppColors.background),
        child: Column(
          children: [
            _buildHeader(),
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
                        RoleSegmentedControl(
                          selectedRole: _role,
                          onChanged: _selectRole,
                          disabled: roleUserLocked,
                        ),
                        if (_submitted)
                          _submittedPanel()
                        else ...[
                          if (_role == 'Mitra') ...[
                            AppStepper(
                              current: _step,
                              total: 3,
                              title: _stepTitle,
                            ),
                            _mitraForm(),
                          ],
                          if (_role == 'User') _userForm(),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Sudah punya akun?',
                          style: TextStyle(
                            fontSize: AppTypography.textSm,
                            color: appColor(AppColors.textSecondary),
                          ),
                        ),
                        InkWell(
                          onTap: () => context.go('/login'),
                          child: Text(
                            'Masuk di sini',
                            style: TextStyle(
                              fontSize: AppTypography.textSm,
                              fontWeight: FontWeight.w600,
                              color: appColor(AppColors.primary),
                            ),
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
