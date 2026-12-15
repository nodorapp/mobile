/// Entity types a queued mutation can be — mirrors
/// `api/internal/sync/domain.go`'s `EntityType*` constants exactly; the
/// backend dispatches on these literal strings.
abstract final class SyncEntityType {
  static const project = 'project';
  static const observation = 'observation';
  static const document = 'document';
  static const checklist = 'checklist';
  static const checklistItemFill = 'checklist_item_fill';
  static const checklistFinish = 'checklist_finish';
  static const minute = 'minute';

  /// Entity types whose "create" mutation is assigned a brand-new server
  /// id that a local row needs to learn (as opposed to
  /// [checklistItemFill]/[checklistFinish], whose `server_id` is just the
  /// checklist's own, already-known, id).
  static const Set<String> creating = {
    project,
    observation,
    document,
    checklist,
    minute,
  };
}

/// Mirrors `api/internal/sync/domain.go`'s `MutationStatus*` /
/// `SessionStatus*` constants for a queued mutation's own lifecycle
/// (`pending → processing → completed | failed`).
abstract final class SyncMutationStatus {
  static const pending = 'pending';
  static const processing = 'processing';
  static const completed = 'completed';
  static const failed = 'failed';
}

/// The *wire* status a push result comes back with — a different
/// vocabulary from [SyncMutationStatus] (the queue row's own local
/// lifecycle). Mirrors `api/internal/sync/domain.go`'s
/// `MutationStatusProcessed`/`MutationStatusFailed`.
abstract final class SyncWireMutationStatus {
  static const processed = 'processed';
  static const failed = 'failed';
}
