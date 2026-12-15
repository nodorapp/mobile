import 'package:drift/drift.dart';

/// The pending-mutations queue (Fase 4 of plan-mobile-bootstrap.md): every
/// create/fill/finish a feature makes offline is first queued here as its
/// own row — `pending → processing → completed | failed` — kept separate
/// from the entity tables themselves, mirroring the backend's own split
/// between `sync_mutations` (idempotency/dedup bookkeeping) and the
/// aggregate tables it dedupes against (ADR-0031).
///
/// [attemptCount] is what repairs the old app's "reintentos sin límite"
/// defect (`docs/report.md`): past `SyncEngine.maxAttempts`, a mutation is
/// left `failed` for manual resolution instead of being retried forever.
class LocalSyncMutations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get clientUuid => text()();
  TextColumn get entityType => text()();
  TextColumn get idempotencyKey => text()();
  TextColumn get payloadJson => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get serverId => text().nullable()();
  TextColumn get errorMessage => text().nullable()();
  IntColumn get attemptCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
