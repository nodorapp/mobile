import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

/// Owns every value this app keeps in the OS-encrypted keystore: the
/// backend's own access/refresh token pair (ADR-0019, ADR-0029 — never a
/// Firebase token, which is only ever used once to obtain these) and a
/// per-install device id used to identify this device's session (ADR-0022).
@lazySingleton
class SecureStorageService {
  const SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _deviceIdKey = 'device_id';

  Future<String?> get accessToken => _storage.read(key: _accessTokenKey);

  Future<String?> get refreshToken => _storage.read(key: _refreshTokenKey);

  Future<void> setTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }

  /// A session is restorable whenever a refresh token is on file — the
  /// access token is short-lived (15 min) and field work never depends on
  /// it still being valid (ADR-0019), so presence of the refresh token is
  /// what "signed in" means on cold start, not the access token.
  Future<bool> get hasSession async {
    final value = await refreshToken;
    return value != null && value.isNotEmpty;
  }

  /// A stable id for this install, generated once and persisted. Sent as
  /// `device_id` on login so the backend can track one session per device
  /// (ADR-0022) instead of one per login.
  Future<String> get deviceId async {
    final existing = await _storage.read(key: _deviceIdKey);
    if (existing != null && existing.isNotEmpty) return existing;

    final generated = const Uuid().v4();
    await _storage.write(key: _deviceIdKey, value: generated);
    return generated;
  }

  Future<void> clear() => _storage.deleteAll();
}
