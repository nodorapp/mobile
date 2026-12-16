import 'dart:convert';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNetworkService implements INetworkService {
  @override
  Future<bool> get hasConnection async => true;

  @override
  Stream<bool> get onConnectivityChanged => const Stream.empty();
}

class _FakeDocumentUploadService implements IDocumentUploadService {
  final calls = <Map<String, String>>[];

  @override
  Future<void> uploadAndConfirm({
    required String documentServerId,
    required String uploadUrl,
    required String localFilePath,
    required String mimeType,
  }) async {
    calls.add({
      'documentServerId': documentServerId,
      'uploadUrl': uploadUrl,
      'localFilePath': localFilePath,
      'mimeType': mimeType,
    });
  }
}

class _FakeSyncRemoteDatasource implements ISyncRemoteDatasource {
  Map<String, dynamic> Function(List<Map<String, dynamic>> mutations)? onPush;
  Map<String, dynamic> pullResponse = const {
    'entities': <dynamic>[],
    'next_cursor': 0,
  };

  final pushedBatches = <List<Map<String, dynamic>>>[];

  @override
  Future<Map<String, dynamic>> push(
    List<Map<String, dynamic>> mutations,
  ) async {
    pushedBatches.add(mutations);
    return onPush?.call(mutations) ??
        {
          'sync_session_id': 'session-1',
          'status': 'completed',
          'results': <dynamic>[],
        };
  }

  @override
  Future<Map<String, dynamic>> pull({
    required int cursor,
    required int limit,
  }) async {
    return pullResponse;
  }
}

