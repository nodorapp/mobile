import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/data/datasources/minutes_remote_datasource.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: MinutesRepository)
class MinutesRepositoryImpl with NetworkMixin implements MinutesRepository {
  MinutesRepositoryImpl(this._db, this._syncEngine, this._remote);

  final AppDatabase _db;
  final SyncEngine _syncEngine;
  final MinutesRemoteDatasource _remote;
  final _uuid = const Uuid();

  @override
  Stream<List<Minute>> watchMinutes(String projectId) {
    return (_db.select(_db.localMinutes)
          ..where((t) => t.projectId.equals(projectId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(_toMinute).toList());
  }

  @override
  Stream<List<MinutePoint>> watchMinutePoints(String minuteId) {
    return (_db.select(_db.localMinutePoints)
          ..where((t) => t.minuteId.equals(minuteId))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .watch()
        .map((rows) => rows.map(_toPoint).toList());
  }

  @override
  Stream<List<MinuteParticipant>> watchMinuteParticipants(String minuteId) {
    return (_db.select(_db.localMinuteParticipants)
          ..where((t) => t.minuteId.equals(minuteId)))
        .watch()
        .map((rows) => rows.map(_toParticipant).toList());
  }

  @override
  Future<Result<Empty, AppFailure>> createMinute({
    required String projectId,
    required String topic,
    required List<MinutePointInput> points,
    required List<MinuteParticipantInput> participants,
  }) async {
    final id = _uuid.v4();
    await _db.into(_db.localMinutes).insert(
          LocalMinutesCompanion.insert(
            id: id,
            projectId: projectId,
            topic: topic,
            createdAt: DateTime.now(),
          ),
        );
    await _db.batch((batch) {
      batch.insertAll(
        _db.localMinutePoints,
        [
          for (var i = 0; i < points.length; i++)
            LocalMinutePointsCompanion.insert(
              id: _uuid.v4(),
              minuteId: id,
              position: i + 1,
              point: points[i].point,
              conclusion: Value(points[i].conclusion),
            ),
        ],
      );
      batch.insertAll(
        _db.localMinuteParticipants,
        [
          for (final participant in participants)
            LocalMinuteParticipantsCompanion.insert(
              minuteId: id,
              userId: participant.userId,
              organizationId: participant.organizationId,
              userEmail: Value(participant.userEmail),
              userName: Value(participant.userName),
            ),
        ],
      );
    });

    await _syncEngine.enqueue(
      entityType: SyncEntityType.minute,
      clientUuid: id,
      payload: {
        'project_id': projectId,
        'topic': topic,
        'points': [
          for (final point in points)
            {'point': point.point, 'conclusion': point.conclusion},
        ],
        'participants': [
          for (final participant in participants)
            {
              'user_id': participant.userId,
              'organization_id': participant.organizationId,
            },
        ],
      },
    );
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> finishMinute(Minute minute) {
    return ifHasConnection(() async {
      final serverId = minute.serverId!;
      await _remote.finishMinute(serverId);
      await (_db.update(_db.localMinutes)..where((t) => t.id.equals(minute.id)))
          .write(const LocalMinutesCompanion(isFinished: Value(true)));
      return empty;
    });
  }

  @override
  Future<Result<Empty, AppFailure>> signMinute({
    required Minute minute,
    required String signedByUserId,
  }) {
    return ifHasConnection(() async {
      await _remote.signMinute(minute.serverId!);
      await (_db.update(_db.localMinuteParticipants)
            ..where(
              (t) =>
                  t.minuteId.equals(minute.id) &
                  t.userId.equals(signedByUserId),
            ))
          .write(
        LocalMinuteParticipantsCompanion(
          signed: const Value(true),
          signedAt: Value(DateTime.now()),
        ),
      );
      return empty;
    });
  }

  Minute _toMinute(LocalMinute row) {
    return Minute(
      id: row.id,
      serverId: row.serverId,
      projectId: row.projectId,
      topic: row.topic,
      version: row.version,
      isCurrent: row.isCurrent,
      isFinished: row.isFinished,
      createdAt: row.createdAt,
    );
  }

  MinutePoint _toPoint(LocalMinutePoint row) {
    return MinutePoint(
      id: row.id,
      minuteId: row.minuteId,
      position: row.position,
      point: row.point,
      conclusion: row.conclusion,
    );
  }

  MinuteParticipant _toParticipant(LocalMinuteParticipant row) {
    return MinuteParticipant(
      minuteId: row.minuteId,
      userId: row.userId,
      organizationId: row.organizationId,
      signed: row.signed,
      userEmail: row.userEmail,
      userName: row.userName,
      signedAt: row.signedAt,
    );
  }
}
