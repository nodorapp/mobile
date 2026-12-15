// Fase 8 of plan-mobile-bootstrap.md: the sync engine is otherwise only
// ever tested against fakes (test/core/sync/sync_engine_test.dart). This
// file drives the real [SyncEngine] — unmodified production code, no
// parallel test-only HTTP client — against a real locally-running
// backend (Postgres + Redis via `api/docker-compose.yml`, the API
// itself via `make run`), the same way the backend's own test suite
// insists on hitting real Postgres/Redis/Stripe instead of mocks.
//
// Skipped by default (and therefore never needed for a normal
// `flutter test` run, no Docker/Go required): it only runs once
// FIREBASE_WEB_API_KEY is exported, by signing up/in with Firebase's
// Identity Toolkit REST API then calling /auth/login, the same
// approach `api/cmd/devtools/testlogin` uses (that devtool is a Go
// binary, hence a parallel Dart implementation here).
//
// This only works while the Email/Password sign-in provider is
// enabled on the Firebase project — it currently isn't, and won't be:
// this app only supports Google sign-in (no decision has been made to
// add email/password as a real login method, just for this test).
// Minting a real token headlessly therefore needs a different path —
// e.g. a devtool using the Firebase Admin SDK's CreateCustomToken
// (signInWithCustomToken works regardless of which sign-in providers
// are enabled) — which hasn't been built. Until then this file stays
// correct and ready, but unexecuted against a live backend; see this
// phase's evidence note in docs/plan-mobile-bootstrap.md.
//
// To run it for real once a token-minting path exists:
//
//   cd api && docker compose up -d && make migrate-up && make run
//   # in another shell, from mobile/:
//   FIREBASE_WEB_API_KEY=<value from api/.env> fvm flutter test \
//     test/integration/sync_engine_integration_test.dart
//
// (NODORA_API_BASE_URL defaults to http://localhost:8080;
// NODORA_TEST_EMAIL/NODORA_TEST_PASSWORD default to the same
// dev-tester@nodora.test credentials testlogin's own flags default to.)
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class _AlwaysConnected implements INetworkService {
  @override
  Future<bool> get hasConnection async => true;

  @override
  Stream<bool> get onConnectivityChanged => const Stream.empty();
}

class _NoopDocumentUpload implements IDocumentUploadService {
  @override
  Future<void> uploadAndConfirm({
    required String documentServerId,
    required String uploadUrl,
    required String localFilePath,
    required String mimeType,
  }) async {}
}

Future<String> _signUpOrSignIn(
  String apiKey,
  String email,
  String password,
) async {
  final identityDio = Dio(
    BaseOptions(
      baseUrl: 'https://identitytoolkit.googleapis.com/v1/accounts',
      validateStatus: (status) => true,
    ),
  );

  Future<Response<Map<String, dynamic>>> call(String action) {
    return identityDio.post<Map<String, dynamic>>(
      ':$action',
      queryParameters: {'key': apiKey},
      data: {
        'email': email,
        'password': password,
        'returnSecureToken': true,
      },
    );
  }

  var response = await call('signUp');
  if (response.data!['error'] != null) {
    final message = (response.data!['error'] as Map)['message'] as String?;
    if (message != 'EMAIL_EXISTS') {
      throw StateError('Firebase sign-up failed: $message');
    }
    response = await call('signInWithPassword');
    if (response.data!['error'] != null) {
      throw StateError(
        'Firebase sign-in failed: ${(response.data!['error'] as Map)['message']}',
      );
    }
  }
  return response.data!['idToken'] as String;
}

