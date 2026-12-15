import 'package:drift/drift.dart';

/// A checklist filled against a (read-only, never offline-created)
/// template — ADR-0031's third syncable aggregate. [rootUuid] and
/// [parentId] mirror Postgres's own versioning lineage (a checklist can
/// be "re-opened" as a new version); for a checklist created on this
/// device, [rootUuid] equals [id] at creation, exactly like the backend
/// sets it (`internal/checklists/service.go`'s `CreateChecklist`).
class LocalChecklists extends Table {
  TextColumn get id => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get projectId => text()();
  TextColumn get checklistTemplateId => text()();
  // Nullable: a checklist pulled from another member's device never
  // carries root_uuid/created_by/is_archived either — the pull payload
  // sends only id/project_id/checklist_template_id/version/is_current/
  // location/is_finished/created_at.
  TextColumn get rootUuid => text().nullable()();
  TextColumn get parentId => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(true))();
  TextColumn get location => text().nullable()();
  BoolColumn get isFinished => boolean().withDefault(const Constant(false))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get syncSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One item of a checklist, seeded from its template. A checklist
/// created fully offline only learns its items' real server ids once
/// the "checklist" push mutation itself succeeds
/// (`sync.MutationResult.Items` on the backend, added specifically so
/// this is possible — `FillChecklistItem`'s item id, unlike every other
/// entity reference in the sync protocol, is never resolved through
/// ClientUUID mapping). Until then, [id] is a client-generated
/// placeholder the UI can fill against locally; it is overwritten with
/// the real id once that mutation's result comes back.
class LocalChecklistItems extends Table {
  TextColumn get id => text()();
  TextColumn get checklistId => text()();
  TextColumn get checklistTemplateItemId => text().nullable()();
  TextColumn get concept => text()();
  BoolColumn get passes => boolean().nullable()();
  TextColumn get comment => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
