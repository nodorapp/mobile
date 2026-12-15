import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// REST-only calls on the minutes module (`api/internal/minutes/http/
/// handlers.go`) — everything the sync protocol doesn't cover: signing
/// and finishing. Creating is offline-first (`SyncEngine`), so this
/// datasource never needs a create call.
@lazySingleton
class MinutesRemoteDatasource with RequestMixin {
  Future<void> finishMinute(String minuteServerId) {
    return post<void>(path: '/minutes/$minuteServerId/finish');
  }

  Future<void> signMinute(String minuteServerId) {
    return post<void>(path: '/minutes/$minuteServerId/sign');
  }
}
