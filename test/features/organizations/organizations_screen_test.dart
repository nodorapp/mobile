import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/organizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeOrganizationsRepository implements OrganizationsRepository {
  List<OrganizationSummary> organizations = const [];
  AppFailure? failure;

  @override
  Future<Result<List<OrganizationSummary>, AppFailure>>
      listMyOrganizations() async {
    if (failure != null) return Result.failure(failure!);
    return Result.success(organizations);
  }

  @override
  Future<Result<List<OrganizationMember>, AppFailure>> listMembers(
    String organizationId,
  ) async {
    return const Result.success([]);
  }
}

class _FakeProfileRepository implements ProfileRepository {
  String? currentOrganizationId;

  @override
  Future<Result<UserProfile, AppFailure>> getMyProfile() async {
    return Result.success(_profile());
  }

  @override
  Future<Result<UserProfile, AppFailure>> switchActiveOrganization(
    String organizationId,
  ) async {
    currentOrganizationId = organizationId;
    return Result.success(_profile());
  }

  UserProfile _profile() => UserProfile(
        id: 'user-1',
        email: 'tester@nodora.test',
        displayName: 'Tester',
        phone: '',
        avatarUrl: '',
        currentOrganizationId: currentOrganizationId,
      );
}

/// Stands in for [INetworkService] so `ActiveOrgCubit`'s reconnect-retry
/// listener (added once it can see a real failure) never has anything to
/// subscribe to in these tests — same trick used in sync_engine_test.dart.
class _FakeNetworkService implements INetworkService {
  @override
  Future<bool> get hasConnection async => true;

  @override
  Stream<bool> get onConnectivityChanged => const Stream.empty();
}

Widget _wrapWithLocalizations(Widget home) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
}

void main() {
  late _FakeOrganizationsRepository fakeOrganizationsRepository;
  late _FakeProfileRepository fakeProfileRepository;

  setUp(() {
    fakeOrganizationsRepository = _FakeOrganizationsRepository();
    fakeProfileRepository = _FakeProfileRepository();
    getIt
      ..registerLazySingleton<OrganizationsListCubit>(
        () => OrganizationsListCubit(fakeOrganizationsRepository),
      )
      // Never exercised: ActiveOrgCubit only reads AuthNotifier
      // .isAuthenticated (false by default here), so this never touches
      // secure storage — same trick used in sync_engine_test.dart.
      ..registerLazySingleton<AuthNotifier>(
        () => AuthNotifier(
          const SecureStorageService(
            FlutterSecureStorage(),
          ),
        ),
      )
      ..registerLazySingleton<ActiveOrgCubit>(
        () => ActiveOrgCubit(
          fakeProfileRepository,
          getIt<AuthNotifier>(),
          _FakeNetworkService(),
        ),
      );
  });

  tearDown(() => getIt.reset());

  group('OrganizationsListCubit —', () {
    test('load() reaches loaded with the repository result', () async {
      fakeOrganizationsRepository.organizations = const [
        OrganizationSummary(id: 'org-1', name: 'Acme', taxId: 'T-1'),
      ];
      final cubit = OrganizationsListCubit(fakeOrganizationsRepository);

      await cubit.load();

      expect(cubit.state, isA<OrganizationsListLoaded>());
      expect(
        (cubit.state as OrganizationsListLoaded).organizations.single.name,
        'Acme',
      );
    });

    test('load() reaches failure when the repository fails', () async {
      fakeOrganizationsRepository.failure = const ConnectionFailure();
      final cubit = OrganizationsListCubit(fakeOrganizationsRepository);

      await cubit.load();

      expect(cubit.state, isA<OrganizationsListFailureState>());
    });
  });

  group('OrganizationsScreen —', () {
    testWidgets('renders every organization and marks the active one',
        (tester) async {
      fakeOrganizationsRepository.organizations = const [
        OrganizationSummary(id: 'org-1', name: 'Acme', taxId: 'T-1'),
        OrganizationSummary(id: 'org-2', name: 'Umbrella', taxId: 'T-2'),
      ];
      fakeProfileRepository.currentOrganizationId = 'org-1';
      await getIt<ActiveOrgCubit>().initialize();

      await tester.pumpWidget(
        _wrapWithLocalizations(const OrganizationsScreen()),
      );
      await tester.pumpAndSettle();

      expect(find.text('Acme'), findsOneWidget);
      expect(find.text('Umbrella'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });

    testWidgets('tapping another organization switches the active one',
        (tester) async {
      fakeOrganizationsRepository.organizations = const [
        OrganizationSummary(id: 'org-1', name: 'Acme', taxId: 'T-1'),
        OrganizationSummary(id: 'org-2', name: 'Umbrella', taxId: 'T-2'),
      ];
      fakeProfileRepository.currentOrganizationId = 'org-1';
      await getIt<ActiveOrgCubit>().initialize();

      await tester.pumpWidget(
        _wrapWithLocalizations(const OrganizationsScreen()),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Umbrella'));
      await tester.pumpAndSettle();

      expect(fakeProfileRepository.currentOrganizationId, 'org-2');
    });
  });
}
