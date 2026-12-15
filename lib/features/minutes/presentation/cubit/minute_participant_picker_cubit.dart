import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

import 'minute_participant_picker_state.dart';

/// Loads a project's member list to pick a minute's participants from
/// — a cross-feature dependency on [ProjectsRepository], the same
/// pattern `checklists`' screens already use to accept a whole
/// `Project` for navigation.
@lazySingleton
class MinuteParticipantPickerCubit extends Cubit<MinuteParticipantPickerState> {
  MinuteParticipantPickerCubit(this._repository)
      : super(const MinuteParticipantPickerState.initial());

  final ProjectsRepository _repository;

  Future<void> load(String projectServerId) async {
    emit(const MinuteParticipantPickerState.loading());
    final result = await _repository.listMembers(projectServerId);
    result.when(
      success: (members) => emit(MinuteParticipantPickerState.loaded(members)),
      failure: (failure) => emit(MinuteParticipantPickerState.failure(failure)),
    );
  }
}
