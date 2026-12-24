// LogoutUseCase: keluar dari akun (domain murni).
import 'package:pupop/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  const LogoutUseCase({required this.repository});

  final AuthRepository repository;

  Future<void> execute() {
    return repository.logout();
  }
}
