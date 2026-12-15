import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/domain/entities/entities.dart';

/// Mobile Phase 5, part 5 (`minutes`). Creating is offline-first;
/// everything else is REST-only — see [Minute]'s doc for why.
///
/// A minute pulled from another device never has local points or
/// participants at all (ADR-0031, confirmed in `sync_engine.dart`'s
/// `_upsertPulledMinute`: the pull payload only ever carries the
/// minute's own fields) — viewing those for a minute this device didn't
/// create itself would need a dedicated `GET /minutes/{id}` fetch this
/// phase doesn't build. Documented as a known gap rather than silently
/// showing an empty list with no explanation (`MinuteDetailScreen`).
abstract class MinutesRepository {
  Stream<List<Minute>> watchMinutes(String projectId);

  Stream<List<MinutePoint>> watchMinutePoints(String minuteId);

  Stream<List<MinuteParticipant>> watchMinuteParticipants(String minuteId);

  Future<Result<Empty, AppFailure>> createMinute({
    required String projectId,
    required String topic,
    required List<MinutePointInput> points,
    required List<MinuteParticipantInput> participants,
  });

  /// `POST /minutes/{id}/finish` — requires [Minute.serverId].
  Future<Result<Empty, AppFailure>> finishMinute(Minute minute);

  /// `POST /minutes/{id}/sign` — the backend signs whoever is
  /// authenticated, not a chosen target, so [signedByUserId] is only
  /// used to update the matching local participant row afterward (the
  /// caller resolves it via `ProfileRepository.getMyProfile`, kept out
  /// of this module's own dependencies).
  Future<Result<Empty, AppFailure>> signMinute({
    required Minute minute,
    required String signedByUserId,
  });
}
