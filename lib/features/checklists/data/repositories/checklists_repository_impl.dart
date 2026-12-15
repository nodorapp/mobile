import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/data/datasources/checklists_remote_datasource.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: ChecklistsRepository)
class ChecklistsRepositoryImpl
    with NetworkMixin
    implements ChecklistsRepository {
  ChecklistsRepositoryImpl(this._db, this._syncEngine, this._remote);

  final AppDatabase _db;
  final SyncEngine _syncEngine;
  final ChecklistsRemoteDatasource _remote;
  final _uuid = const Uuid();

  @override
  Future<Result<List<ChecklistTemplateSummary>, AppFailure>> listTemplates(
    String organizationId,
  ) {
    return ifHasConnection(() async {
      final data = await _remote.listTemplates(organizationId);
      return data.cast<Map<String, dynamic>>().map(_toTemplate).toList();
    });
  }

  @override
  Stream<List<Checklist>> watchChecklists(String projectId) {
    return (_db.select(_db.localChecklists)
          ..where((t) => t.projectId.equals(projectId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(_toChecklist).toList());
  }

  @override
  Stream<List<ChecklistItem>> watchChecklistItems(String checklistId) {
    return (_db.select(_db.localChecklistItems)
          ..where((t) => t.checklistId.equals(checklistId)))
        .watch()
        .map((rows) => rows.map(_toItem).toList());
  }

  @override
  Future<Result<Empty, AppFailure>> createChecklist({
    required String projectId,
    required String checklistTemplateId,
    String? location,
  }) async {
    final id = _uuid.v4();
    await _db.into(_db.localChecklists).insert(
          LocalChecklistsCompanion.insert(
            id: id,
            projectId: projectId,
            checklistTemplateId: checklistTemplateId,
            location: Value(location),
            createdAt: DateTime.now(),
          ),
        );
    await _syncEngine.enqueue(
      entityType: SyncEntityType.checklist,
      clientUuid: id,
      payload: {
        'project_id': projectId,
        'checklist_template_id': checklistTemplateId,
        'location': location,
      },
    );
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> fillChecklistItem({
    required ChecklistItem item,
    required bool? passes,
    required String comment,
  }) async {
    await (_db.update(_db.localChecklistItems)
          ..where((t) => t.id.equals(item.id)))
        .write(
      LocalChecklistItemsCompanion(
        passes: Value(passes),
        comment: Value(comment),
      ),
    );
    // Not a "creating" mutation (SyncEntityType.creating) — nothing here
    // learns a new server id, so this clientUuid only needs to be
    // unique enough to match its own push result.
    await _syncEngine.enqueue(
      entityType: SyncEntityType.checklistItemFill,
      clientUuid: _uuid.v4(),
      payload: {
        'checklist_id': item.checklistId,
        'item_id': item.id,
        'passes': passes,
        'comment': comment,
      },
    );
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> finishChecklist(
    Checklist checklist,
  ) async {
    await (_db.update(_db.localChecklists)
          ..where((t) => t.id.equals(checklist.id)))
        .write(const LocalChecklistsCompanion(isFinished: Value(true)));
    await _syncEngine.enqueue(
      entityType: SyncEntityType.checklistFinish,
      clientUuid: _uuid.v4(),
      payload: {'checklist_id': checklist.id},
    );
    return const Result.success(empty);
  }

  @override
  Stream<String?> watchChecklistSyncFailure(String checklistLocalId) {
    return (_db.select(_db.localSyncMutations)
          ..where(
            (t) =>
                t.clientUuid.equals(checklistLocalId) &
                t.entityType.equals(SyncEntityType.checklist),
          ))
        .watchSingleOrNull()
        .map(
          (mutation) => mutation?.status == SyncMutationStatus.failed
              ? mutation?.errorMessage
              : null,
        );
  }

  ChecklistTemplateSummary _toTemplate(Map<String, dynamic> data) {
    return ChecklistTemplateSummary(
      id: data['id'] as String,
      name: data['name'] as String,
      isMaster: data['is_master'] as bool,
      norm: data['norm'] as String?,
    );
  }

  Checklist _toChecklist(LocalChecklist row) {
    return Checklist(
      id: row.id,
      serverId: row.serverId,
      projectId: row.projectId,
      checklistTemplateId: row.checklistTemplateId,
      version: row.version,
      isCurrent: row.isCurrent,
      location: row.location,
      isFinished: row.isFinished,
      createdAt: row.createdAt,
    );
  }

  ChecklistItem _toItem(LocalChecklistItem row) {
    return ChecklistItem(
      id: row.id,
      checklistId: row.checklistId,
      concept: row.concept,
      passes: row.passes,
      comment: row.comment,
    );
  }
}
