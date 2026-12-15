import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/features/observations/domain/domain.dart';

import 'observations_list_state.dart';

@lazySingleton
class ObservationsListCubit extends Cubit<ObservationsListState> {
  ObservationsListCubit(this._repository)
      : super(const ObservationsListState.initial());

  final ObservationsRepository _repository;
  StreamSubscription<List<Observation>>? _subscription;

  void watch(String projectId) {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchObservations(projectId).listen(
          (observations) => emit(ObservationsListState.loaded(observations)),
        );
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
