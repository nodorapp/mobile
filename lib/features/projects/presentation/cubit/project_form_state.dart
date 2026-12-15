import 'package:nodorap/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_form_state.freezed.dart';

@freezed
class ProjectFormState with _$ProjectFormState {
  const factory ProjectFormState.initial() = ProjectFormInitial;
  const factory ProjectFormState.submitting() = ProjectFormSubmitting;
  const factory ProjectFormState.success() = ProjectFormSuccess;
  const factory ProjectFormState.failure(AppFailure failure) =
      ProjectFormFailureState;
}
