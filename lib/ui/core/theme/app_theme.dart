// Tema aplikasi (Material 3) berbasis token desain.
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/theme/app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTypography.fontFamily,
    );
  }
}
