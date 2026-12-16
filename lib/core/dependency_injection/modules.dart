import 'package:nodorap/core/core.dart';
import 'package:dio/dio.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class Modules {
  @preResolve
  @lazySingleton
  Future<PackageInfo> get packageInfo => PackageInfo.fromPlatform();

  // Resolved lazily, only once a signed-in feature actually needs it —
  // by then app.dart's run() has already called Firebase.initializeApp(),
  // which FirebaseAuth.instance requires.
  @lazySingleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  // Same resolved-lazily reasoning as firebaseAuth above.
  @lazySingleton
  FirebaseAnalytics get analytics => FirebaseAnalytics.instance;

  // Wired into AppRouter's observers (app_router.dart) for automatic
  // screen-view tracking, using each GoRoute's existing `name`.
  @lazySingleton
  FirebaseAnalyticsObserver get analyticsObserver =>
      FirebaseAnalyticsObserver(analytics: analytics);

  @preResolve
  @lazySingleton
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
        iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
      );

  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: getIt<Flavor>().apiUrl,
        contentType: 'application/json; charset=utf-8',
        validateStatus: (status) => status! <= 500,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json; charset=utf-8',
        },
      ),
    );

    dio.interceptors.addAll([
      TokenInterceptor(),
      TokenRefreshInterceptor(),
      TimeoutInterceptor(),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        compact: false,
        maxWidth: 126,
      ),
    ]);

    return dio;
  }
}

/// `POST /auth/login` and `POST /auth/refresh` are unauthenticated by
/// design (ADR-0029) — this leaves their requests untouched.
const _unauthenticatedPaths = ['/auth/login', '/auth/refresh'];

class TokenInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_unauthenticatedPaths.contains(options.path)) {
      final token = await getIt<SecureStorageService>().accessToken;

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    return super.onRequest(options, handler);
  }
}

/// Transparent access-token refresh (ADR-0019: field work never depends on
/// a live access token, so a 15-minute expiry must never surface to a
/// screen as an error). On a 401 from any authenticated request, this
/// rotates the refresh token once via `POST /auth/refresh` and retries the
/// original request; if the refresh token itself is rejected, the session
/// is really over and the user is logged out locally so the router sends
/// them back to `/login`.
///
/// This hooks [onResponse], not [onError]: [Dio]'s own `validateStatus`
/// (above) accepts any status up to 500 as a normal response, so a 401
/// never becomes a [DioException] in the first place — an earlier version
/// of this class hooked `onError` and, as a result, never actually ran.
///
/// The refresh call is made on a bare [Dio] with no interceptors of its
/// own, to avoid recursing back into this interceptor.
class TokenRefreshInterceptor extends Interceptor {
  Future<String>? _refreshing;

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    final options = response.requestOptions;

    final isRetry = options.extra['retriedAfterRefresh'] == true;
    final isUnauthenticatedRoute = _unauthenticatedPaths.contains(options.path);

    if (response.statusCode != 401 || isRetry || isUnauthenticatedRoute) {
      return handler.next(response);
    }

    final String newAccessToken;
    try {
      newAccessToken = await (_refreshing ??= _refresh());
    } catch (_) {
      _refreshing = null;
      // The refresh token itself was rejected — the session is over.
      await getIt<AuthNotifier>().logout();
      return handler.next(response);
    }
    _refreshing = null;

    try {
      options.extra['retriedAfterRefresh'] = true;
      options.headers['Authorization'] = 'Bearer $newAccessToken';
      final retried = await getIt<Dio>().fetch<dynamic>(options);
      return handler.next(retried);
    } on DioException catch (retryError) {
      // The new access token worked; whatever failed now is unrelated to
      // auth, so surface that failure instead of the original 401.
      final errorResponse = retryError.response;
      if (errorResponse != null) return handler.next(errorResponse);
      return handler.reject(retryError);
    }
  }

  Future<String> _refresh() async {
    final storage = getIt<SecureStorageService>();
    final refreshToken = await storage.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) {
      throw const AppException.unauthorized();
    }

    final bareDio = Dio(BaseOptions(baseUrl: getIt<Flavor>().apiUrl));
    final response = await bareDio.post<Map<String, dynamic>>(
      '/auth/refresh',
      data: {'refresh_token': refreshToken},
    );

    if (response.statusCode != 200 || response.data == null) {
      throw const AppException.unauthorized();
    }

    final newAccessToken = response.data!['access_token'] as String;
    final newRefreshToken = response.data!['refresh_token'] as String;
    await storage.setTokens(
      accessToken: newAccessToken,
      refreshToken: newRefreshToken,
    );

    return newAccessToken;
  }
}

class TimeoutInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      return handler.resolve(
        Response(
          statusCode: 408,
          requestOptions: err.requestOptions,
          data: {'message': 'Timeout'},
        ),
      );
    }

    super.onError(err, handler);
  }
}
