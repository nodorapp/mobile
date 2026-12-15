import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/project_members_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ProjectMembersCubit extends Cubit<ProjectMembersState> {
  ProjectMembersCubit(this._repository)
      : super(const ProjectMembersState.initial());

  final ProjectsRepository _repository;

  Future<void> load(String projectServerId) async {
    emit(const ProjectMembersState.loading());
    final result = await _repository.listMembers(projectServerId);
    result.when(
      success: (members) => emit(ProjectMembersState.loaded(members)),
      failure: (failure) => emit(ProjectMembersState.failure(failure)),
    );
  }

  /// Reloads the list on success so a removed member disappears
  /// immediately, without the caller having to call [load] itself.
  Future<void> removeMember({
    required String projectServerId,
    required String userId,
  }) async {
    final result = await _repository.removeMember(
      projectServerId: projectServerId,
      userId: userId,
    );
    await result.when(
      success: (_) => load(projectServerId),
      failure: (failure) async => emit(ProjectMembersState.failure(failure)),
    );
  }
}
