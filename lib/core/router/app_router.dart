import 'dart:developer';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/features.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ---------------------------------------------------------------------------
// Route paths — use these constants everywhere instead of raw strings so
// deep-link refactors are a single-file change.
// ---------------------------------------------------------------------------
final class AppRoutes {
  static const home = '/';
  static const login = '/login';
  static const organizations = '/organizations';
  static const projects = '/projects';
  static const projectForm = '/projects/form';
  static const projectDetail = '/projects/detail';
  static const projectMembers = '/projects/members';
  static const observations = '/observations';
  static const observationForm = '/observations/form';
  static const observationDetail = '/observations/detail';
  static const observationMedia = '/observations/media';
  static const checklists = '/checklists';
  static const checklistTemplatePicker = '/checklists/template-picker';
  static const checklistDetail = '/checklists/detail';
  static const minutes = '/minutes';
  static const minuteForm = '/minutes/form';
  static const minuteDetail = '/minutes/detail';
  static const documents = '/documents';
  static const documentForm = '/documents/form';
  static const tickets = '/tickets';
  static const ticketDetail = '/tickets/detail';
  static const billing = '/billing';
}

// ---------------------------------------------------------------------------
// Router factory
//
// Deep linking (Android / iOS) is handled automatically by go_router for any
// path defined in [_routes].  Native setup required:
//   • Android: add <intent-filter> with your scheme in AndroidManifest.xml
//   • iOS:     add CFBundleURLTypes (custom scheme) or Associated Domains
//              (Universal Links) in Info.plist
// ---------------------------------------------------------------------------
final class AppRouter {
  /// Creates a [GoRouter] instance.  Call **after** [configureDependencies]
  /// so that [AuthNotifier] is already registered in GetIt.
  static GoRouter create() => GoRouter(
        navigatorKey: AppKeys.navigatorKey,
        debugLogDiagnostics: kDebugMode,
        initialLocation: AppRoutes.home,
        refreshListenable: getIt<AuthNotifier>(),
        redirect: _authGuard,
        observers: [_AppRouteObserver(), getIt<FirebaseAnalyticsObserver>()],
        routes: _routes,
        errorBuilder: (context, state) => _ErrorScreen(error: state.error),
      );

  // -------------------------------------------------------------------------
  // Auth guard — re-evaluated whenever [AuthNotifier] calls notifyListeners()
  // -------------------------------------------------------------------------
  static String? _authGuard(BuildContext context, GoRouterState state) {
    final isAuthenticated = getIt<AuthNotifier>().isAuthenticated;
    final isGoingToLogin = state.matchedLocation == AppRoutes.login;

    if (!isAuthenticated && !isGoingToLogin) return AppRoutes.login;
    if (isAuthenticated && isGoingToLogin) return AppRoutes.home;
    return null;
  }

  // -------------------------------------------------------------------------
  // Route definitions
  // -------------------------------------------------------------------------
  static final List<RouteBase> _routes = [
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: const HomeScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: const LoginScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.organizations,
      name: 'organizations',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: const OrganizationsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.projects,
      name: 'projects',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ProjectsScreen(organizationId: state.extra! as String),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectForm,
      name: 'projectForm',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ProjectFormScreen(
          organizationId: (state.extra! as ProjectFormArgs).organizationId,
          project: (state.extra! as ProjectFormArgs).project,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectDetail,
      name: 'projectDetail',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ProjectDetailScreen(project: state.extra! as Project),
      ),
    ),
    GoRoute(
      path: AppRoutes.projectMembers,
      name: 'projectMembers',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ProjectMembersScreen(projectServerId: state.extra! as String),
      ),
    ),
    GoRoute(
      path: AppRoutes.observations,
      name: 'observations',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ObservationsScreen(projectId: state.extra! as String),
      ),
    ),
    GoRoute(
      path: AppRoutes.observationForm,
      name: 'observationForm',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ObservationFormScreen(
          projectId: (state.extra! as ObservationFormArgs).projectId,
          observation: (state.extra! as ObservationFormArgs).observation,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.observationDetail,
      name: 'observationDetail',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ObservationDetailScreen(
          observation: state.extra! as Observation,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.observationMedia,
      name: 'observationMedia',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ObservationMediaScreen(
          observationServerId: state.extra! as String,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.checklists,
      name: 'checklists',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ChecklistsScreen(project: state.extra! as Project),
      ),
    ),
    GoRoute(
      path: AppRoutes.checklistTemplatePicker,
      name: 'checklistTemplatePicker',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ChecklistTemplatePickerScreen(project: state.extra! as Project),
      ),
    ),
    GoRoute(
      path: AppRoutes.checklistDetail,
      name: 'checklistDetail',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: ChecklistDetailScreen(
          args: state.extra! as ChecklistDetailArgs,
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.minutes,
      name: 'minutes',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: MinutesScreen(project: state.extra! as Project),
      ),
    ),
    GoRoute(
      path: AppRoutes.minuteForm,
      name: 'minuteForm',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: MinuteFormScreen(project: state.extra! as Project),
      ),
    ),
    GoRoute(
      path: AppRoutes.minuteDetail,
      name: 'minuteDetail',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: MinuteDetailScreen(minute: state.extra! as Minute),
      ),
    ),
    GoRoute(
      path: AppRoutes.documents,
      name: 'documents',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: DocumentsScreen(project: state.extra! as Project),
      ),
    ),
    GoRoute(
      path: AppRoutes.documentForm,
      name: 'documentForm',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: DocumentFormScreen(project: state.extra! as Project),
      ),
    ),
    GoRoute(
      path: AppRoutes.tickets,
      name: 'tickets',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: TicketsScreen(organizationId: state.extra! as String),
      ),
    ),
    GoRoute(
      path: AppRoutes.ticketDetail,
      name: 'ticketDetail',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: TicketDetailScreen(ticket: state.extra! as Ticket),
      ),
    ),
    GoRoute(
      path: AppRoutes.billing,
      name: 'billing',
      pageBuilder: (context, state) => _buildPage(
        key: state.pageKey,
        child: BillingScreen(organizationId: state.extra! as String),
      ),
    ),
  ];

  // -------------------------------------------------------------------------
  // Shared page transition — fade, respects AnimationDurations constants
  // -------------------------------------------------------------------------
  static CustomTransitionPage<void> _buildPage({
    required LocalKey key,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionDuration: AnimationDurations.fastest,
      reverseTransitionDuration: AnimationDurations.fastest,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
          child: child,
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Navigator observer — logs route changes for debugging
// ---------------------------------------------------------------------------
class _AppRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    log('→ push: ${route.settings.name}');
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    log('← pop:  ${route.settings.name}');
    super.didPop(route, previousRoute);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    log('⇄ replace: ${oldRoute?.settings.name} → ${newRoute?.settings.name}');
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }
}

// ---------------------------------------------------------------------------
// 404 / error screen
// ---------------------------------------------------------------------------
class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen({this.error});

  final Exception? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.routeNotFoundTitle)),
      body: Center(
        child: Text(error?.toString() ?? context.l10n.routeNotFoundMessage),
      ),
    );
  }
}
