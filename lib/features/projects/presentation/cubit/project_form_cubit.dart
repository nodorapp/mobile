import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/project_form_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Backs both the create and edit forms — there's no meaningful
/// difference in submission state between the two, only in which
/// repository call the screen ends up making.
@lazySingleton
class ProjectFormCubit extends Cubit<ProjectFormState> {
  ProjectFormCubit(this._repository) : super(const ProjectFormState.initial());

  final ProjectsRepository _repository;

  Future<void> createProject({
    required String organizationId,
    required String name,
  }) async {
    emit(const ProjectFormState.submitting());
    final result = await _repository.createProject(
      organizationId: organizationId,
      name: name,
    );
    result.when(
      success: (_) => emit(const ProjectFormState.success()),
      failure: (failure) => emit(ProjectFormState.failure(failure)),
    );
  }

  Future<void> updateProject({
    required Project project,
    required String name,
  }) async {
    emit(const ProjectFormState.submitting());
    final result = await _repository.updateProject(
      project: project,
      name: name,
    );
    result.when(
      success: (_) => emit(const ProjectFormState.success()),
      failure: (failure) => emit(ProjectFormState.failure(failure)),
    );
  }

  void reset() => emit(const ProjectFormState.initial());
}
