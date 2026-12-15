import 'package:freezed_annotation/freezed_annotation.dart';

part 'organization_member.freezed.dart';

/// One entry of `GET /organizations/{id}/members`. [isOwner] mirrors
/// the backend's own `Membership.IsOwner` (role id == the organization's
/// 'owner' system role) — the same flag `billing.manage` is reserved
/// for (`internal/migrations/00001_initial_schema.sql`'s seed: "admin:
/// everything except billing.manage and role.manage"), so this is the
/// one place this app needs to read a role at all: gating the upgrade
/// button.
@freezed
abstract class OrganizationMember with _$OrganizationMember {
  const factory OrganizationMember({
    required String userId,
    required String email,
    required String name,
    required String roleId,
    required String roleName,
    required bool isOwner,
  }) = _OrganizationMember;
}
