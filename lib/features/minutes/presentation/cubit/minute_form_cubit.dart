import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';

import 'minute_form_state.dart';

@lazySingleton
class MinuteFormCubit extends Cubit<MinuteFormState> {
  MinuteFormCubit(this._repository) : super(const MinuteFormState.initial());

  final MinutesRepository _repository;

  Future<void> createMinute({
    required String projectId,
    required String topic,
    required List<MinutePointInput> points,
    required List<MinuteParticipantInput> participants,
  }) async {
    emit(const MinuteFormState.submitting());
    final result = await _repository.createMinute(
      projectId: projectId,
      topic: topic,
      points: points,
      participants: participants,
    );
    result.when(
      success: (_) => emit(const MinuteFormState.success()),
      failure: (failure) => emit(MinuteFormState.failure(failure)),
    );
  }

  void reset() => emit(const MinuteFormState.initial());
}
