import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_members_state.freezed.dart';

@freezed
class ProjectMembersState with _$ProjectMembersState {
  const factory ProjectMembersState.initial() = ProjectMembersInitial;
  const factory ProjectMembersState.loading() = ProjectMembersLoading;
  const factory ProjectMembersState.loaded(List<ProjectMember> members) =
      ProjectMembersLoaded;
  const factory ProjectMembersState.failure(AppFailure failure) =
      ProjectMembersFailureState;
}
