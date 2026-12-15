import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/core/dependency_injection/flavors.dart';
import 'package:nodorap/core/dependency_injection/modules.dart';

/// Overrides every member [TokenInterceptor]/[TokenRefreshInterceptor]
/// touch, so the real `flutter_secure_storage` plugin (which needs a
/// platform channel no `flutter_test` host provides) is never actually
/// called, even though it's still passed a real instance to satisfy the
/// constructor.
class _FakeSecureStorageService extends SecureStorageService {
  _FakeSecureStorageService() : super(const FlutterSecureStorage());

  String? access;
  String? refresh;

  @override
  Future<String?> get accessToken async => access;

  @override
  Future<String?> get refreshToken async => refresh;

  @override
  Future<void> setTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    access = accessToken;
    refresh = refreshToken;
  }

  @override
  Future<void> clear() async {
    access = null;
    refresh = null;
  }
}

class _FakeFlavor implements Flavor {
  _FakeFlavor(this.apiUrl);

  @override
  final String apiUrl;

  @override
  String get name => 'test';
}

/// Stands in for `/protected`, the only path the interceptor-under-test
/// touches directly — `_refresh`'s own bare [Dio] isn't registered in
/// [getIt] at all, so it can't be swapped onto this fake; it's pointed
/// at a real local [HttpServer] instead (see [_startFakeAuthServer]).
class _FakeAdapter implements HttpClientAdapter {
  int protectedCallCount = 0;
  String? lastProtectedAuthHeader;
  bool alwaysReturn401ForProtected = false;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path != '/protected') {
      throw StateError('Unexpected path in test: ${options.path}');
    }
    protectedCallCount++;
    lastProtectedAuthHeader = options.headers['Authorization'] as String?;
    if (protectedCallCount == 1 || alwaysReturn401ForProtected) {
      return ResponseBody.fromString('invalid or expired access token', 401);
    }
    return ResponseBody.fromString(
      jsonEncode({'ok': true}),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

/// A real local server for `POST /auth/refresh`, since
/// [TokenRefreshInterceptor] makes that call on its own bare [Dio]
/// rather than the [getIt]-registered one.
Future<HttpServer> _startFakeAuthServer({
  required bool Function() shouldFail,
  required void Function() onCall,
}) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  unawaited(
    server.listen((request) async {
      onCall();
      if (shouldFail()) {
        request.response.statusCode = 401;
        await request.response.close();
        return;
      }
      request.response.headers.contentType = ContentType.json;
      request.response.write(
        jsonEncode({
          'access_token': 'new-access-token',
          'refresh_token': 'new-refresh-token',
        }),
      );
      await request.response.close();
    }).asFuture<void>(),
  );
  return server;
}

void main() {
  late _FakeSecureStorageService storage;
  late _FakeAdapter adapter;
  late Dio dio;
  late AuthNotifier authNotifier;
  late HttpServer authServer;
  var authServerCalls = 0;
  var authServerShouldFail = false;

  setUp(() async {
    storage = _FakeSecureStorageService()
      ..access = 'expired-token'
      ..refresh = 'a-refresh-token';
    adapter = _FakeAdapter();
    authNotifier = AuthNotifier(storage);
    authServerCalls = 0;
    authServerShouldFail = false;
    authServer = await _startFakeAuthServer(
      shouldFail: () => authServerShouldFail,
      onCall: () => authServerCalls++,
    );

    dio = Dio(
      BaseOptions(
        baseUrl: 'http://test',
        validateStatus: (status) => status! <= 500,
      ),
    )
      ..httpClientAdapter = adapter
      ..interceptors.addAll([TokenInterceptor(), TokenRefreshInterceptor()]);

    getIt
      ..registerSingleton<SecureStorageService>(storage)
      ..registerSingleton<Dio>(dio)
      ..registerSingleton<AuthNotifier>(authNotifier)
      ..registerSingleton<Flavor>(
        _FakeFlavor('http://${authServer.address.address}:${authServer.port}'),
      );
  });

  tearDown(() async {
    getIt
      ..unregister<SecureStorageService>()
      ..unregister<Dio>()
      ..unregister<AuthNotifier>()
      ..unregister<Flavor>();
    await authServer.close(force: true);
  });

  test(
    'silently refreshes and retries once on a 401, same as a real '
    '"invalid or expired access token" body from GET /sync/pull',
    () async {
      final response = await dio.get<Map<String, dynamic>>('/protected');

      expect(response.statusCode, 200);
      expect(response.data!['ok'], isTrue);
      expect(adapter.protectedCallCount, 2);
      expect(authServerCalls, 1);
      expect(adapter.lastProtectedAuthHeader, 'Bearer new-access-token');
      expect(storage.access, 'new-access-token');
      expect(storage.refresh, 'new-refresh-token');
    },
  );

  test(
    'logs out and surfaces the original 401 when the refresh token '
    'itself is gone',
    () async {
      storage.refresh = null;

      final response = await dio.get<dynamic>('/protected');

      expect(response.statusCode, 401);
      expect(authServerCalls, 0);
      expect(authNotifier.isAuthenticated, isFalse);
    },
  );

  test(
    'logs out and surfaces the original 401 when the backend rejects '
    'the refresh token outright',
    () async {
      authServerShouldFail = true;

      final response = await dio.get<dynamic>('/protected');

      expect(response.statusCode, 401);
      expect(authServerCalls, 1);
      expect(authNotifier.isAuthenticated, isFalse);
    },
  );

  test(
    'never retries twice — a 401 on the retried request itself surfaces '
    'as-is instead of looping forever',
    () async {
      adapter.alwaysReturn401ForProtected = true;

      final response = await dio.get<dynamic>('/protected');

      expect(response.statusCode, 401);
      expect(adapter.protectedCallCount, 2);
      expect(authServerCalls, 1);
    },
  );
}
