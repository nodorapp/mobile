import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/domain/domain.dart';
import 'package:nodorap/features/organizations/presentation/cubit/organizations_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Loads the signed-in user's organizations on demand — unlike
/// [ActiveOrgCubit] (which tracks the one active org for the whole
/// session), this only matters while the switcher screen is open, so it
/// is reloaded with [load] each time that screen opens rather than kept
/// current automatically.
@lazySingleton
class OrganizationsListCubit extends Cubit<OrganizationsListState> {
  OrganizationsListCubit(this._repository)
      : super(const OrganizationsListState.initial());

  final OrganizationsRepository _repository;

  Future<void> load() async {
    emit(const OrganizationsListState.loading());

    final result = await _repository.listMyOrganizations();
    result.when(
      success: (organizations) =>
          emit(OrganizationsListState.loaded(organizations)),
      failure: (failure) => emit(OrganizationsListState.failure(failure)),
    );
  }
}
