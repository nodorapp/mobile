import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

import 'checklist_form_state.dart';

@lazySingleton
class ChecklistFormCubit extends Cubit<ChecklistFormState> {
  ChecklistFormCubit(this._repository)
      : super(const ChecklistFormState.initial());

  final ChecklistsRepository _repository;

  Future<void> createChecklist({
    required String projectId,
    required String checklistTemplateId,
    String? location,
  }) async {
    emit(const ChecklistFormState.submitting());
    final result = await _repository.createChecklist(
      projectId: projectId,
      checklistTemplateId: checklistTemplateId,
      location: location,
    );
    result.when(
      success: (_) => emit(const ChecklistFormState.success()),
      failure: (failure) => emit(ChecklistFormState.failure(failure)),
    );
  }

  void reset() => emit(const ChecklistFormState.initial());
}
