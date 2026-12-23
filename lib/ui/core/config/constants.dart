// Konstanta global aplikasi dan agregasi token desain.
// Semua nilai desain (warna, spacing, radius, tipografi) di-export dari file
// token di lib/ui/core/theme/ agar tidak ada hardcode di luar satu tempat.
export 'package:pupop/ui/core/theme/app_colors.dart';
export 'package:pupop/ui/core/theme/app_typography.dart';
export 'package:pupop/ui/core/theme/app_spacing.dart';
export 'package:pupop/ui/core/theme/app_radius.dart';

class AppConstants {
  AppConstants._();

  // Minimum touch target (mengikuti Material).
  static const double minTapTarget = 48.0;

  // Ukuran viewport acuan (prototipe 390 x 844).
  static const double viewportWidth = 390.0;
  static const double viewportHeight = 844.0;

  // Tinggi header/nav.
  static const double headerHeight = 56.0;
  static const double navHeight = 64.0;

  // Tinggi header hero (hero-header) dan tinggi bottom nav.
  static const double heroHeaderHeight = 106.0;
  static const double bottomNavHeight = 68.0;
}
