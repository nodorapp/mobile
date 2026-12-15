import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';

class BackendSession {
  const BackendSession({required this.accessToken, required this.refreshToken});

  final String accessToken;
  final String refreshToken;
}

/// Talks to the sessions module's HTTP routes
/// (`api/internal/sessions/http/handlers.go`) — the backend side of
/// ADR-0029's Firebase-token-for-session exchange and ADR-0022's
/// per-device sessions.
@lazySingleton
class AuthRemoteDatasource with RequestMixin {
  /// `POST /auth/login` — exchanges a Firebase ID token for the backend's
  /// own access/refresh token pair (ADR-0029). `deviceId` must be stable
  /// per install so logging in again on the same device rotates that
  /// device's session instead of creating a new one (ADR-0022).
  Future<BackendSession> login({
    required String firebaseIdToken,
    required String deviceId,
  }) async {
    final data = await post<Map<String, dynamic>>(
      path: '/auth/login',
      body: {
        'id_token': firebaseIdToken,
        'device_id': deviceId,
        'device_name': _deviceName,
        'platform': _platform,
      },
    );

    return BackendSession(
      accessToken: data['access_token'] as String,
      refreshToken: data['refresh_token'] as String,
    );
  }

  /// `GET /auth/sessions` — this user's active sessions across devices.
  Future<List<Map<String, dynamic>>> listSessions() async {
    final data = await get<List<dynamic>>(path: '/auth/sessions');
    return data.cast<Map<String, dynamic>>();
  }

  /// `DELETE /auth/sessions/{id}` — revokes one session. Responds 204.
  Future<void> revokeSession(String sessionId) async {
    await delete<dynamic>(path: '/auth/sessions/$sessionId');
  }

  // No device_info_plus dependency yet (Fase 8 polish territory) — good
  // enough to tell sessions apart on the future "active sessions" screen
  // (ADR-0022) without a real device model name.
  String get _deviceName => '$_platform device';

  String get _platform {
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    return 'other';
  }
}
