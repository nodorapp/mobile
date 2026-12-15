import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'projects_list_state.freezed.dart';

@freezed
class ProjectsListState with _$ProjectsListState {
  const factory ProjectsListState.initial() = ProjectsListInitial;
  const factory ProjectsListState.loaded(List<Project> projects) =
      ProjectsListLoaded;
}
