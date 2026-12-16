import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.freezed.dart';

/// Mirrors a `LocalProjects` row (the offline-first source of truth —
/// mobile Phase 5 reads projects locally, never via a live `GET`). [id]
/// is this device's permanent local identity for the project; [serverId]
/// is null until the "project" push mutation that created it succeeds —
/// editing, deleting, and viewing members all require a [serverId]
/// (those are REST-only, not part of ADR-0031's offline sync scope).
@freezed
abstract class Project with _$Project {
  const factory Project({
    required String id,
    required String organizationId,
    required String name,
    required bool isFinished,
    required DateTime createdAt,
    String? serverId,
    // Never edited by this client's own UI yet — round-tripped verbatim
    // on update so a project's address (possibly set by another client)
    // isn't silently wiped by `PATCH /projects/{id}`, which replaces the
    // whole record rather than merging it.
    String? addressJson,
    double? investmentAmount,
    double? surfaceArea,
    double? latitude,
    double? longitude,
    // Set only by a "project_location_confirm" mutation, and only ever
    // filled in locally once the pull reconciles the server's own
    // timestamp/attribution back — never set by this client directly.
    DateTime? locationRecordedAt,
    String? locationRecordedBy,
  }) = _Project;
}
