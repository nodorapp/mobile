import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';

part 'document_form_state.freezed.dart';

@freezed
sealed class DocumentFormState with _$DocumentFormState {
  const factory DocumentFormState.initial() = DocumentFormInitial;
  const factory DocumentFormState.submitting() = DocumentFormSubmitting;
  const factory DocumentFormState.success() = DocumentFormSuccess;
  const factory DocumentFormState.failure(AppFailure failure) =
      DocumentFormFailureState;
}
