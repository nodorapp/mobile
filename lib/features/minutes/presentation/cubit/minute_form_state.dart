import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';

part 'minute_form_state.freezed.dart';

@freezed
sealed class MinuteFormState with _$MinuteFormState {
  const factory MinuteFormState.initial() = MinuteFormInitial;
  const factory MinuteFormState.submitting() = MinuteFormSubmitting;
  const factory MinuteFormState.success() = MinuteFormSuccess;
  const factory MinuteFormState.failure(AppFailure failure) =
      MinuteFormFailureState;
}
