import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/organizations.dart';

class _FakeProfileRepository implements ProfileRepository {
  AppFailure? nextFailure;
  String? currentOrganizationId = 'org-1';
  var getMyProfileCalls = 0;

  @override
  Future<Result<UserProfile, AppFailure>> getMyProfile() async {
    getMyProfileCalls++;
    if (nextFailure != null) {
      final failure = nextFailure!;
      nextFailure = null;
      return Result.failure(failure);
    }
    return Result.success(
      UserProfile(
        id: 'user-1',
        email: 'tester@nodora.test',
        displayName: 'Tester',
        phone: '',
        avatarUrl: '',
        currentOrganizationId: currentOrganizationId,
      ),
    );
  }

  @override
  Future<Result<UserProfile, AppFailure>> switchActiveOrganization(
    String organizationId,
  ) async {
    throw UnimplementedError();
  }
}

/// Lets a test fire a reconnect event on demand, unlike the inert fakes
/// used elsewhere (sync_engine_test.dart) that never need one.
class _FakeNetworkService implements INetworkService {
  final _controller = StreamController<bool>.broadcast();

  @override
  Future<bool> get hasConnection async => true;

  @override
  Stream<bool> get onConnectivityChanged => _controller.stream;

  void emitReconnect() => _controller.add(true);

  void dispose() => unawaited(_controller.close());
}

void main() {
  late _FakeProfileRepository repository;
  late _FakeNetworkService network;
  late AuthNotifier authNotifier;
  late ActiveOrgCubit cubit;

  setUp(() {
    repository = _FakeProfileRepository();
    network = _FakeNetworkService();
    // Never exercised: nothing here calls initialize/setAuthenticated/
    // logout on it, so this never touches secure storage — same trick
    // used in sync_engine_test.dart.
    authNotifier = AuthNotifier(
      const SecureStorageService(FlutterSecureStorage()),
    );
    cubit = ActiveOrgCubit(repository, authNotifier, network);
  });

  tearDown(() async {
    await cubit.close();
    network.dispose();
  });

  test(
    'a cold-start failure retries once connectivity reconnects',
    () async {
      repository.nextFailure = const AppFailure.connection();

      await cubit.initialize();
      expect(
        cubit.state,
        const ActiveOrgState.failure(AppFailure.connection()),
      );
      expect(repository.getMyProfileCalls, 1);

      network.emitReconnect();
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, const ActiveOrgState.loaded('org-1'));
      expect(repository.getMyProfileCalls, 2);
    },
  );

  test('a successful load stops listening for reconnects', () async {
    await cubit.initialize();
    expect(cubit.state, const ActiveOrgState.loaded('org-1'));

    network.emitReconnect();
    await Future<void>.delayed(Duration.zero);

    expect(repository.getMyProfileCalls, 1);
  });
}
