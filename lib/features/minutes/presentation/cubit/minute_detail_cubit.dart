import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';
import 'package:nodorap/features/organizations/domain/domain.dart';

import 'minute_detail_state.dart';

/// Combines [MinutesRepository]'s two separate item streams into one
/// state by hand (no reactive-combinators dependency in this codebase
/// yet) — each stream updates its own half and re-emits.
@lazySingleton
class MinuteDetailCubit extends Cubit<MinuteDetailState> {
  MinuteDetailCubit(this._repository, this._profileRepository)
      : super(const MinuteDetailState.initial());

  final MinutesRepository _repository;
  final ProfileRepository _profileRepository;
  StreamSubscription<List<MinutePoint>>? _pointsSubscription;
  StreamSubscription<List<MinuteParticipant>>? _participantsSubscription;
  List<MinutePoint> _points = const [];
  List<MinuteParticipant> _participants = const [];

  void watch(String minuteId) {
    unawaited(_pointsSubscription?.cancel());
    unawaited(_participantsSubscription?.cancel());
    _points = const [];
    _participants = const [];

    _pointsSubscription =
        _repository.watchMinutePoints(minuteId).listen((points) {
      _points = points;
      _emitLoaded();
    });
    _participantsSubscription =
        _repository.watchMinuteParticipants(minuteId).listen((participants) {
      _participants = participants;
      _emitLoaded();
    });
  }

  void _emitLoaded() {
    emit(
        MinuteDetailState.loaded(points: _points, participants: _participants));
  }

  /// Returns the failure if the action didn't succeed, so the screen can
  /// show it — null on success. These are one-shot actions, not part of
  /// the streamed [MinuteDetailState], so they don't need their own
  /// state variant.
  Future<AppFailure?> finish(Minute minute) async {
    final result = await _repository.finishMinute(minute);
    return result.whenOrNull(failure: (failure) => failure);
  }

  /// Resolves the signed-in user's own id (`GET /me`) before signing —
  /// the backend always signs the authenticated caller, never a chosen
  /// target, so this is only needed to update the right local
  /// participant row afterward.
  Future<AppFailure?> sign(Minute minute) async {
    final profile = await _profileRepository.getMyProfile();
    return profile.when(
      success: (profile) async {
        final result = await _repository.signMinute(
          minute: minute,
          signedByUserId: profile.id,
        );
        return result.whenOrNull(failure: (failure) => failure);
      },
      failure: (failure) async => failure,
    );
  }

  @override
  Future<void> close() {
    unawaited(_pointsSubscription?.cancel());
    unawaited(_participantsSubscription?.cancel());
    return super.close();
  }
}
