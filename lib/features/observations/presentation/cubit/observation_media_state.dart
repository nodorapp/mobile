import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/domain/domain.dart';

part 'observation_media_state.freezed.dart';

@freezed
sealed class ObservationMediaState with _$ObservationMediaState {
  const factory ObservationMediaState.initial() = ObservationMediaInitial;
  const factory ObservationMediaState.loading() = ObservationMediaLoading;
  const factory ObservationMediaState.loaded(List<ObservationMedia> media) =
      ObservationMediaLoaded;
  const factory ObservationMediaState.attaching(List<ObservationMedia> media) =
      ObservationMediaAttaching;
  const factory ObservationMediaState.failure(AppFailure failure) =
      ObservationMediaFailureState;
}
