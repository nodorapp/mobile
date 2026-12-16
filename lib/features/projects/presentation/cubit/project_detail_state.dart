import 'package:nodorap/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_detail_state.freezed.dart';

@freezed
class ProjectDetailState with _$ProjectDetailState {
  const factory ProjectDetailState.initial() = ProjectDetailInitial;
  const factory ProjectDetailState.deleting() = ProjectDetailDeleting;
  const factory ProjectDetailState.deleted() = ProjectDetailDeleted;
  const factory ProjectDetailState.locationConfirmed() =
      ProjectDetailLocationConfirmed;
  const factory ProjectDetailState.progressLogged() =
      ProjectDetailProgressLogged;
  const factory ProjectDetailState.failure(AppFailure failure) =
      ProjectDetailFailureState;
}
