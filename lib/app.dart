import 'package:nodorap/core/core.dart';
import 'package:nodorap/core/observers/observers.dart';
import 'package:nodorap/features/organizations/organizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

Future<void> run(String environment) async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: FirebaseEnvironmentOptions.forEnvironment(environment),
  );

  // Crashlytics installs its handlers with a plain overwrite, no chaining —
  // so it must run before SentryFlutter.init, whose own integrations save
  // whatever handler is already set and call through to it. The other way
  // around, Crashlytics would silently replace Sentry's handlers instead of
  // both receiving the crash.
  FlutterError.onError = (details) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  await SentryFlutter.init(
    (options) {
      options.dsn = sentryDsn;
      options.environment = environment;
      // Outside production, sample every trace so one is always there to
      // inspect; production starts low to stay within quota.
      options.tracesSampleRate =
          environment == Environments.production.name ? 0.1 : 1.0;
    },
    appRunner: () => _runApp(environment),
  );
}

Future<void> _runApp(String environment) async {
  Bloc.observer = const AppBlocObserver();

  // Matches whichever of light/dark the OS is in for the brief window
  // before the first screen's own AppBar renders and takes over via
  // AppTheme's own per-brightness `systemOverlayStyle` (app_theme.dart).
  final isDark =
      WidgetsBinding.instance.platformDispatcher.platformBrightness ==
          Brightness.dark;
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarColor: Colors.transparent,
      systemStatusBarContrastEnforced: false,
    ),
  );

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await configureDependencies(environment);
  await getIt<AuthNotifier>().initialize();

  // Eagerly instantiate: its constructor reacts to AuthNotifier's current
  // state right away (session-restore landing, ADR-0037) and keeps
  // listening for sign-in/sign-out afterward. Being a lazy singleton, it
  // otherwise wouldn't exist yet to see today's session-restore.
  getIt<ActiveOrgCubit>();

  // Same reasoning: starts its 30s timer / connectivity listener and
  // runs an initial sync right away if a session was just restored
  // (Fase 4).
  getIt<SyncEngine>();

  runApp(MyApp(router: AppRouter.create()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, child) => KeyboardDismisser(
        behavior: HitTestBehavior.translucent,
        child: BlocBuilder<ThemeModeCubit, ThemeMode>(
          bloc: getIt<ThemeModeCubit>(),
          builder: (context, themeMode) => MaterialApp.router(
            debugShowCheckedModeBanner: false,
            scaffoldMessengerKey: AppKeys.scaffoldMessengerKey,
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            title: getIt<AppInfoHelper>().name,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(0.95),
              ),
              child: child!,
            ),
          ),
        ),
      ),
    );
  }
}
