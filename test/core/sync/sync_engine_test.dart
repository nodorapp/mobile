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
