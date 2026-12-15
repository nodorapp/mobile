import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';

/// Talks to the generic sync endpoint pair (ADR-0031,
/// `api/internal/sync/http/handlers.go`) — one pair for all five
/// syncable aggregates, not one per module.
abstract class ISyncRemoteDatasource {
  Future<Map<String, dynamic>> push(List<Map<String, dynamic>> mutations);

  Future<Map<String, dynamic>> pull({required int cursor, required int limit});
}

@LazySingleton(as: ISyncRemoteDatasource)
class SyncRemoteDatasource with RequestMixin implements ISyncRemoteDatasource {
  @override
  Future<Map<String, dynamic>> push(List<Map<String, dynamic>> mutations) {
    return post<Map<String, dynamic>>(
      path: '/sync/push',
      body: {'mutations': mutations},
    );
  }

  @override
  Future<Map<String, dynamic>> pull({
    required int cursor,
    required int limit,
  }) {
    return get<Map<String, dynamic>>(
      path: '/sync/pull',
      queryParameters: {'cursor': cursor, 'limit': limit},
    );
  }
}
