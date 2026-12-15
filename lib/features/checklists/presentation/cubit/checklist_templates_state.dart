import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

part 'checklist_templates_state.freezed.dart';

@freezed
sealed class ChecklistTemplatesState with _$ChecklistTemplatesState {
  const factory ChecklistTemplatesState.initial() = ChecklistTemplatesInitial;
  const factory ChecklistTemplatesState.loading() = ChecklistTemplatesLoading;
  const factory ChecklistTemplatesState.loaded(
    List<ChecklistTemplateSummary> templates,
  ) = ChecklistTemplatesLoaded;
  const factory ChecklistTemplatesState.failure(AppFailure failure) =
      ChecklistTemplatesFailureState;
}
