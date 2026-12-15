import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract class INetworkService {
  /// Checks for an active internet connection (wifi, mobile data, hotspot, etc.)
  Future<bool> get hasConnection;

  /// Emits `true`/`false` as connectivity comes and goes — `SyncEngine`'s
  /// reconnect trigger (Fase 4) listens on this.
  Stream<bool> get onConnectivityChanged;
}

@LazySingleton(as: INetworkService)
class NetworkServiceImpl implements INetworkService {
  @override
  Future<bool> get hasConnection => InternetConnection().hasInternetAccess;

  @override
  Stream<bool> get onConnectivityChanged => InternetConnection()
      .onStatusChange
      .map((status) => status == InternetStatus.connected);
}
