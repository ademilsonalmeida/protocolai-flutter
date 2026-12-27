import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/models/account.dart';

/// Guarda os tokens fora do alcance de outros aplicativos.
abstract interface class SessionStore {
  Future<Session?> read();

  Future<void> write(Session session);

  Future<void> clear();
}

/// Keychain no iOS e chave do Android Keystore no Android.
class SecureSessionStore implements SessionStore {
  const SecureSessionStore([
    this._storage = const FlutterSecureStorage(
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
    ),
  ]);

  static const _key = 'session';

  final FlutterSecureStorage _storage;

  @override
  Future<Session?> read() async {
    final text = await _storage.read(key: _key);
    return text == null
        ? null
        : Session.fromJson(jsonDecode(text) as Map<String, Object?>);
  }

  @override
  Future<void> write(Session session) =>
      _storage.write(key: _key, value: jsonEncode(session.toJson()));

  @override
  Future<void> clear() => _storage.delete(key: _key);
}
