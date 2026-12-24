// AuthRepositoryImpl: implementasi kontrak AuthRepository dengan
// LocalStorageDataSource (simulasi persistensi lokal).
import 'package:pupop/data/datasources/local_storage_datasource.dart';
import 'package:pupop/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({LocalStorageDataSource? localStorage})
      : localStorage = localStorage ?? LocalStorageDataSource() {
    _loadFromStorage();
  }

  final LocalStorageDataSource localStorage;
  bool _hasSession = false;
  String _role = 'user';

  @override
  bool get hasSession => _hasSession;

  @override
  Future<bool> login({required String identifier, required String password}) async {
    if (identifier.trim().isEmpty || password.isEmpty) {
      return false;
    }
    _role = await _loadRole();
    await localStorage.save('pupop_auth_session', <String, dynamic>{
      'identifier': identifier,
      'role': _role,
    });
    _hasSession = true;
    return true;
  }

  @override
  Future<void> logout() async {
    await localStorage.remove('pupop_auth_session');
    _hasSession = false;
    _role = 'user';
  }

  // Role akun aktif ('user' | 'mitra').
  @override
  String get role => _role;

  @override
  Future<void> selectRole(String role) async {
    if (role != 'user' && role != 'mitra') {
      return;
    }
    _role = role;
    await localStorage.save('pupop_role', <String, dynamic>{'role': role});
  }

  Future<void> _loadFromStorage() async {
    final Map<String, dynamic>? session = await localStorage.load('pupop_auth_session');
    if (session != null) {
      _hasSession = true;
    }
    await _loadRole();
  }

  Future<String> _loadRole() async {
    final Map<String, dynamic>? stored = await localStorage.load('pupop_role');
    if (stored != null) {
      final String? role = stored['role'] as String?;
      if (role == 'user') {
        _role = 'user';
      } else if (role == 'mitra') {
        _role = 'mitra';
      }
    }
    return _role;
  }
}
