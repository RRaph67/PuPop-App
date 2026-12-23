// Root aplikasi: MaterialApp.router + tema desain (AppTheme.lightTheme()).
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/router/app_router.dart';
import 'package:pupop/ui/core/theme/app_theme.dart';

void main() {
  runApp(const PupopApp());
}

class PupopApp extends StatelessWidget {
  const PupopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp.router(
        title: 'Pupop',
        theme: AppTheme.lightTheme(),
        routerConfig: pupopRouter,
      ),
    );
  }
}
