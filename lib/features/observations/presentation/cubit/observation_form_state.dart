import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';

part 'observation_form_state.freezed.dart';

@freezed
sealed class ObservationFormState with _$ObservationFormState {
  const factory ObservationFormState.initial() = ObservationFormInitial;
  const factory ObservationFormState.submitting() = ObservationFormSubmitting;
  const factory ObservationFormState.success() = ObservationFormSuccess;
  const factory ObservationFormState.failure(AppFailure failure) =
      ObservationFormFailureState;
}
