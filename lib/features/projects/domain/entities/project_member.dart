import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_member.freezed.dart';

/// One entry of `GET /projects/{id}/members`.
@freezed
abstract class ProjectMember with _$ProjectMember {
  const factory ProjectMember({
    required String userId,
    required String email,
    required String name,
    required String organizationId,
    required String roleId,
    required String roleName,
    required bool isActive,
  }) = _ProjectMember;
}
