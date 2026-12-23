// Token warna desain Pupop (sesuai docs/DESIGN_SYSTEM.md).
// Semua nilai desain hidup di sini; views/widgets hanya mengambil nilai dari token.
import 'dart:ui' show Color;

class AppColors {
  AppColors._();

  // Brand teal
  static const String primary = '#27bec9';
  static const String primaryDark = '#1ea7b2';
  static const String primaryDeep = '#147a84';
  static const String primarySoft = '#b8eaef';
  static const String primaryTint = '#e8f7f8';
  static const String primaryText = '#0f4c55';

  // Aksen & status
  static const String warning = '#f26d41';
  static const String warningSoft = '#fff1e8';
  static const String success = '#16a34a';
  static const String danger = '#ff4d4f';
  static const String dangerSoft = '#f9d5d5';

  // Latar belakang & permukaan
  static const String background = '#f3f9fa';
  static const String surface = '#ffffff';
  static const String border = '#e6eff1';

  // Teks
  static const String textPrimary = '#0f4c55';
  static const String textHeading = '#122126';
  static const String textSecondary = '#6f7f86';
  static const String textMuted = '#9aa7ad';

  // Warna di atas warna primary
  static const String onPrimary = '#ffffff';
  static const String iconMuted = '#8a989e';
}

// Konversi hex token ('#rrggbb') ke Color untuk pemakaian di widget.
Color appColor(String hex) {
  final value = int.parse(hex.replaceFirst('#', ''), radix: 16);
  return Color.fromARGB(
    0xFF,
    (value >> 16) & 0xFF,
    (value >> 8) & 0xFF,
    value & 0xFF,
  );
}