void main() {
  late AppDatabase db;
  late _FakeSyncRemoteDatasource remote;
  late _FakeDocumentUploadService uploadService;
  late PreferencesService prefs;
  late AuthNotifier authNotifier;
  late SyncEngine engine;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    remote = _FakeSyncRemoteDatasource();
    uploadService = _FakeDocumentUploadService();
    SharedPreferences.setMockInitialValues({});
    prefs = PreferencesService(await SharedPreferences.getInstance());
    // Never exercised: SyncEngine only reads AuthNotifier.isAuthenticated
    // (false by default, since nothing here calls initialize/
    // setAuthenticated/logout), so this never touches secure storage.
    authNotifier = AuthNotifier(
      const SecureStorageService(
        FlutterSecureStorage(),
      ),
    );
    engine = SyncEngine(
      db,
      remote,
      uploadService,
      prefs,
      _FakeNetworkService(),
      authNotifier,
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  test('a processed push result writes the server id onto the local row',
      () async {
    await db.into(db.localProjects).insert(
          LocalProjectsCompanion.insert(
            id: 'local-project-1',
            organizationId: 'org-1',
            name: 'Site A',
            createdAt: DateTime.utc(2026),
          ),
        );
    await engine.enqueue(
      entityType: SyncEntityType.project,
      clientUuid: 'local-project-1',
      payload: {'organization_id': 'org-1', 'name': 'Site A'},
    );

    remote.onPush = (mutations) => {
          'sync_session_id': 'session-1',
          'status': 'completed',
          'results': [
            {
              'client_uuid': 'local-project-1',
              'entity_type': 'project',
              'server_id': 'server-project-1',
              'status': 'processed',
            },
          ],
        };

    await engine.triggerSync();

    final project = await (db.select(db.localProjects)
          ..where((t) => t.id.equals('local-project-1')))
        .getSingle();
    expect(project.serverId, 'server-project-1');

    final queued = await db.select(db.localSyncMutations).getSingle();
    expect(queued.status, SyncMutationStatus.completed);
  });

  test('a failed push result retries until maxAttempts, then gives up',
      () async {
    await engine.enqueue(
      entityType: SyncEntityType.observation,
      clientUuid: 'local-obs-1',
      payload: {'project_id': 'some-project', 'kind': 'field_note'},
    );
    remote.onPush = (mutations) => {
          'status': 'failed',
          'results': [
            {
              'client_uuid': 'local-obs-1',
              'entity_type': 'observation',
              'status': 'failed',
              'error': 'permission denied',
            },
          ],
        };

    for (var attempt = 1; attempt <= SyncEngine.maxAttempts; attempt++) {
      await engine.triggerSync();
      final queued = await db.select(db.localSyncMutations).getSingle();
      expect(queued.attemptCount, attempt);
      if (attempt < SyncEngine.maxAttempts) {
        expect(queued.status, SyncMutationStatus.pending);
        // Fast-forward past the backoff window instead of sleeping.
        await (db.update(db.localSyncMutations)
              ..where((t) => t.id.equals(queued.id)))
            .write(
          LocalSyncMutationsCompanion(
            updatedAt:
                Value(DateTime.now().subtract(const Duration(minutes: 10))),
          ),
        );
      } else {
        expect(queued.status, SyncMutationStatus.failed);
      }
    }

    // One more trigger must not attempt it again — it's given up for good.
    final batchesBefore = remote.pushedBatches.length;
    await engine.triggerSync();
    expect(remote.pushedBatches.length, batchesBefore);
  });

  test(
      'a parent already synced in an earlier session is referenced by its '
      'server id, not its local one', () async {
    await db.into(db.localProjects).insert(
          LocalProjectsCompanion.insert(
            id: 'local-project-2',
            serverId: const Value('server-project-2'),
            organizationId: 'org-1',
            name: 'Site B',
            createdAt: DateTime.utc(2026),
          ),
        );
    await engine.enqueue(
      entityType: SyncEntityType.observation,
      clientUuid: 'local-obs-2',
      payload: {
        'project_id': 'local-project-2',
        'kind': 'field_note',
        'comment': 'crack',
      },
    );

    await engine.triggerSync();

    final sentPayload =
        remote.pushedBatches.single.single['payload'] as Map<String, dynamic>;
    expect(sentPayload['project_id'], 'server-project-2');
    expect(sentPayload['comment'], 'crack');
  });

  test('pulling a new project upserts it and advances the cursor', () async {
    remote.pullResponse = {
      'entities': [
        {
          'entity_type': 'project',
          'id': 'server-project-3',
          'sync_seq': 7,
          'payload': {
            'id': 'server-project-3',
            'organization_id': 'org-1',
            'name': 'Site C',
            'is_finished': false,
            'created_at': '2026-01-01T00:00:00Z',
          },
        },
      ],
      'next_cursor': 7,
    };

    await engine.triggerSync();

    final project = await (db.select(db.localProjects)
          ..where((t) => t.serverId.equals('server-project-3')))
        .getSingle();
    expect(project.name, 'Site C');
    expect(project.id, 'server-project-3');
    expect(prefs.lastSyncCursor, 7);
  });

  test(
      "a checklist's seeded items come back on the result and are stored "
      'locally', () async {
    await engine.enqueue(
      entityType: SyncEntityType.checklist,
      clientUuid: 'local-checklist-1',
      payload: {'project_id': 'some-project', 'checklist_template_id': 't1'},
    );
    remote.onPush = (mutations) => {
          'status': 'completed',
          'results': [
            {
              'client_uuid': 'local-checklist-1',
              'entity_type': 'checklist',
              'server_id': 'server-checklist-1',
              'status': 'processed',
              'items': [
                {'id': 'item-1', 'concept': 'Fire extinguisher present'},
              ],
            },
          ],
        };

    await engine.triggerSync();

    final item = await (db.select(db.localChecklistItems)
          ..where((t) => t.id.equals('item-1')))
        .getSingle();
    expect(item.checklistId, 'local-checklist-1');
    expect(item.concept, 'Fire extinguisher present');
  });

  test(
      'a processed location-confirm result does not reconcile a server id '
      '(it reports the project\'s own, already-known, id)', () async {
    await db.into(db.localProjects).insert(
          LocalProjectsCompanion.insert(
            id: 'local-project-4',
            serverId: const Value('server-project-4'),
            organizationId: 'org-1',
            name: 'Site D',
            createdAt: DateTime.utc(2026),
          ),
        );
    await engine.enqueue(
      entityType: SyncEntityType.locationConfirm,
      clientUuid: 'confirm-1',
      payload: {
        'project_id': 'local-project-4',
        'latitude': 1.5,
        'longitude': 2.5,
      },
    );
    remote.onPush = (mutations) => {
          'status': 'completed',
          'results': [
            {
              'client_uuid': 'confirm-1',
              'entity_type': 'project_location_confirm',
              'server_id': 'server-project-4',
              'status': 'processed',
            },
          ],
        };

    await engine.triggerSync();

    final queued = await db.select(db.localSyncMutations).getSingle();
    expect(queued.status, SyncMutationStatus.completed);
    final project = await (db.select(db.localProjects)
          ..where((t) => t.id.equals('local-project-4')))
        .getSingle();
    expect(project.serverId, 'server-project-4');
  });

  test(
      "a progress snapshot's creating mutation reconciles its new server id",
      () async {
    await db.into(db.localProjectProgressSnapshots).insert(
          LocalProjectProgressSnapshotsCompanion.insert(
            id: 'local-snapshot-1',
            projectId: 'some-project',
            recordedOn: DateTime.utc(2026, 1, 1),
            percent: 50,
          ),
        );
    await engine.enqueue(
      entityType: SyncEntityType.progressSnapshot,
      clientUuid: 'local-snapshot-1',
      payload: {
        'project_id': 'some-project',
        'recorded_on': '2026-01-01',
        'percent': 50,
      },
    );
    remote.onPush = (mutations) => {
          'status': 'completed',
          'results': [
            {
              'client_uuid': 'local-snapshot-1',
              'entity_type': 'project_progress_snapshot',
              'server_id': 'server-snapshot-1',
              'status': 'processed',
            },
          ],
        };

    await engine.triggerSync();

    final snapshot = await (db.select(db.localProjectProgressSnapshots)
          ..where((t) => t.id.equals('local-snapshot-1')))
        .getSingle();
    expect(snapshot.serverId, 'server-snapshot-1');
  });

  test('pulling a project now carries its address/lat/long/attribution',
      () async {
    remote.pullResponse = {
      'entities': [
        {
          'entity_type': 'project',
          'id': 'server-project-5',
          'sync_seq': 9,
          'payload': {
            'id': 'server-project-5',
            'organization_id': 'org-1',
            'name': 'Site E',
            'address': {'city': 'Madrid'},
            'latitude': 40.4,
            'longitude': -3.7,
            'investment_amount': 1000.0,
            'surface_area': 200.0,
            'location_recorded_at': '2026-01-02T10:00:00Z',
            'location_recorded_by': 'user-9',
            'is_finished': false,
            'created_at': '2026-01-01T00:00:00Z',
          },
        },
      ],
      'next_cursor': 9,
    };

    await engine.triggerSync();

    final project = await (db.select(db.localProjects)
          ..where((t) => t.serverId.equals('server-project-5')))
        .getSingle();
    expect(project.latitude, 40.4);
    expect(project.longitude, -3.7);
    expect(project.locationRecordedBy, 'user-9');
    expect(
      project.locationRecordedAt?.toUtc(),
      DateTime.parse('2026-01-02T10:00:00Z'),
    );
    expect(jsonDecode(project.addressJson), {'city': 'Madrid'});
  });

  test('pulling a progress snapshot upserts it', () async {
    remote.pullResponse = {
      'entities': [
        {
          'entity_type': 'project_progress_snapshot',
          'id': 'server-snapshot-2',
          'sync_seq': 11,
          'payload': {
            'id': 'server-snapshot-2',
            'project_id': 'server-project-6',
            'recorded_on': '2026-02-01',
            'percent': 75,
          },
        },
      ],
      'next_cursor': 11,
    };

    await engine.triggerSync();

    final snapshot = await (db.select(db.localProjectProgressSnapshots)
          ..where((t) => t.serverId.equals('server-snapshot-2')))
        .getSingle();
    expect(snapshot.projectId, 'server-project-6');
    expect(snapshot.percent, 75);
    expect(prefs.lastSyncCursor, 11);
  });

  test('a processed document result uploads the pending local file', () async {
    await db.into(db.localDocuments).insert(
          LocalDocumentsCompanion.insert(
            id: 'local-doc-1',
            projectId: 'some-project',
            title: 'Permit',
            localFilePath: const Value('/tmp/permit.pdf'),
            mimeType: const Value('application/pdf'),
            createdAt: DateTime.utc(2026),
          ),
        );
    await engine.enqueue(
      entityType: SyncEntityType.document,
      clientUuid: 'local-doc-1',
      payload: {
        'project_id': 'some-project',
        'title': 'Permit',
        'mime_type': 'application/pdf',
      },
    );
    remote.onPush = (mutations) => {
          'status': 'completed',
          'results': [
            {
              'client_uuid': 'local-doc-1',
              'entity_type': 'document',
              'server_id': 'server-doc-1',
              'upload_url': 'https://storage.example/upload',
              'status': 'processed',
            },
          ],
        };

    await engine.triggerSync();

    expect(uploadService.calls, hasLength(1));
    expect(uploadService.calls.single['documentServerId'], 'server-doc-1');
    expect(uploadService.calls.single['localFilePath'], '/tmp/permit.pdf');

    final doc = await (db.select(db.localDocuments)
          ..where((t) => t.id.equals('local-doc-1')))
        .getSingle();
    expect(doc.localFilePath, isNull);
  });
}
