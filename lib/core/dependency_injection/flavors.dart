import 'package:injectable/injectable.dart';

class Environments {
  static const Environment development = Environment('development');
  static const Environment staging = Environment('staging');
  static const Environment production = Environment('production');
}

abstract class Flavor {
  String get apiUrl;
  String get name;
}

@Environments.development
@LazySingleton(as: Flavor)
class Development implements Flavor {
  @override
  String get name => Environments.development.name;

  // Android emulator can't reach the host's localhost directly — use
  // http://10.0.2.2:8080 there instead. Physical device: your machine's
  // LAN IP instead of localhost.
  @override
  String get apiUrl => 'http://192.168.1.68:8080';
}

@Environments.staging
@LazySingleton(as: Flavor)
class Staging implements Flavor {
  @override
  String get name => Environments.staging.name;

  @override
  String get apiUrl => '';
}

@Environments.production
@LazySingleton(as: Flavor)
class Production implements Flavor {
  @override
  String get name => Environments.production.name;

  @override
  String get apiUrl => '';
}
