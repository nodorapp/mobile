import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/observations.dart';

class _FakeObservationsRepository implements ObservationsRepository {
  final _controller = StreamController<List<Observation>>.broadcast();
  AppFailure? failure;
  List<ObservationMedia> media = const [];

  void emit(List<Observation> observations) => _controller.add(observations);

  @override
  Stream<List<Observation>> watchObservations(String projectId) =>
      _controller.stream;

  @override
  Future<Result<Empty, AppFailure>> createObservation({
    required String projectId,
    required String kind,
    String? comment,
    int? classification,
  }) async {
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> updateObservation({
    required Observation observation,
    String? comment,
    int? classification,
  }) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> hideObservation(
    Observation observation,
  ) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<List<ObservationMedia>, AppFailure>> listMedia(
    String observationServerId,
  ) async {
    if (failure != null) return Result.failure(failure!);
    return Result.success(media);
  }

  @override
  Future<Result<Empty, AppFailure>> attachMedia({
    required String observationServerId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async {
    if (failure != null) return Result.failure(failure!);
    media = [
      ...media,
      ObservationMedia(
        id: 'media-${media.length + 1}',
        mimeType: mimeType,
        sizeBytes: sizeBytes,
        status: 'available',
        downloadUrl: 'https://example.test/$mimeType',
      ),
    ];
    return const Result.success(empty);
  }
}

Observation _observation({String? serverId}) => Observation(
      id: 'local-1',
      projectId: 'project-1',
      kind: ObservationKinds.fieldNote,
      status: 'open',
      isHidden: false,
      createdAt: DateTime.utc(2026),
      serverId: serverId,
    );

void main() {
  late _FakeObservationsRepository repository;

  setUp(() => repository = _FakeObservationsRepository());

  group('ObservationsListCubit —', () {
    test('reflects whatever the repository stream emits', () async {
      final cubit = ObservationsListCubit(repository);
      cubit.watch('project-1');

      repository.emit([_observation()]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<ObservationsListLoaded>());
      expect(
        (cubit.state as ObservationsListLoaded).observations,
        hasLength(1),
      );
    });
  });

  group('ObservationFormCubit —', () {
    test('createObservation reaches success', () async {
      final cubit = ObservationFormCubit(repository);
      await cubit.createObservation(
        projectId: 'project-1',
        kind: ObservationKinds.photoReport,
      );
      expect(cubit.state, const ObservationFormState.success());
    });

    test('updateObservation surfaces a repository failure', () async {
      repository.failure = const ConnectionFailure();
      final cubit = ObservationFormCubit(repository);
      await cubit.updateObservation(
        observation: _observation(serverId: 'srv-1'),
        comment: 'x',
      );
      expect(cubit.state, isA<ObservationFormFailureState>());
    });
  });

  group('ObservationDetailCubit —', () {
    test('hideObservation reaches hidden on success', () async {
      final cubit = ObservationDetailCubit(repository);
      await cubit.hideObservation(_observation(serverId: 'srv-1'));
      expect(cubit.state, const ObservationDetailState.hidden());
    });

    test('hideObservation surfaces a repository failure', () async {
      repository.failure = const ServerFailure(message: 'nope');
      final cubit = ObservationDetailCubit(repository);
      await cubit.hideObservation(_observation(serverId: 'srv-1'));
      expect(cubit.state, isA<ObservationDetailFailureState>());
    });
  });

  group('ObservationMediaCubit —', () {
    test('attachMedia reloads the list with the new photo', () async {
      final cubit = ObservationMediaCubit(repository);
      await cubit.load('srv-1');
      expect((cubit.state as ObservationMediaLoaded).media, isEmpty);

      await cubit.attachMedia(
        observationServerId: 'srv-1',
        localFilePath: '/tmp/photo.jpg',
        mimeType: 'image/jpeg',
        sizeBytes: 1024,
      );

      expect((cubit.state as ObservationMediaLoaded).media, hasLength(1));
    });
  });
}
