import 'dart:io';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/data/datasources/observations_remote_datasource.dart';
import 'package:nodorap/features/observations/domain/domain.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: ObservationsRepository)
class ObservationsRepositoryImpl
    with NetworkMixin
    implements ObservationsRepository {
  ObservationsRepositoryImpl(this._db, this._syncEngine, this._remote);

  final AppDatabase _db;
  final SyncEngine _syncEngine;
  final ObservationsRemoteDatasource _remote;
  final _uuid = const Uuid();

  @override
  Stream<List<Observation>> watchObservations(String projectId) {
    return (_db.select(_db.localObservations)
          ..where((t) => t.projectId.equals(projectId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(_toObservation).toList());
  }

  @override
  Future<Result<Empty, AppFailure>> createObservation({
    required String projectId,
    required String kind,
    String? comment,
    int? classification,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now();
    await _db.into(_db.localObservations).insert(
          LocalObservationsCompanion.insert(
            id: id,
            projectId: projectId,
            kind: Value(kind),
            comment: Value(comment),
            classification: Value(classification),
            createdAt: now,
          ),
        );
    await _syncEngine.enqueue(
      entityType: SyncEntityType.observation,
      clientUuid: id,
      payload: {
        'project_id': projectId,
        'kind': kind,
        'comment': comment,
        'classification': classification,
      },
    );
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> updateObservation({
    required Observation observation,
    String? comment,
    int? classification,
  }) {
    return ifHasConnection(() async {
      final serverId = observation.serverId!;
      await _remote.updateObservation(
        observationServerId: serverId,
        comment: comment ?? '',
        classification: classification,
        latitude: observation.latitude,
        longitude: observation.longitude,
      );
      await (_db.update(_db.localObservations)
            ..where((t) => t.serverId.equals(serverId)))
          .write(
        LocalObservationsCompanion(
          comment: Value(comment),
          classification: Value(classification),
        ),
      );
      return empty;
    });
  }

  @override
  Future<Result<Empty, AppFailure>> hideObservation(Observation observation) {
    return ifHasConnection(() async {
      final serverId = observation.serverId!;
      await _remote.hideObservation(serverId);
      await (_db.update(_db.localObservations)
            ..where((t) => t.serverId.equals(serverId)))
          .write(const LocalObservationsCompanion(isHidden: Value(true)));
      return empty;
    });
  }

  @override
  Future<Result<List<ObservationMedia>, AppFailure>> listMedia(
    String observationServerId,
  ) {
    return ifHasConnection(() async {
      final data = await _remote.listMedia(observationServerId);
      final media = <ObservationMedia>[];
      for (final raw in data.cast<Map<String, dynamic>>()) {
        final status = raw['status'] as String;
        final id = raw['id'] as String;
        media.add(
          ObservationMedia(
            id: id,
            mimeType: raw['mime_type'] as String,
            sizeBytes: raw['size_bytes'] as int,
            status: status,
            downloadUrl:
                status == 'available' ? await _remote.downloadUrl(id) : null,
          ),
        );
      }
      return media;
    });
  }

  @override
  Future<Result<Empty, AppFailure>> attachMedia({
    required String observationServerId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  }) {
    return ifHasConnection(() async {
      final requested = await _remote.requestMediaUpload(
        observationServerId: observationServerId,
        mimeType: mimeType,
        sizeBytes: sizeBytes,
      );
      final uploadUrl = requested['upload_url'] as String;
      final mediaAssetId = requested['id'] as String;

      final bytes = await File(localFilePath).readAsBytes();
      // A bare Dio with none of getIt<Dio>()'s interceptors — same
      // reasoning as DocumentUploadService: uploadUrl is an absolute URL
      // to object storage, and its signature was computed over exactly
      // this Content-Type.
      final upload = Dio();
      final response = await upload.put<void>(
        uploadUrl,
        data: bytes,
        options: Options(headers: {'Content-Type': mimeType}),
      );
      if ((response.statusCode ?? 0) ~/ 100 != 2) {
        throw const ServerException(message: 'Upload to storage failed');
      }

      await _remote.confirmMediaUpload(mediaAssetId);
      return empty;
    });
  }

  Observation _toObservation(LocalObservation row) {
    return Observation(
      id: row.id,
      serverId: row.serverId,
      projectId: row.projectId,
      sequenceNumber: row.sequenceNumber,
      kind: row.kind,
      comment: row.comment,
      classification: row.classification,
      latitude: row.latitude,
      longitude: row.longitude,
      status: row.status,
      isHidden: row.isHidden,
      createdAt: row.createdAt,
    );
  }
}
