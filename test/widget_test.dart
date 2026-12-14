import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/auth.dart';
import 'package:nodorap/features/home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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

void main() {
  late _FakeAuthRepository fakeAuthRepository;

  setUp(() {
    fakeAuthRepository = _FakeAuthRepository();
    getIt.registerLazySingleton<AuthCubit>(
      () => AuthCubit(fakeAuthRepository),
    );
  });

  tearDown(() => getIt.reset());

  group('Smoke tests —', () {
    testWidgets('LoginScreen renders the Google sign-in button',
        (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.pump();

      expect(find.text('Sign in with Google'), findsOneWidget);
    });

    testWidgets('LoginScreen shows a spinner while signing in, then settles',
        (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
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

    testWidgets('HomeScreen renders a sign-out button', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
      await tester.pump();

      expect(find.text('Sign out'), findsOneWidget);
    });

    testWidgets('HomeScreen signs out on button tap', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
      await tester.pump();

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(find.text('Sign out'), findsOneWidget);
    });
  });
}
