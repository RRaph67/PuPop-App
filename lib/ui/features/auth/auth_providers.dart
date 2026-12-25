import 'package:flutter_riverpod/flutter_riverpod.dart';

// TODO(Scope): ganti dengan penyimpanan lokal (SharedPreferences) yang sebenarnya.
// Dummy state untuk tahap sekarang: sesi belum ada.
class AuthSessionNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setSession(bool value) => state = value;

  void clearSession() => state = false;
}

final hasSessionProvider = NotifierProvider<AuthSessionNotifier, bool>(
  AuthSessionNotifier.new,
);
