import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';

/// The signed-in user, as far as this app's UI needs to know — identity
/// only (ADR-0019: the backend's access token itself carries nothing
/// more). Organization membership, role, and entitlements are looked up
/// separately once there's an active organization (ADR-0030, ADR-0037).
@freezed
abstract class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String email,
    String? displayName,
    String? photoUrl,
  }) = _AuthUser;
}
