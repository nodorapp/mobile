import 'dart:async';

import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/projects_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Unlike every other list cubit so far (`OrganizationsListCubit`, a
/// one-shot `load()` against the network), this subscribes to
/// [ProjectsRepository.watchProjects] — a live, local-only read — so the
/// screen updates itself the instant [SyncEngine] creates or pulls a row,
/// with no manual refresh needed.
@lazySingleton
class ProjectsListCubit extends Cubit<ProjectsListState> {
  ProjectsListCubit(this._repository)
      : super(const ProjectsListState.initial());

  final ProjectsRepository _repository;
  StreamSubscription<List<Project>>? _subscription;

  void watch(String organizationId) {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchProjects(organizationId).listen(
          (projects) => emit(ProjectsListState.loaded(projects)),
        );
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
