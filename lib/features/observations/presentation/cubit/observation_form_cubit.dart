import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/domain/domain.dart';

import 'observation_form_state.dart';

@lazySingleton
class ObservationFormCubit extends Cubit<ObservationFormState> {
  ObservationFormCubit(this._repository)
      : super(const ObservationFormState.initial());

  final ObservationsRepository _repository;

  Future<void> createObservation({
    required String projectId,
    required String kind,
    String? comment,
    int? classification,
  }) async {
    emit(const ObservationFormState.submitting());
    final result = await _repository.createObservation(
      projectId: projectId,
      kind: kind,
      comment: comment,
      classification: classification,
    );
    result.when(
      success: (_) => emit(const ObservationFormState.success()),
      failure: (failure) => emit(ObservationFormState.failure(failure)),
    );
  }

  Future<void> updateObservation({
    required Observation observation,
    String? comment,
    int? classification,
  }) async {
    emit(const ObservationFormState.submitting());
    final result = await _repository.updateObservation(
      observation: observation,
      comment: comment,
      classification: classification,
    );
    result.when(
      success: (_) => emit(const ObservationFormState.success()),
      failure: (failure) => emit(ObservationFormState.failure(failure)),
    );
  }

  void reset() => emit(const ObservationFormState.initial());
}
