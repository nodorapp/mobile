import 'package:drift/drift.dart';

/// A meeting minute under a project — ADR-0031's fifth syncable
/// aggregate. Its points and participants are captured in full at
/// creation time (`sync.EntityTypeMinute`'s payload); later edits to
/// either are explicitly out of scope for offline sync — ADR-0031 calls
/// out "minute signing or point/participant edits beyond initial
/// creation" as requiring connectivity by definition (a participant must
/// be physically present).
class LocalMinutes extends Table {
  TextColumn get id => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get projectId => text()();
  // Nullable: a minute pulled from another member's device never
  // carries root_uuid/created_by/is_archived either — the pull payload
  // sends only id/project_id/topic/version/is_current/is_finished/
  // created_at.
  TextColumn get rootUuid => text().nullable()();
  TextColumn get parentId => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(true))();
  TextColumn get topic => text()();
  BoolColumn get isFinished => boolean().withDefault(const Constant(false))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get syncSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalMinutePoints extends Table {
  TextColumn get id => text()();
  TextColumn get minuteId => text()();
  IntColumn get position => integer()();
  TextColumn get point => text()();
  TextColumn get conclusion => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Composite key mirrors Postgres's own `(minute_id, user_id)` primary
/// key — a participant has no identity of its own apart from that pair.
class LocalMinuteParticipants extends Table {
  TextColumn get minuteId => text()();
  TextColumn get userId => text()();
  TextColumn get organizationId => text()();
  BoolColumn get signed => boolean().withDefault(const Constant(false))();
  DateTimeColumn get signedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {minuteId, userId};
}
