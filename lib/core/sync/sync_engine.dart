import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

/// The offline sync engine (Fase 4 of plan-mobile-bootstrap.md): drains
/// [AppDatabase]'s pending-mutations queue against `POST /sync/push`,
/// then pages `GET /sync/pull` forward from the last cursor it saw.
///
/// Reacts to [AuthNotifier] the same way `ActiveOrgCubit` does — starting
/// its triggers on sign-in/session-restore, and on sign-out stopping them
/// and wiping [AppDatabase] entirely, so the next signed-in user on this
/// device never sees a previous user's offline data.
@lazySingleton
class SyncEngine {
  SyncEngine(
    this._db,
    this._remote,
    this._uploadService,
    this._prefs,
    this._network,
    this._authNotifier,
  ) {
    _authNotifier.addListener(_onAuthChanged);
    if (_authNotifier.isAuthenticated) {
      _start();
    }
  }

  /// Past this many failed attempts a mutation is left `failed` for
  /// manual resolution instead of being retried forever — the old app's
  /// own sync engine had no such cap (`docs/report.md`'s "reintentos sin
  /// límite" defect).
  static const maxAttempts = 5;
  static const _pullPageLimit = 200;
  static const _triggerInterval = Duration(seconds: 30);

  final AppDatabase _db;
  final ISyncRemoteDatasource _remote;
  final IDocumentUploadService _uploadService;
  final PreferencesService _prefs;
  final INetworkService _network;
  final AuthNotifier _authNotifier;
  final _uuid = const Uuid();

  Timer? _timer;
  StreamSubscription<bool>? _connectivitySubscription;
  bool _syncing = false;

  void _onAuthChanged() {
    if (_authNotifier.isAuthenticated) {
      _start();
    } else {
      _stop();
      // This device's next signed-in user must never see the previous
      // user's offline data, nor resume their pull cursor.
      unawaited(_db.clearAll());
      _prefs.lastSyncCursor = 0;
    }
  }

  void _start() {
    _timer ??=
        Timer.periodic(_triggerInterval, (_) => unawaited(triggerSync()));
    _connectivitySubscription ??=
        _network.onConnectivityChanged.listen((connected) {
      if (connected) unawaited(triggerSync());
    });
    unawaited(triggerSync());
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    unawaited(_connectivitySubscription?.cancel());
    _connectivitySubscription = null;
  }

  void dispose() {
    _authNotifier.removeListener(_onAuthChanged);
    _stop();
  }

