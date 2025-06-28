import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LocalStorage {
  LocalStorage(this._storage);

  final FlutterSecureStorage _storage;

  Future<void> setString({required String key, required String value}) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> getString({required String key}) async {
    return await _storage.read(key: key);
  }

  Future<void> setObject({required String key, required Object value}) async {
    await _storage.write(key: key, value: jsonEncode(value));
  }

  Future<dynamic> getObject({required String key}) async {
    final value = await _storage.read(key: key);
    if (value == null) return null;
    try {
      return jsonDecode(value);
    } catch (e) {
      return null;
    }
  }

  Future<void> remove({required String key}) async {
    await _storage.delete(key: key);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }

  Future<bool> containsKey({required String key}) async {
    return await _storage.containsKey(key: key);
  }
}
