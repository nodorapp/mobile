import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';

part 'checklist_form_state.freezed.dart';

@freezed
sealed class ChecklistFormState with _$ChecklistFormState {
  const factory ChecklistFormState.initial() = ChecklistFormInitial;
  const factory ChecklistFormState.submitting() = ChecklistFormSubmitting;
  const factory ChecklistFormState.success() = ChecklistFormSuccess;
  const factory ChecklistFormState.failure(AppFailure failure) =
      ChecklistFormFailureState;
}