void main() {
  final firebaseApiKey = Platform.environment['FIREBASE_WEB_API_KEY'];
  final baseUrl =
      Platform.environment['NODORA_API_BASE_URL'] ?? 'http://localhost:8080';
  final email =
      Platform.environment['NODORA_TEST_EMAIL'] ?? 'dev-tester@nodora.test';
  final password =
      Platform.environment['NODORA_TEST_PASSWORD'] ?? 'DevTester123!';

  group('SyncEngine against a real dev backend —', () {
    late Dio dio;
    late String organizationId;

    setUpAll(() async {
      if (firebaseApiKey == null || firebaseApiKey.isEmpty) {
        return;
      }

      final idToken = await _signUpOrSignIn(firebaseApiKey, email, password);

      final loginDio = Dio(
        BaseOptions(baseUrl: baseUrl, validateStatus: (status) => true),
      );
      final loginResponse = await loginDio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {
          'id_token': idToken,
          'device_id': 'mobile-sync-integration-test',
          'device_name': 'integration test',
          'platform': 'test',
        },
      );
      if (loginResponse.statusCode != 200) {
        throw StateError(
          'POST /auth/login failed (${loginResponse.statusCode}): '
          '${loginResponse.data}',
        );
      }
      final accessToken = loginResponse.data!['access_token'] as String;

      dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          contentType: 'application/json; charset=utf-8',
          headers: {'Authorization': 'Bearer $accessToken'},
        ),
      );
      getIt.registerSingleton<Dio>(dio);

      final orgResponse = await dio.post<Map<String, dynamic>>(
        '/organizations',
        data: {
          'name':
              'Sync integration test org ${DateTime.now().toIso8601String()}',
        },
      );
      organizationId = orgResponse.data!['id'] as String;
    });

    tearDownAll(() async {
      if (firebaseApiKey == null || firebaseApiKey.isEmpty) return;
      await dio.delete<void>('/organizations/$organizationId');
      if (getIt.isRegistered<Dio>()) getIt.unregister<Dio>();
    });

    Future<(SyncEngine, AppDatabase)> buildEngine() async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferencesService(await SharedPreferences.getInstance());
      final authNotifier = AuthNotifier(
        const SecureStorageService(FlutterSecureStorage()),
      );
      final engine = SyncEngine(
        db,
        SyncRemoteDatasource(),
        _NoopDocumentUpload(),
        prefs,
        _AlwaysConnected(),
        authNotifier,
      );
      return (engine, db);
    }

    test(
      'pushes a locally-created project and gets back a real server id',
      () async {
        final (engine, db) = await buildEngine();
        final clientId = const Uuid().v4();
        final now = DateTime.now();

        await db.into(db.localProjects).insert(
              LocalProjectsCompanion.insert(
                id: clientId,
                organizationId: organizationId,
                name: 'Integration test project',
                createdAt: now,
              ),
            );
        await engine.enqueue(
          entityType: SyncEntityType.project,
          clientUuid: clientId,
          payload: {
            'organization_id': organizationId,
            'name': 'Integration test project'
          },
        );

        await engine.triggerSync();

        final row = await (db.select(db.localProjects)
              ..where((t) => t.id.equals(clientId)))
            .getSingle();
        expect(row.serverId, isNotNull);

        final mutation = await (db.select(db.localSyncMutations)
              ..where((t) => t.clientUuid.equals(clientId)))
            .getSingle();
        expect(mutation.status, SyncMutationStatus.completed);
      },
      skip: firebaseApiKey == null || firebaseApiKey.isEmpty
          ? 'Set FIREBASE_WEB_API_KEY (see api/.env) to run against a '
              'real local backend — see this file\'s header comment.'
          : false,
    );

    test(
      'a second device pulls back what the first one pushed',
      () async {
        final (writer, writerDb) = await buildEngine();
        final clientId = const Uuid().v4();
        await writerDb.into(writerDb.localProjects).insert(
              LocalProjectsCompanion.insert(
                id: clientId,
                organizationId: organizationId,
                name: 'Second-device pull test project',
                createdAt: DateTime.now(),
              ),
            );
        await writer.enqueue(
          entityType: SyncEntityType.project,
          clientUuid: clientId,
          payload: {
            'organization_id': organizationId,
            'name': 'Second-device pull test project',
          },
        );
        await writer.triggerSync();

        final (reader, readerDb) = await buildEngine();
        await reader.triggerSync();

        final pulled = await (readerDb.select(readerDb.localProjects)
              ..where((t) => t.name.equals('Second-device pull test project')))
            .getSingleOrNull();
        expect(pulled, isNotNull);
        expect(pulled!.organizationId, organizationId);
      },
      skip: firebaseApiKey == null || firebaseApiKey.isEmpty
          ? 'Set FIREBASE_WEB_API_KEY (see api/.env) to run against a '
              'real local backend — see this file\'s header comment.'
          : false,
    );
  });
}
