import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';

part 'observation_detail_state.freezed.dart';

@freezed
sealed class ObservationDetailState with _$ObservationDetailState {
  const factory ObservationDetailState.initial() = ObservationDetailInitial;
  const factory ObservationDetailState.hiding() = ObservationDetailHiding;
  const factory ObservationDetailState.hidden() = ObservationDetailHidden;
  const factory ObservationDetailState.failure(AppFailure failure) =
      ObservationDetailFailureState;
}
