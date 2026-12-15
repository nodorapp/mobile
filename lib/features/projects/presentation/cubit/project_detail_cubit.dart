import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/project_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ProjectDetailCubit extends Cubit<ProjectDetailState> {
  ProjectDetailCubit(this._repository)
      : super(const ProjectDetailState.initial());

  final ProjectsRepository _repository;

  Future<void> deleteProject(Project project) async {
    emit(const ProjectDetailState.deleting());
    final result = await _repository.deleteProject(project);
    result.when(
      success: (_) => emit(const ProjectDetailState.deleted()),
      failure: (failure) => emit(ProjectDetailState.failure(failure)),
    );
  }

  void reset() => emit(const ProjectDetailState.initial());
}
