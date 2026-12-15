import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/domain/domain.dart';

import 'observation_media_state.dart';

@lazySingleton
class ObservationMediaCubit extends Cubit<ObservationMediaState> {
  ObservationMediaCubit(this._repository)
      : super(const ObservationMediaState.initial());

  final ObservationsRepository _repository;

  Future<void> load(String observationServerId) async {
    emit(const ObservationMediaState.loading());
    final result = await _repository.listMedia(observationServerId);
    result.when(
      success: (media) => emit(ObservationMediaState.loaded(media)),
      failure: (failure) => emit(ObservationMediaState.failure(failure)),
    );
  }

  Future<void> attachMedia({
    required String observationServerId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async {
    final current = state.whenOrNull(
      loaded: (media) => media,
      attaching: (media) => media,
    );
    emit(ObservationMediaState.attaching(current ?? const []));

    final result = await _repository.attachMedia(
      observationServerId: observationServerId,
      localFilePath: localFilePath,
      mimeType: mimeType,
      sizeBytes: sizeBytes,
    );
    await result.when(
      success: (_) => load(observationServerId),
      failure: (failure) async => emit(ObservationMediaState.failure(failure)),
    );
  }
}
