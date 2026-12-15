import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';

import 'minutes_list_state.dart';

@lazySingleton
class MinutesListCubit extends Cubit<MinutesListState> {
  MinutesListCubit(this._repository) : super(const MinutesListState.initial());

  final MinutesRepository _repository;
  StreamSubscription<List<Minute>>? _subscription;

  void watch(String projectId) {
    unawaited(_subscription?.cancel());
    _subscription = _repository
        .watchMinutes(projectId)
        .listen((minutes) => emit(MinutesListState.loaded(minutes)));
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
