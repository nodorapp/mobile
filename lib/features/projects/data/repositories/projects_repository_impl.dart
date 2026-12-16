import 'dart:convert';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/data/datasources/projects_remote_datasource.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: ProjectsRepository)
class ProjectsRepositoryImpl with NetworkMixin implements ProjectsRepository {
  ProjectsRepositoryImpl(this._db, this._syncEngine, this._remote);

  final AppDatabase _db;
  final SyncEngine _syncEngine;
  final ProjectsRemoteDatasource _remote;
  final _uuid = const Uuid();

  @override
  Stream<List<Project>> watchProjects(String organizationId) {
    return (_db.select(_db.localProjects)
          ..where((t) => t.organizationId.equals(organizationId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(_toProject).toList());
  }

  @override
  Stream<int> watchOpenObservationsCount(String projectId) {
    final count = _db.localObservations.id.count();
    final query = _db.selectOnly(_db.localObservations)
      ..addColumns([count])
      ..where(
        _db.localObservations.projectId.equals(projectId) &
            _db.localObservations.status.equals('open') &
            _db.localObservations.isHidden.equals(false),
      );
    return query.watchSingle().map((row) => row.read(count) ?? 0);
  }

  @override
  Stream<int> watchActiveChecklistsCount(String projectId) {
    final count = _db.localChecklists.id.count();
    final query = _db.selectOnly(_db.localChecklists)
      ..addColumns([count])
      ..where(
        _db.localChecklists.projectId.equals(projectId) &
            _db.localChecklists.isFinished.equals(false) &
            _db.localChecklists.isArchived.equals(false) &
            _db.localChecklists.isCurrent.equals(true),
      );
    return query.watchSingle().map((row) => row.read(count) ?? 0);
  }

  @override
  Future<Result<Empty, AppFailure>> createProject({
    required String organizationId,
    required String name,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now();
    await _db.into(_db.localProjects).insert(
          LocalProjectsCompanion.insert(
            id: id,
            organizationId: organizationId,
            name: name,
            createdAt: now,
          ),
        );
    await _syncEngine.enqueue(
      entityType: SyncEntityType.project,
      clientUuid: id,
      payload: {'organization_id': organizationId, 'name': name},
    );
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> updateProject({
    required Project project,
    required String name,
  }) {
    return ifHasConnection(() async {
      final serverId = project.serverId!;
      await _remote.updateProject(
        projectServerId: serverId,
        name: name,
        isFinished: project.isFinished,
        address: project.addressJson == null
            ? null
            : jsonDecode(project.addressJson!),
        investmentAmount: project.investmentAmount,
        surfaceArea: project.surfaceArea,
      );
      await (_db.update(_db.localProjects)
            ..where((t) => t.serverId.equals(serverId)))
          .write(LocalProjectsCompanion(name: Value(name)));
      return empty;
    });
  }

  @override
  Future<Result<Empty, AppFailure>> deleteProject(Project project) {
    return ifHasConnection(() async {
      final serverId = project.serverId!;
      await _remote.deleteProject(serverId);
      await (_db.delete(_db.localProjects)
            ..where((t) => t.serverId.equals(serverId)))
          .go();
      return empty;
    });
  }

  @override
  Future<Result<List<ProjectMember>, AppFailure>> listMembers(
    String projectServerId,
  ) {
    return ifHasConnection(() async {
      final data = await _remote.listMembers(projectServerId);
      return data.cast<Map<String, dynamic>>().map(_toMember).toList();
    });
  }

  @override
  Future<Result<Empty, AppFailure>> removeMember({
    required String projectServerId,
    required String userId,
  }) {
    return ifHasConnection(() async {
      await _remote.removeMember(
        projectServerId: projectServerId,
        userId: userId,
      );
      return empty;
    });
  }

  @override
  Future<Result<Empty, AppFailure>> confirmLocation({
    required Project project,
    required double latitude,
    required double longitude,
  }) async {
    await (_db.update(_db.localProjects)
          ..where((t) => t.id.equals(project.id)))
        .write(
      LocalProjectsCompanion(
        latitude: Value(latitude),
        longitude: Value(longitude),
      ),
    );
    await _syncEngine.enqueue(
      entityType: SyncEntityType.locationConfirm,
      clientUuid: _uuid.v4(),
      payload: {
        'project_id': project.id,
        'latitude': latitude,
        'longitude': longitude,
      },
    );
    return const Result.success(empty);
  }

  @override
  Stream<List<ProjectProgressSnapshot>> watchProgressSnapshots(
    String projectId,
  ) {
    return (_db.select(_db.localProjectProgressSnapshots)
          ..where((t) => t.projectId.equals(projectId))
          ..orderBy([(t) => OrderingTerm.asc(t.recordedOn)]))
        .watch()
        .map((rows) => rows.map(_toProgressSnapshot).toList());
  }

  @override
  Future<Result<Empty, AppFailure>> addProgressSnapshot({
    required String projectId,
    required DateTime recordedOn,
    required int percent,
  }) async {
    final id = _uuid.v4();
    await _db.into(_db.localProjectProgressSnapshots).insert(
          LocalProjectProgressSnapshotsCompanion.insert(
            id: id,
            projectId: projectId,
            recordedOn: recordedOn,
            percent: percent,
          ),
        );
    await _syncEngine.enqueue(
      entityType: SyncEntityType.progressSnapshot,
      clientUuid: id,
      payload: {
        'project_id': projectId,
        'recorded_on': recordedOn.toIso8601String().split('T').first,
        'percent': percent,
      },
    );
    return const Result.success(empty);
  }

  Project _toProject(LocalProject row) {
    return Project(
      id: row.id,
      serverId: row.serverId,
      organizationId: row.organizationId,
      name: row.name,
      addressJson: row.addressJson,
      investmentAmount: row.investmentAmount,
      surfaceArea: row.surfaceArea,
      latitude: row.latitude,
      longitude: row.longitude,
      locationRecordedAt: row.locationRecordedAt,
      locationRecordedBy: row.locationRecordedBy,
      isFinished: row.isFinished,
      createdAt: row.createdAt,
    );
  }

  ProjectProgressSnapshot _toProgressSnapshot(
    LocalProjectProgressSnapshot row,
  ) {
    return ProjectProgressSnapshot(
      id: row.id,
      serverId: row.serverId,
      projectId: row.projectId,
      recordedOn: row.recordedOn,
      percent: row.percent,
    );
  }

  ProjectMember _toMember(Map<String, dynamic> data) {
    return ProjectMember(
      userId: data['user_id'] as String,
      email: data['email'] as String,
      name: data['name'] as String,
      organizationId: data['organization_id'] as String,
      roleId: data['role_id'] as String,
      roleName: data['role_name'] as String,
      isActive: data['is_active'] as bool,
    );
  }
}
