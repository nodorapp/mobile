import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/features/observations/domain/domain.dart';

part 'observations_list_state.freezed.dart';

@freezed
sealed class ObservationsListState with _$ObservationsListState {
  const factory ObservationsListState.initial() = ObservationsListInitial;
  const factory ObservationsListState.loaded(List<Observation> observations) =
      ObservationsListLoaded;
}
