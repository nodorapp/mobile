import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'organizations_list_state.freezed.dart';

@freezed
class OrganizationsListState with _$OrganizationsListState {
  const factory OrganizationsListState.initial() = OrganizationsListInitial;
  const factory OrganizationsListState.loading() = OrganizationsListLoading;
  const factory OrganizationsListState.loaded(
    List<OrganizationSummary> organizations,
  ) = OrganizationsListLoaded;
  const factory OrganizationsListState.failure(AppFailure failure) =
      OrganizationsListFailureState;
}
