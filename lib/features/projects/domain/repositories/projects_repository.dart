import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/entities/entities.dart';

/// Mobile Phase 5, part 2 (`projects`): CRUD básico + membresías dentro
/// del techo de rol (ADR-0030). Creating a project is offline-first
/// (ADR-0031: it's one of the sync protocol's aggregates) — everything
/// else here (editing, deleting, and managing members) is REST-only,
/// since the sync protocol only ever supports a project's *creation*.
abstract class ProjectsRepository {
  /// A live view of every locally-known project for [organizationId] —
  /// reads [AppDatabase] directly, never the network, so this works
  /// offline and updates itself as [SyncEngine] creates/pulls rows.
  Stream<List<Project>> watchProjects(String organizationId);

  /// Count of this project's observations still `status == 'open'` and
  /// not hidden — fully local, same as [watchProjects]. Drives the
  /// project card/detail "needs attention" badge.
  Stream<int> watchOpenObservationsCount(String projectId);

  /// Count of this project's checklists that are the current version,
  /// not finished, and not archived — fully local, same as
  /// [watchProjects].
  Stream<int> watchActiveChecklistsCount(String projectId);

  /// Writes a new project row locally (its permanent id, generated here)
  /// and queues it for the next sync — always succeeds immediately,
  /// online or not.
  Future<Result<Empty, AppFailure>> createProject({
    required String organizationId,
    required String name,
  });

  /// `PATCH /projects/{id}` — requires [project] to already have a
  /// [Project.serverId] (REST-only, so it can't act on a project that
  /// hasn't synced yet).
  Future<Result<Empty, AppFailure>> updateProject({
    required Project project,
    required String name,
  });

  /// `DELETE /projects/{id}` — same [Project.serverId] requirement as
  /// [updateProject].
  Future<Result<Empty, AppFailure>> deleteProject(Project project);

  /// `GET /projects/{id}/members`.
  Future<Result<List<ProjectMember>, AppFailure>> listMembers(
    String projectServerId,
  );

  /// `DELETE /projects/{id}/members/{userId}`.
  Future<Result<Empty, AppFailure>> removeMember({
    required String projectServerId,
    required String userId,
  });
}
