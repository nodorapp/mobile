import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:nodorap/features/auth/data/datasources/firebase_google_auth_datasource.dart';
import 'package:nodorap/features/auth/domain/domain.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl with NetworkMixin implements AuthRepository {
  AuthRepositoryImpl(
    this._googleAuth,
    this._remote,
    this._secureStorage,
    this._authNotifier,
  );

  final FirebaseGoogleAuthDatasource _googleAuth;
  final AuthRemoteDatasource _remote;
  final SecureStorageService _secureStorage;
  final AuthNotifier _authNotifier;

  @override
  Future<Result<AuthUser, AppFailure>> signInWithGoogle() {
    return ifHasConnection(() async {
      final googleResult = await _googleAuth.signIn();
      if (googleResult == null) {
        throw const AppException.cancelled();
      }

      final deviceId = await _secureStorage.deviceId;
      final session = await _remote.login(
        firebaseIdToken: googleResult.firebaseIdToken,
        deviceId: deviceId,
      );

      await _authNotifier.setAuthenticated(
        accessToken: session.accessToken,
        refreshToken: session.refreshToken,
      );

      return AuthUser(
        id: googleResult.uid,
        email: googleResult.email,
        displayName: googleResult.displayName,
        photoUrl: googleResult.photoUrl,
      );
    });
  }

  @override
  Future<Result<Empty, AppFailure>> logout() {
    return ifHasConnection(() async {
      final deviceId = await _secureStorage.deviceId;
      await _revokeCurrentSessionBestEffort(deviceId);

      await _googleAuth.signOut();
      await _authNotifier.logout();

      return empty;
    });
  }

  /// Best-effort: a failure here (offline, session already gone, ...)
  /// still signs the user out locally — ADR-0022's session list is a
  /// convenience, not the source of truth for whether this device is
  /// allowed to be signed out.
  Future<void> _revokeCurrentSessionBestEffort(String deviceId) async {
    try {
      final sessions = await _remote.listSessions();
      final currentSessionId = sessions
          .firstWhere(
            (s) => s['device_id'] == deviceId,
            orElse: () => const {},
          )['id'] as String?;

      if (currentSessionId != null) {
        await _remote.revokeSession(currentSessionId);
      }
    } catch (_) {
      // Swallowed deliberately — see doc comment above.
    }
  }
}
