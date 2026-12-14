import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/domain/entities/entities.dart';

/// The auth feature's single entry point for the rest of the app.
///
/// [AuthUser] here is only ever the Firebase identity (uid/email/name/
/// photo) returned at sign-in time — the backend's own user profile
/// (`GET /me`, `current_organization_id`, ADR-0037) is Phase 2 scope, not
/// needed to get a signed-in session working.
abstract class AuthRepository {
  /// Runs the full Google sign-in flow: Google → Firebase → exchanges the
  /// resulting Firebase ID token for the backend's own session (ADR-0029)
  /// and persists it. On success, [AuthNotifier] has already been told.
  Future<Result<AuthUser, AppFailure>> signInWithGoogle();

  /// Revokes this device's session on the backend (best-effort — a failure
  /// here still signs the user out locally, ADR-0022), signs out of
  /// Firebase/Google, and clears the local session.
  Future<Result<Empty, AppFailure>> logout();
}
