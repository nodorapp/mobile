import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';

/// The backend's own user profile (`GET /me`), distinct from [AuthUser]
/// (the Firebase identity at sign-in time) — this is Phase 2 scope per
/// ADR-0037: [currentOrganizationId] is session-landing convenience only,
/// never consulted for authorization.
@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String email,
    required String displayName,
    required String phone,
    required String avatarUrl,
    String? currentOrganizationId,
  }) = _UserProfile;
}
