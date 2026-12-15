import 'dart:convert';

import 'package:nodorap/core/core.dart';
import 'package:dio/dio.dart';

enum RequestMethod { get, post, put, patch, delete }

mixin class RequestMixin {
  Future<T> get<T>({
    required String path,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) {
    return _sendRequest<T>(
      path: path,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<T> post<T>({
    required String path,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) {
    return _sendRequest<T>(
      path: path,
      method: RequestMethod.post,
      body: body,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<T> put<T>({
    required String path,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) {
    return _sendRequest<T>(
      path: path,
      method: RequestMethod.put,
      body: body,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<T> patch<T>({
    required String path,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) {
    return _sendRequest<T>(
      path: path,
      method: RequestMethod.patch,
      body: body,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<T> delete<T>({
    required String path,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) {
    return _sendRequest<T>(
      path: path,
      method: RequestMethod.delete,
      body: body,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<T> _sendRequest<T>({
    required String path,
    RequestMethod method = RequestMethod.get,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    final dio = getIt<Dio>();

    try {
      final response = await dio.request<T>(
        path,
        data: jsonEncode(body),
        queryParameters: queryParameters,
        options: Options(
          method: method.name.toUpperCase(),
          headers: headers,
        ),
      );

      final statusCode = response.statusCode ?? 0;
      if (statusCode < 200 || statusCode >= 300) {
        if (statusCode == 408) {
          throw const TimeoutException();
        }

        // The Go backend writes plain-text bodies for most errors
        // (net/http's http.Error), and a JSON body only for a few
        // handlers — response.data can be a String or a Map depending
        // on which one answered.
        final rawData = response.data;
        var message = 'Error desconocido del servidor';
        if (rawData is Map<String, dynamic>) {
          message = rawData['message'] as String? ?? message;
        } else if (rawData is String && rawData.isNotEmpty) {
          message = rawData;
        }

        if (statusCode == 401) {
          throw UnauthorizedException(message: message);
        }

        throw ServerException(message: message);
      }

      // A 204 (e.g. DELETE /auth/sessions/{id}) has a null body — only
      // force-unwrap when the caller actually expects a value back.
      return response.data as T;
    } on DioException {
      throw const ServerException(message: 'Error desconocido del servidor');
    }
  }
}
