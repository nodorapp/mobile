import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

import 'checklists_list_state.dart';

@lazySingleton
class ChecklistsListCubit extends Cubit<ChecklistsListState> {
  ChecklistsListCubit(this._repository)
      : super(const ChecklistsListState.initial());

  final ChecklistsRepository _repository;
  StreamSubscription<List<Checklist>>? _subscription;

  void watch(String projectId) {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchChecklists(projectId).listen(
          (checklists) => emit(ChecklistsListState.loaded(checklists)),
        );
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
