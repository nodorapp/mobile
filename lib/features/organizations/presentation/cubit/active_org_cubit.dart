import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/domain/domain.dart';
import 'package:nodorap/features/organizations/presentation/cubit/active_org_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Tracks the signed-in user's active organization — session-landing
/// convenience only (ADR-0037), never consulted for authorization, which
/// every request still does per-call against the organization/project id
/// named explicitly in its path.
///
/// Reacts to [AuthNotifier] directly (rather than being called explicitly
/// from the auth feature) so this stays decoupled from it, the same way
/// the router's redirect guard already does: loads on sign-in/session
/// restore, resets on sign-out.
@lazySingleton
class ActiveOrgCubit extends Cubit<ActiveOrgState> {
  ActiveOrgCubit(this._repository, this._authNotifier)
      : super(const ActiveOrgState.initial()) {
    _authNotifier.addListener(_onAuthChanged);
    if (_authNotifier.isAuthenticated) {
      unawaited(initialize());
    }
  }

  final ProfileRepository _repository;
  final AuthNotifier _authNotifier;

  void _onAuthChanged() {
    if (_authNotifier.isAuthenticated) {
      unawaited(initialize());
    } else {
      // This device's next signed-in user must never land on a previous
      // user's last-active-project (PreferencesService, local-only,
      // ADR-0037).
      getIt<PreferencesService>().lastActiveProjectId = null;
      emit(const ActiveOrgState.initial());
    }
  }

  /// Reads `current_organization_id` from `GET /me` and lands there.
  Future<void> initialize() async {
    emit(const ActiveOrgState.loading());

    final result = await _repository.getMyProfile();
    result.when(
      success: (profile) =>
          emit(ActiveOrgState.loaded(profile.currentOrganizationId)),
      failure: (failure) => emit(ActiveOrgState.failure(failure)),
    );
  }

  /// Switches the active organization: `PATCH /me` persists it for the
  /// next session-landing, and local state updates immediately so the UI
  /// (branding/nav, which id to pre-fill when building a request) reflects
  /// it right away.
  Future<void> switchOrganization(String organizationId) async {
    emit(const ActiveOrgState.loading());

    final result = await _repository.switchActiveOrganization(organizationId);
    result.when(
      success: (profile) =>
          emit(ActiveOrgState.loaded(profile.currentOrganizationId)),
      failure: (failure) => emit(ActiveOrgState.failure(failure)),
    );
  }

  @override
  Future<void> close() {
    _authNotifier.removeListener(_onAuthChanged);
    return super.close();
  }
}
