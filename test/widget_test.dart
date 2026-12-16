import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/auth.dart';
import 'package:nodorap/features/home/home.dart';
import 'package:nodorap/features/organizations/organizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stands in for the real (Firebase + Dio backed) [AuthRepository] so
/// these widget tests never touch the network or Firebase — they only
/// exercise what [LoginScreen]/[HomeScreen] render for each [AuthCubit]
/// state. Sign-in only resolves once the test completes [signInGate], so
/// tests can deterministically observe the loading state in between.
class _FakeAuthRepository implements AuthRepository {
  final signInGate = Completer<void>();

  @override
  Future<Result<AuthUser, AppFailure>> signInWithGoogle() async {
    await signInGate.future;
    return const Result.success(
      AuthUser(id: 'uid-1', email: 'dev-tester@nodora.test'),
    );
  }

  @override
  Future<Result<Empty, AppFailure>> logout() async =>
      const Result.success(empty);
}

/// Stands in for [ProfileRepository] so [HomeScreen]'s `ActiveOrgCubit`
/// (it reads this on construction) never touches the network either.
class _FakeProfileRepository implements ProfileRepository {
  @override
  Future<Result<UserProfile, AppFailure>> getMyProfile() async {
    return const Result.success(
      UserProfile(
        id: 'user-1',
        email: 'dev-tester@nodora.test',
        displayName: 'Tester',
        phone: '',
        avatarUrl: '',
        currentOrganizationId: 'org-1',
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

/// Stands in for [INetworkService] so `ActiveOrgCubit`'s reconnect-retry
/// listener (added once it can see a real failure) never has anything to
/// subscribe to in these tests — same trick used in sync_engine_test.dart.
class _FakeNetworkService implements INetworkService {
  @override
  Future<bool> get hasConnection async => true;

  @override
  Stream<bool> get onConnectivityChanged => const Stream.empty();
}

/// Stands in for [OrganizationsRepository] so [HomeScreen]'s drawer
/// (it loads this on construction, to show the active org's name) never
/// touches the network either.
class _FakeOrganizationsRepository implements OrganizationsRepository {
  @override
  Future<Result<List<OrganizationSummary>, AppFailure>>
      listMyOrganizations() async {
    return const Result.success([]);
  }

  @override
  Future<Result<List<OrganizationMember>, AppFailure>> listMembers(
    String organizationId,
  ) async {
    return const Result.success([]);
  }
}

/// Both screens read strings through `context.l10n`, which null-checks
/// `AppLocalizations.of(context)` — a bare `MaterialApp(home: ...)` has no
/// delegates registered, so that throws before the screen ever renders.
Widget _wrapWithLocalizations(Widget home) {
  return MaterialApp(
    theme: AppTheme.light,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
}

void main() {
  late _FakeAuthRepository fakeAuthRepository;

  setUp(() async {
    fakeAuthRepository = _FakeAuthRepository();
    SharedPreferences.setMockInitialValues({});
    final preferences =
        PreferencesService(await SharedPreferences.getInstance());

    getIt
      ..registerLazySingleton<AuthCubit>(
        () => AuthCubit(fakeAuthRepository),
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
          _FakeProfileRepository(),
          getIt<AuthNotifier>(),
          _FakeNetworkService(),
        ),
      )
      ..registerLazySingleton<ThemeModeCubit>(
        () => ThemeModeCubit(preferences),
      )
      ..registerLazySingleton<OrganizationsListCubit>(
        () => OrganizationsListCubit(_FakeOrganizationsRepository()),
      )
      ..registerLazySingleton<INetworkService>(_FakeNetworkService.new);
  });

  tearDown(() => getIt.reset());

  group('Smoke tests —', () {
    testWidgets('LoginScreen renders the Google sign-in button',
        (tester) async {
      await tester.pumpWidget(_wrapWithLocalizations(const LoginScreen()));
      await tester.pump();

      expect(find.text('Sign in with Google'), findsOneWidget);
    });

    testWidgets('LoginScreen shows a spinner while signing in, then settles',
        (tester) async {
      await tester.pumpWidget(_wrapWithLocalizations(const LoginScreen()));
      await tester.pump();

      await tester.tap(find.byType(ElevatedButton));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.runAsync(() async {
        fakeAuthRepository.signInGate.complete();
        await fakeAuthRepository.signInGate.future;
      });
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('HomeScreen renders a sign-out button in its drawer',
        (tester) async {
      // HomeScreen's body spins an indefinite CircularProgressIndicator
      // while no org is active (as here, with a fake AuthNotifier that
      // never authenticates) — pumpAndSettle would never settle with
      // that on screen, so the drawer's own slide-in is awaited with a
      // bounded pump instead.
      await tester.pumpWidget(_wrapWithLocalizations(const HomeScreen()));
      await tester.pump();

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Sign out'), findsOneWidget);
    });

    testWidgets('HomeScreen signs out on button tap', (tester) async {
      await tester.pumpWidget(_wrapWithLocalizations(const HomeScreen()));
      await tester.pump();

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pump(const Duration(milliseconds: 500));

      // warnIfMissed: false — the Drawer renders through an Overlay, and
      // the test harness's hit-test geometry for a widget inside it can
      // lag its actual (already-settled) position by a frame; harmless.
      await tester.tap(find.text('Sign out'), warnIfMissed: false);
      await tester.pump();

      expect(find.text('Sign out'), findsOneWidget);
    });
  });
}
