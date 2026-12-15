import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/domain/entities/entities.dart';

/// The organizations feature's slice of `/me` needed for Phase 2
/// (ADR-0037): reading and switching `current_organization_id`. Listing
/// the organizations themselves is [OrganizationsRepository].
abstract class ProfileRepository {
  /// `GET /me`.
  Future<Result<UserProfile, AppFailure>> getMyProfile();

  /// `PATCH /me` — updates only `current_organization_id`, re-sending the
  /// rest of the profile unchanged (the backend's `PATCH /me` still
  /// requires `display_name`; ADR-0037 reuses that existing endpoint
  /// rather than adding a dedicated one). Purely session-landing
  /// convenience — never consulted for authorization.
  Future<Result<UserProfile, AppFailure>> switchActiveOrganization(
    String organizationId,
  );
}
