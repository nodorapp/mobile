import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/domain/domain.dart';

import 'observation_detail_state.dart';

@lazySingleton
class ObservationDetailCubit extends Cubit<ObservationDetailState> {
  ObservationDetailCubit(this._repository)
      : super(const ObservationDetailState.initial());

  final ObservationsRepository _repository;

  Future<void> hideObservation(Observation observation) async {
    emit(const ObservationDetailState.hiding());
    final result = await _repository.hideObservation(observation);
    result.when(
      success: (_) => emit(const ObservationDetailState.hidden()),
      failure: (failure) => emit(ObservationDetailState.failure(failure)),
    );
  }

  void reset() => emit(const ObservationDetailState.initial());
}
