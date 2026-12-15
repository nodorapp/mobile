import 'package:nodorap/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_org_state.freezed.dart';

@freezed
class ActiveOrgState with _$ActiveOrgState {
  const factory ActiveOrgState.initial() = ActiveOrgInitial;
  const factory ActiveOrgState.loading() = ActiveOrgLoading;

  /// [organizationId] is null when the signed-in user has no organization
  /// yet — a real state, not a loading/failure one.
  const factory ActiveOrgState.loaded(String? organizationId) =
      ActiveOrgLoaded;
  const factory ActiveOrgState.failure(AppFailure failure) =
      ActiveOrgFailureState;
}
