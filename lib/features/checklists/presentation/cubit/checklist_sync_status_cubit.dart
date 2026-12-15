import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

import 'checklist_sync_status_state.dart';

@lazySingleton
class ChecklistSyncStatusCubit extends Cubit<ChecklistSyncStatusState> {
  ChecklistSyncStatusCubit(this._repository)
      : super(const ChecklistSyncStatusState.initial());

  final ChecklistsRepository _repository;
  StreamSubscription<String?>? _subscription;

  void watch(String checklistLocalId) {
    unawaited(_subscription?.cancel());
    _subscription = _repository
        .watchChecklistSyncFailure(checklistLocalId)
        .listen((message) => emit(ChecklistSyncStatusState.value(message)));
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
