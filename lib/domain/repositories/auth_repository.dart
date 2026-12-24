// AuthRepository: antarmuka akses akun (domain murni).
abstract class AuthRepository {
  bool get hasSession;
  Future<bool> login({required String identifier, required String password});
  Future<void> logout();
}
