import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/domain/entities/entities.dart';

/// Mobile Phase 5 scope: `listar` + `cambiar activa`. Switching is
/// [ProfileRepository.switchActiveOrganization] — this is only the list.
abstract class OrganizationsRepository {
  /// `GET /organizations` — every organization the signed-in user
  /// belongs to, in no particular order.
  Future<Result<List<OrganizationSummary>, AppFailure>> listMyOrganizations();

  /// `GET /organizations/{id}/members` — added in Phase 7 so
  /// `billing`'s upgrade button can gate itself on [OrganizationMember
  /// .isOwner] without this module having to duplicate the backend's
  /// own RBAC decision.
  Future<Result<List<OrganizationMember>, AppFailure>> listMembers(
    String organizationId,
  );
}
