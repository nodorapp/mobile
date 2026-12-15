import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

import 'checklist_detail_state.dart';

@lazySingleton
class ChecklistDetailCubit extends Cubit<ChecklistDetailState> {
  ChecklistDetailCubit(this._repository)
      : super(const ChecklistDetailState.initial());

  final ChecklistsRepository _repository;
  StreamSubscription<List<ChecklistItem>>? _subscription;

  void watch(String checklistId) {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchChecklistItems(checklistId).listen(
          (items) => emit(ChecklistDetailState.loaded(items)),
        );
  }

  Future<void> fillItem({
    required ChecklistItem item,
    required bool? passes,
    required String comment,
  }) async {
    await _repository.fillChecklistItem(
      item: item,
      passes: passes,
      comment: comment,
    );
  }

  Future<void> finishChecklist(Checklist checklist) async {
    await _repository.finishChecklist(checklist);
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
