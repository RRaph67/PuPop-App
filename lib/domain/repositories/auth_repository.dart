// AuthRepository: antarmuka akses akun (domain murni).
abstract class AuthRepository {
  bool get hasSession;
  String get role;
  Future<bool> login({required String identifier, required String password});
  Future<void> logout();
  Future<void> selectRole(String role);
}