  /// Queues a mutation for the next sync. Feature repositories (Fase 5)
  /// build each entity type's own payload shape (mirroring
  /// `api/internal/sync/service.go`'s `dispatch`); this engine stays
  /// agnostic to what's inside [payload] — any string value that happens
  /// to match a locally-tracked entity id is resolved to that entity's
  /// server id right before sending (see [_resolveReferences]), so a
  /// feature can always write a parent's *local* id into a reference
  /// field without worrying about whether that parent has synced yet.
  Future<void> enqueue({
    required String entityType,
    required String clientUuid,
    required Map<String, dynamic> payload,
    String? idempotencyKey,
  }) async {
    final now = DateTime.now();
    await _db.into(_db.localSyncMutations).insert(
          LocalSyncMutationsCompanion.insert(
            clientUuid: clientUuid,
            entityType: entityType,
            idempotencyKey: idempotencyKey ?? _uuid.v4(),
            payloadJson: jsonEncode(payload),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  /// Runs one push-then-pull pass. Safe to call from anywhere — pull-to-
  /// refresh, a sync icon tap, the 30s timer, a network reconnect, and
  /// later a post-photo-capture hook (Fase 5) all call this same entry
  /// point. A call that arrives while one is already running is a no-op
  /// rather than piling up concurrent passes.
  Future<void> triggerSync() async {
    if (_syncing) return;
    if (!await _network.hasConnection) return;

    _syncing = true;
    try {
      await _push();
      await _pull();
    } finally {
      _syncing = false;
    }
  }

  // --- push ---

  Future<void> _push() async {
    final pending = await (_db.select(_db.localSyncMutations)
          ..where((t) => t.status.equals(SyncMutationStatus.pending))
          ..orderBy([(t) => OrderingTerm(expression: t.id)]))
        .get();

    final eligible = pending.where(_isEligibleForRetry).toList();
    if (eligible.isEmpty) return;

    final ids = eligible.map((m) => m.id);
    await (_db.update(_db.localSyncMutations)..where((t) => t.id.isIn(ids)))
        .write(
      LocalSyncMutationsCompanion(
        status: const Value(SyncMutationStatus.processing),
        updatedAt: Value(DateTime.now()),
      ),
    );

    final wireMutations = await Future.wait(eligible.map(_buildWireMutation));

    final Map<String, dynamic> raw;
    try {
      raw = await _remote.push(wireMutations);
    } catch (_) {
      // Couldn't even reach the server — leave everything pending with
      // no attempt-count cost; the next trigger retries for free.
      await (_db.update(_db.localSyncMutations)..where((t) => t.id.isIn(ids)))
          .write(
        const LocalSyncMutationsCompanion(
          status: Value(SyncMutationStatus.pending),
        ),
      );
      return;
    }

    final results =
        (raw['results'] as List? ?? const []).cast<Map<String, dynamic>>();
    for (final queued in eligible) {
      final result = results.firstWhere(
        (r) => r['client_uuid'] == queued.clientUuid,
        orElse: () => <String, dynamic>{},
      );
      await _applyPushResult(queued, result);
    }
  }

  /// A mutation that just failed isn't retried on the very next trigger —
  /// that's the "retry storm" plan.md asks to design out, not inherit.
  /// Exponential backoff (capped at 5 minutes) between attempts; a
  /// mutation that has never been attempted is always eligible.
  bool _isEligibleForRetry(LocalSyncMutation mutation) {
    if (mutation.attemptCount == 0) return true;
    final backoff =
        Duration(seconds: min(pow(2, mutation.attemptCount).toInt(), 300));
    return DateTime.now().difference(mutation.updatedAt) >= backoff;
  }

  Future<Map<String, dynamic>> _buildWireMutation(
    LocalSyncMutation mutation,
  ) async {
    final payload = jsonDecode(mutation.payloadJson) as Map<String, dynamic>;
    return {
      'client_uuid': mutation.clientUuid,
      'entity_type': mutation.entityType,
      'idempotency_key': mutation.idempotencyKey,
      'payload': await _resolveReferences(payload),
    };
  }

  /// Rewrites any string value that is itself one of our own
  /// locally-generated entity ids to that entity's server id, if it has
  /// one — a plain business string (a name, a comment) never collides
  /// with one of our UUIDs, so this is safe to apply blindly to every
  /// string field. This is what lets a later, *separate* push session
  /// reference an already-synced parent correctly: the backend's own
  /// ClientUUID → ServerID map (`sync.Service.Push`'s `idMap`) only
  /// lives for the duration of one push call, so a parent synced in an
  /// earlier session must be referenced by its real id this time, not
  /// its local-only one.
  Future<Map<String, dynamic>> _resolveReferences(
    Map<String, dynamic> payload,
  ) async {
    final resolved = <String, dynamic>{};
    for (final entry in payload.entries) {
      final value = entry.value;
      resolved[entry.key] =
          value is String ? await _resolveReference(value) : value;
    }
    return resolved;
  }

  Future<String> _resolveReference(String value) async {
    final serverId = await _lookupServerId(value);
    return serverId ?? value;
  }

  Future<String?> _lookupServerId(String localId) async {
    final project = await (_db.select(_db.localProjects)
          ..where((t) => t.id.equals(localId)))
        .getSingleOrNull();
    if (project != null) return project.serverId;

    final observation = await (_db.select(_db.localObservations)
          ..where((t) => t.id.equals(localId)))
        .getSingleOrNull();
    if (observation != null) return observation.serverId;

    final document = await (_db.select(_db.localDocuments)
          ..where((t) => t.id.equals(localId)))
        .getSingleOrNull();
    if (document != null) return document.serverId;

    final checklist = await (_db.select(_db.localChecklists)
          ..where((t) => t.id.equals(localId)))
        .getSingleOrNull();
    if (checklist != null) return checklist.serverId;

    final minute = await (_db.select(_db.localMinutes)
          ..where((t) => t.id.equals(localId)))
        .getSingleOrNull();
    if (minute != null) return minute.serverId;

    return null;
  }

  Future<void> _applyPushResult(
    LocalSyncMutation queued,
    Map<String, dynamic> result,
  ) async {
    final wireStatus =
        result['status'] as String? ?? SyncWireMutationStatus.failed;
    final now = DateTime.now();

    if (wireStatus != SyncWireMutationStatus.processed) {
      final nextAttempt = queued.attemptCount + 1;
      final givenUp = nextAttempt >= maxAttempts;
      await (_db.update(_db.localSyncMutations)
            ..where((t) => t.id.equals(queued.id)))
          .write(
        LocalSyncMutationsCompanion(
          status: Value(
            givenUp ? SyncMutationStatus.failed : SyncMutationStatus.pending,
          ),
          attemptCount: Value(nextAttempt),
          errorMessage:
              Value(result['error'] as String? ?? 'No result returned'),
          updatedAt: Value(now),
        ),
      );
      return;
    }

    final serverId = result['server_id'] as String?;
    await (_db.update(_db.localSyncMutations)
          ..where((t) => t.id.equals(queued.id)))
        .write(
      LocalSyncMutationsCompanion(
        status: const Value(SyncMutationStatus.completed),
        serverId: Value(serverId),
        errorMessage: const Value(null),
        updatedAt: Value(now),
      ),
    );

    if (serverId == null || serverId.isEmpty) return;

    if (SyncEntityType.creating.contains(queued.entityType)) {
      await _reconcileServerId(queued.entityType, queued.clientUuid, serverId);
    }

    if (queued.entityType == SyncEntityType.checklist) {
      final items =
          (result['items'] as List? ?? const []).cast<Map<String, dynamic>>();
      await _reconcileChecklistItems(queued.clientUuid, items);
    }

    if (queued.entityType == SyncEntityType.document) {
      final uploadUrl = result['upload_url'] as String?;
      if (uploadUrl != null && uploadUrl.isNotEmpty) {
        await _uploadDocument(queued.clientUuid, serverId, uploadUrl);
      }
    }
  }

  Future<void> _reconcileServerId(
    String entityType,
    String clientUuid,
    String serverId,
  ) async {
    switch (entityType) {
      case SyncEntityType.project:
        await (_db.update(_db.localProjects)
              ..where((t) => t.id.equals(clientUuid)))
            .write(LocalProjectsCompanion(serverId: Value(serverId)));
      case SyncEntityType.observation:
        await (_db.update(_db.localObservations)
              ..where((t) => t.id.equals(clientUuid)))
            .write(LocalObservationsCompanion(serverId: Value(serverId)));
      case SyncEntityType.document:
        await (_db.update(_db.localDocuments)
              ..where((t) => t.id.equals(clientUuid)))
            .write(LocalDocumentsCompanion(serverId: Value(serverId)));
      case SyncEntityType.checklist:
        await (_db.update(_db.localChecklists)
              ..where((t) => t.id.equals(clientUuid)))
            .write(LocalChecklistsCompanion(serverId: Value(serverId)));
      case SyncEntityType.minute:
        await (_db.update(_db.localMinutes)
              ..where((t) => t.id.equals(clientUuid)))
            .write(LocalMinutesCompanion(serverId: Value(serverId)));
      case SyncEntityType.progressSnapshot:
        await (_db.update(_db.localProjectProgressSnapshots)
              ..where((t) => t.id.equals(clientUuid)))
            .write(
          LocalProjectProgressSnapshotsCompanion(serverId: Value(serverId)),
        );
    }
  }

  /// A checklist created fully offline only learns its items' real ids
  /// once this result comes back (`sync.MutationResult.Items`,
  /// `api/internal/sync/domain.go`) — without this, filling a checklist
  /// item would have no id to reference at all.
  Future<void> _reconcileChecklistItems(
    String checklistLocalId,
    List<Map<String, dynamic>> items,
  ) async {
    for (final item in items) {
      final id = item['id'] as String;
      final existing = await (_db.select(_db.localChecklistItems)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (existing != null) continue;

      await _db.into(_db.localChecklistItems).insert(
            LocalChecklistItemsCompanion.insert(
              id: id,
              checklistId: checklistLocalId,
              checklistTemplateItemId:
                  Value(item['checklist_template_item_id'] as String?),
              concept: item['concept'] as String,
            ),
          );
    }
  }

  /// Phase 2 of ADR-0031's document flow: the push mutation only ever
  /// creates metadata — the bytes still need their own presigned PUT,
  /// then a confirm call.
  Future<void> _uploadDocument(
    String localId,
    String serverId,
    String uploadUrl,
  ) async {
    final doc = await (_db.select(_db.localDocuments)
          ..where((t) => t.id.equals(localId)))
        .getSingleOrNull();
    if (doc == null || doc.localFilePath == null || doc.mimeType == null) {
      return;
    }

    try {
      await _uploadService.uploadAndConfirm(
        documentServerId: serverId,
        uploadUrl: uploadUrl,
        localFilePath: doc.localFilePath!,
        mimeType: doc.mimeType!,
      );
      await (_db.update(_db.localDocuments)..where((t) => t.id.equals(localId)))
          .write(const LocalDocumentsCompanion(localFilePath: Value(null)));
    } catch (_) {
      // The document's own push mutation already completed — only the
      // byte upload failed. localFilePath stays set, so a later
      // triggerSync retries the upload alone, without re-queuing the
      // whole mutation.
    }
  }

  // --- pull ---

  Future<void> _pull() async {
    var cursor = _prefs.lastSyncCursor;
    try {
      while (true) {
        final raw = await _remote.pull(cursor: cursor, limit: _pullPageLimit);
        final entities =
            (raw['entities'] as List? ?? const []).cast<Map<String, dynamic>>();
        for (final entity in entities) {
          await _applyPulledEntity(entity);
        }

        final nextCursor = (raw['next_cursor'] as num).toInt();
        _prefs.lastSyncCursor = nextCursor;
        if (entities.length < _pullPageLimit || nextCursor == cursor) break;
        cursor = nextCursor;
      }
    } catch (_) {
      // Couldn't reach the server, or the session died mid-pull (e.g. the
      // refresh token itself was rejected) — leave the cursor where it
      // is and let the next trigger pick pulling back up from there,
      // same as a failed push leaves its mutations pending.
    }
  }

  Future<void> _applyPulledEntity(Map<String, dynamic> entity) async {
    final entityType = entity['entity_type'] as String;
    final serverId = entity['id'] as String;
    final syncSeq = (entity['sync_seq'] as num).toInt();
    final payload = entity['payload'] as Map<String, dynamic>;

    switch (entityType) {
      case SyncEntityType.project:
        await _upsertPulledProject(serverId, syncSeq, payload);
      case SyncEntityType.observation:
        await _upsertPulledObservation(serverId, syncSeq, payload);
      case SyncEntityType.document:
        await _upsertPulledDocument(serverId, syncSeq, payload);
      case SyncEntityType.checklist:
        await _upsertPulledChecklist(serverId, syncSeq, payload);
      case SyncEntityType.minute:
        await _upsertPulledMinute(serverId, syncSeq, payload);
      case SyncEntityType.progressSnapshot:
        await _upsertPulledProgressSnapshot(serverId, syncSeq, payload);
    }
  }

  Future<void> _upsertPulledProject(
    String serverId,
    int syncSeq,
    Map<String, dynamic> p,
  ) async {
    final existing = await (_db.select(_db.localProjects)
          ..where((t) => t.serverId.equals(serverId)))
        .getSingleOrNull();
    final localId = existing?.id;
    await _db.into(_db.localProjects).insertOnConflictUpdate(
          LocalProjectsCompanion(
            id: Value(localId ?? serverId),
            serverId: Value(serverId),
            organizationId: Value(p['organization_id'] as String),
            name: Value(p['name'] as String),
            addressJson: Value(jsonEncode(p['address'] ?? const {})),
            latitude: Value((p['latitude'] as num?)?.toDouble()),
            longitude: Value((p['longitude'] as num?)?.toDouble()),
            investmentAmount: Value((p['investment_amount'] as num?)?.toDouble()),
            surfaceArea: Value((p['surface_area'] as num?)?.toDouble()),
            locationRecordedAt: Value(
              p['location_recorded_at'] == null
                  ? null
                  : DateTime.parse(p['location_recorded_at'] as String),
            ),
            locationRecordedBy: Value(p['location_recorded_by'] as String?),
            isFinished: Value(p['is_finished'] as bool),
            createdAt: Value(DateTime.parse(p['created_at'] as String)),
            syncSeq: Value(syncSeq),
          ),
        );
  }

  Future<void> _upsertPulledProgressSnapshot(
    String serverId,
    int syncSeq,
    Map<String, dynamic> s,
  ) async {
    final existing = await (_db.select(_db.localProjectProgressSnapshots)
          ..where((t) => t.serverId.equals(serverId)))
        .getSingleOrNull();
    final localId = existing?.id;
    await _db.into(_db.localProjectProgressSnapshots).insertOnConflictUpdate(
          LocalProjectProgressSnapshotsCompanion(
            id: Value(localId ?? serverId),
            serverId: Value(serverId),
            projectId: Value(s['project_id'] as String),
            recordedOn: Value(DateTime.parse(s['recorded_on'] as String)),
            percent: Value(s['percent'] as int),
            syncSeq: Value(syncSeq),
          ),
        );
  }

  Future<void> _upsertPulledObservation(
    String serverId,
    int syncSeq,
    Map<String, dynamic> o,
  ) async {
    final existing = await (_db.select(_db.localObservations)
          ..where((t) => t.serverId.equals(serverId)))
        .getSingleOrNull();
    final localId = existing?.id;
    await _db.into(_db.localObservations).insertOnConflictUpdate(
          LocalObservationsCompanion(
            id: Value(localId ?? serverId),
            serverId: Value(serverId),
            projectId: Value(o['project_id'] as String),
            kind: Value(o['kind'] as String),
            comment: Value(o['comment'] as String?),
            status: Value(o['status'] as String),
            createdAt: Value(DateTime.parse(o['created_at'] as String)),
            syncSeq: Value(syncSeq),
          ),
        );
  }

  Future<void> _upsertPulledDocument(
    String serverId,
    int syncSeq,
    Map<String, dynamic> d,
  ) async {
    final existing = await (_db.select(_db.localDocuments)
          ..where((t) => t.serverId.equals(serverId)))
        .getSingleOrNull();
    final localId = existing?.id;
    await _db.into(_db.localDocuments).insertOnConflictUpdate(
          LocalDocumentsCompanion(
            id: Value(localId ?? serverId),
            serverId: Value(serverId),
            projectId: Value(d['project_id'] as String),
            title: Value(d['title'] as String),
            category: Value(d['category'] as String),
            createdAt: Value(DateTime.parse(d['created_at'] as String)),
            syncSeq: Value(syncSeq),
          ),
        );
  }

  Future<void> _upsertPulledChecklist(
    String serverId,
    int syncSeq,
    Map<String, dynamic> c,
  ) async {
    final existing = await (_db.select(_db.localChecklists)
          ..where((t) => t.serverId.equals(serverId)))
        .getSingleOrNull();
    final localId = existing?.id;
    await _db.into(_db.localChecklists).insertOnConflictUpdate(
          LocalChecklistsCompanion(
            id: Value(localId ?? serverId),
            serverId: Value(serverId),
            projectId: Value(c['project_id'] as String),
            checklistTemplateId: Value(c['checklist_template_id'] as String),
            version: Value(c['version'] as int),
            isCurrent: Value(c['is_current'] as bool),
            location: Value(c['location'] as String?),
            isFinished: Value(c['is_finished'] as bool),
            createdAt: Value(DateTime.parse(c['created_at'] as String)),
            syncSeq: Value(syncSeq),
          ),
        );
  }

  Future<void> _upsertPulledMinute(
    String serverId,
    int syncSeq,
    Map<String, dynamic> m,
  ) async {
    final existing = await (_db.select(_db.localMinutes)
          ..where((t) => t.serverId.equals(serverId)))
        .getSingleOrNull();
    final localId = existing?.id;
    await _db.into(_db.localMinutes).insertOnConflictUpdate(
          LocalMinutesCompanion(
            id: Value(localId ?? serverId),
            serverId: Value(serverId),
            projectId: Value(m['project_id'] as String),
            topic: Value(m['topic'] as String),
            version: Value(m['version'] as int),
            isCurrent: Value(m['is_current'] as bool),
            isFinished: Value(m['is_finished'] as bool),
            createdAt: Value(DateTime.parse(m['created_at'] as String)),
            syncSeq: Value(syncSeq),
          ),
        );
  }
}
