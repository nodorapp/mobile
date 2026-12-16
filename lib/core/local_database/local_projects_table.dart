import 'package:drift/drift.dart';

/// A project a field crew can create and work on entirely offline
/// (ADR-0031) — the root aggregate every observation, document,
/// checklist, and minute belongs to.
///
/// [id] is the client-generated UUID assigned the moment a project is
/// created on this device, and never changes afterward — it's this
/// row's permanent local identity, used for every local FK below, even
/// before the row has ever reached the server. [serverId] is filled in
/// once the matching "project" push mutation succeeds (or directly, for
/// a project this device only ever pulled, never created itself).
class LocalProjects extends Table {
  TextColumn get id => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get organizationId => text()();
  TextColumn get name => text()();
  // Raw JSON object, as Postgres stores it — kept opaque here; parsed by
  // whichever feature code needs its fields.
  TextColumn get addressJson => text().withDefault(const Constant('{}'))();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  RealColumn get investmentAmount => real().nullable()();
  RealColumn get surfaceArea => real().nullable()();
  DateTimeColumn get startedAt => dateTime().nullable()();
  DateTimeColumn get finishedAt => dateTime().nullable()();
  BoolColumn get isFinished => boolean().withDefault(const Constant(false))();
  // Set only by a "project_location_confirm" mutation (never a plain
  // create/update) and only ever filled in locally once the pull
  // reconciles the server's own timestamp/attribution back — the raw
  // latitude/longitude above may already be set locally (optimistically,
  // right after a GPS capture) before these two catch up.
  DateTimeColumn get locationRecordedAt => dateTime().nullable()();
  TextColumn get locationRecordedBy => text().nullable()();
  // Nullable: a project this device only ever pulled, never created
  // itself, has no local notion of who created it server-side —
  // `created_by` isn't part of the pull payload (unlike address/lat/
  // long/investment/surface-area, which are).
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  // The server's sync_seq as of the last pull/push that touched this
  // row — null until this row has synced at least once (ADR-0031).
  IntColumn get syncSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
