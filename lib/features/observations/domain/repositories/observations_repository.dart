import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/domain/entities/entities.dart';

/// Mobile Phase 5, part 3 (`observations`). Creating one is offline-first
/// (ADR-0031: it's one of the sync protocol's aggregates), the same
/// pattern [ProjectsRepository] already established — everything else
/// here (editing, hiding, and photos) is REST-only, since the sync
/// protocol only ever supports an observation's *creation*.
abstract class ObservationsRepository {
  /// A live, local-only view of every observation on [projectId] — see
  /// `ProjectsRepository.watchProjects`'s doc for why this reads
  /// [AppDatabase] directly instead of the network.
  Stream<List<Observation>> watchObservations(String projectId);

  Future<Result<Empty, AppFailure>> createObservation({
    required String projectId,
    required String kind,
    String? comment,
    int? classification,
  });

  /// `PATCH /observations/{id}` — requires [observation] to already have
  /// a [Observation.serverId].
  Future<Result<Empty, AppFailure>> updateObservation({
    required Observation observation,
    String? comment,
    int? classification,
  });

  /// `DELETE /observations/{id}` (hides it — the table has no real
  /// delete). Same [Observation.serverId] requirement as
  /// [updateObservation].
  Future<Result<Empty, AppFailure>> hideObservation(Observation observation);

  /// `GET /observations/{id}/media`, with each already-`available`
  /// asset's download URL resolved alongside it.
  Future<Result<List<ObservationMedia>, AppFailure>> listMedia(
    String observationServerId,
  );

  /// The full 3-call attach flow: request a presigned upload, `PUT` the
  /// file's bytes to it, then confirm.
  Future<Result<Empty, AppFailure>> attachMedia({
    required String observationServerId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  });
}
