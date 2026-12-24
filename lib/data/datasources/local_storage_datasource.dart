// LocalStorageDataSource: penyimpanan JSON lokal (cache/persistensi)
// menggunakan dart:io dengan format satu file berisi semua key.
import 'dart:convert';
import 'dart:io';

class LocalStorageDataSource {
  LocalStorageDataSource({File? file})
      : _file = file ?? File('${Directory.systemTemp.path}/pupop_local_storage.json');

  final File _file;
  final Map<String, Map<String, dynamic>> _cache = <String, Map<String, dynamic>>{};
  bool _loaded = false;

  Future<void> _ensureLoaded() async {
    if (_loaded) {
      return;
    }
    _loaded = true;
    if (!_file.existsSync()) {
      return;
    }
    try {
      final dynamic raw = jsonDecode(_file.readAsStringSync()) as Map<String, dynamic>;
      final dynamic keys = raw['keys'];
      if (keys is Map<String, dynamic>) {
        _cache.addAll(keys.cast<String, Map<String, dynamic>>());
      }
    } catch (_) {
      // abaikan file rusak, mulai dari kosong
    }
  }

  Future<Map<String, dynamic>?> load(String key) async {
    await _ensureLoaded();
    return _cache[key];
  }

  Future<void> save(String key, Map<String, dynamic> value) async {
    await _ensureLoaded();
    _cache[key] = value;
    await _file.writeAsString(jsonEncode(<String, dynamic>{'keys': _cache}));
  }

  Future<void> remove(String key) async {
    await _ensureLoaded();
    _cache.remove(key);
    await _file.writeAsString(jsonEncode(<String, dynamic>{'keys': _cache}));
  }
}
