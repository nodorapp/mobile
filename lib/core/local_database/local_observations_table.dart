import 'package:drift/drift.dart';

/// A field observation under a project — ADR-0031's second syncable
/// aggregate. [sequenceNumber] is assigned server-side (Postgres's
/// `UNIQUE (project_id, sequence_number)`) and stays null until this row
/// has synced at least once; the field crew never needs to see it before
/// then.
class LocalObservations extends Table {
  TextColumn get id => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get projectId => text()();
  IntColumn get sequenceNumber => integer().nullable()();
  TextColumn get kind => text().withDefault(const Constant('photo_report'))();
  TextColumn get comment => text().nullable()();
  IntColumn get classification => integer().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get status => text().withDefault(const Constant('open'))();
  BoolColumn get isHidden => boolean().withDefault(const Constant(false))();
  // Nullable: an observation pulled from another member's device never
  // carries these — the pull payload sends only id/project_id/kind/
  // comment/status/created_at.
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get syncSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
