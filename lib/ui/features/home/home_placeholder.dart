// Placeholder halaman /home (Batch 2 sementara) — dipindahkan dari
// lib/ui/core/widgets/home_placeholder.dart ke lib/ui/features/home/.
import 'package:material_ui/material_ui.dart';

class HomePlaceholderView extends StatelessWidget {
  const HomePlaceholderView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Beranda (placeholder)'),
      ),
    );
  }
}
