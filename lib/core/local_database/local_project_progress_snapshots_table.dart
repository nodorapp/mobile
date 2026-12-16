import 'package:drift/drift.dart';

/// A manually-logged "this project is at N% today" reading
/// (`project_progress_snapshots`) — unlike a checklist's items, a
/// snapshot is pulled as its own flat entity type (`sync_seq` below),
/// since there's nothing on the parent project row itself that changes
/// when one is added.
class LocalProjectProgressSnapshots extends Table {
  TextColumn get id => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get projectId => text()();
  DateTimeColumn get recordedOn => dateTime()();
  IntColumn get percent => integer()();
  // Null until this row has synced at least once (ADR-0031), same
  // convention as every other syncable table.
  IntColumn get syncSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
