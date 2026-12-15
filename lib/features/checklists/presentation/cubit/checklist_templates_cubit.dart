import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

import 'checklist_templates_state.dart';

@lazySingleton
class ChecklistTemplatesCubit extends Cubit<ChecklistTemplatesState> {
  ChecklistTemplatesCubit(this._repository)
      : super(const ChecklistTemplatesState.initial());

  final ChecklistsRepository _repository;

  Future<void> load(String organizationId) async {
    emit(const ChecklistTemplatesState.loading());
    final result = await _repository.listTemplates(organizationId);
    result.when(
      success: (templates) => emit(ChecklistTemplatesState.loaded(templates)),
      failure: (failure) => emit(ChecklistTemplatesState.failure(failure)),
    );
  }
}
