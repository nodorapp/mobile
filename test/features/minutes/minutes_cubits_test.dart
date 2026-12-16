import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/minutes.dart';
import 'package:nodorap/features/organizations/organizations.dart';
import 'package:nodorap/features/projects/projects.dart';

class _FakeMinutesRepository implements MinutesRepository {
  final _minutesController = StreamController<List<Minute>>.broadcast();
  final _pointsController = StreamController<List<MinutePoint>>.broadcast();
  final _participantsController =
      StreamController<List<MinuteParticipant>>.broadcast();
  AppFailure? failure;
  List<MinutePointInput>? lastPoints;
  List<MinuteParticipantInput>? lastParticipants;
  String? lastSignedByUserId;

  void emitMinutes(List<Minute> minutes) => _minutesController.add(minutes);
  void emitPoints(List<MinutePoint> points) => _pointsController.add(points);
  void emitParticipants(List<MinuteParticipant> participants) =>
      _participantsController.add(participants);

  @override
  Stream<List<Minute>> watchMinutes(String projectId) =>
      _minutesController.stream;

  @override
  Stream<List<MinutePoint>> watchMinutePoints(String minuteId) =>
      _pointsController.stream;

  @override
  Stream<List<MinuteParticipant>> watchMinuteParticipants(
    String minuteId,
  ) =>
      _participantsController.stream;

  @override
  Future<Result<Empty, AppFailure>> createMinute({
    required String projectId,
    required String topic,
    required List<MinutePointInput> points,
    required List<MinuteParticipantInput> participants,
  }) async {
    lastPoints = points;
    lastParticipants = participants;
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> finishMinute(Minute minute) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> signMinute({
    required Minute minute,
    required String signedByUserId,
  }) async {
    lastSignedByUserId = signedByUserId;
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }
}

class _FakeProfileRepository implements ProfileRepository {
  @override
  Future<Result<UserProfile, AppFailure>> getMyProfile() async {
    return const Result.success(
      UserProfile(
        id: 'user-1',
        email: 'a@test.dev',
        displayName: 'A',
        phone: '',
        avatarUrl: '',
      ),
    );
  }

  @override
  Future<Result<UserProfile, AppFailure>> switchActiveOrganization(
    String organizationId,
  ) =>
      throw UnimplementedError();
}

class _FakeProjectsRepository implements ProjectsRepository {
  List<ProjectMember> members = const [];
  AppFailure? failure;

  @override
  Future<Result<List<ProjectMember>, AppFailure>> listMembers(
    String projectServerId,
  ) async {
    if (failure != null) return Result.failure(failure!);
    return Result.success(members);
  }

  @override
  Stream<List<Project>> watchProjects(String organizationId) =>
      const Stream.empty();

  @override
  Stream<int> watchOpenObservationsCount(String projectId) =>
      const Stream.empty();

  @override
  Stream<int> watchActiveChecklistsCount(String projectId) =>
      const Stream.empty();

  @override
  Future<Result<Empty, AppFailure>> createProject({
    required String organizationId,
    required String name,
  }) =>
      throw UnimplementedError();

  @override
  Future<Result<Empty, AppFailure>> updateProject({
    required Project project,
    required String name,
  }) =>
      throw UnimplementedError();

  @override
  Future<Result<Empty, AppFailure>> deleteProject(Project project) =>
      throw UnimplementedError();

  @override
  Future<Result<Empty, AppFailure>> removeMember({
    required String projectServerId,
    required String userId,
  }) =>
      throw UnimplementedError();

  @override
  Future<Result<Empty, AppFailure>> confirmLocation({
    required Project project,
    required double latitude,
    required double longitude,
  }) =>
      throw UnimplementedError();

  @override
  Stream<List<ProjectProgressSnapshot>> watchProgressSnapshots(
    String projectId,
  ) =>
      const Stream.empty();

  @override
  Future<Result<Empty, AppFailure>> addProgressSnapshot({
    required String projectId,
    required DateTime recordedOn,
    required int percent,
  }) =>
      throw UnimplementedError();
}

Minute _minute({String? serverId}) => Minute(
      id: 'local-1',
      projectId: 'project-1',
      topic: 'Kickoff',
      version: 1,
      isCurrent: true,
      isFinished: false,
      createdAt: DateTime.utc(2026),
      serverId: serverId,
    );

void main() {
  late _FakeMinutesRepository repository;

  setUp(() => repository = _FakeMinutesRepository());

  group('MinutesListCubit —', () {
    test('reflects whatever the repository stream emits', () async {
      final cubit = MinutesListCubit(repository);
      cubit.watch('project-1');

      repository.emitMinutes([_minute()]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<MinutesListLoaded>());
      expect((cubit.state as MinutesListLoaded).minutes, hasLength(1));
    });
  });

  group('MinuteParticipantPickerCubit —', () {
    test('loads the project member pool', () async {
      final projectsRepository = _FakeProjectsRepository()
        ..members = const [
          ProjectMember(
            userId: 'user-1',
            email: 'a@test.dev',
            name: 'A',
            organizationId: 'org-1',
            roleId: 'role-1',
            roleName: 'inspector',
            isActive: true,
          ),
        ];
      final cubit = MinuteParticipantPickerCubit(projectsRepository);
      await cubit.load('srv-1');

      expect(cubit.state, isA<MinuteParticipantPickerLoaded>());
      expect(
        (cubit.state as MinuteParticipantPickerLoaded).members.single.name,
        'A',
      );
    });
  });

  group('MinuteFormCubit —', () {
    test('createMinute forwards points and participants, reaches success',
        () async {
      final cubit = MinuteFormCubit(repository);
      const points = [MinutePointInput(point: 'Budget review')];
      const participants = [
        MinuteParticipantInput(
          userId: 'user-1',
          organizationId: 'org-1',
          userEmail: 'a@test.dev',
          userName: 'A',
        ),
      ];

      await cubit.createMinute(
        projectId: 'project-1',
        topic: 'Kickoff',
        points: points,
        participants: participants,
      );

      expect(cubit.state, const MinuteFormState.success());
      expect(repository.lastPoints, points);
      expect(repository.lastParticipants, participants);
    });
  });

  group('MinuteDetailCubit —', () {
    test('watch combines the points and participants streams', () async {
      final cubit = MinuteDetailCubit(repository, _FakeProfileRepository());
      cubit.watch('local-1');

      repository.emitPoints(const [
        MinutePoint(id: 'p1', minuteId: 'local-1', position: 1, point: 'x'),
      ]);
      repository.emitParticipants(const [
        MinuteParticipant(
          minuteId: 'local-1',
          userId: 'user-1',
          organizationId: 'org-1',
          signed: false,
        ),
      ]);
      await Future<void>.delayed(Duration.zero);

      final state = cubit.state as MinuteDetailLoaded;
      expect(state.points, hasLength(1));
      expect(state.participants, hasLength(1));
    });

    test('sign resolves the current user id before calling the repository',
        () async {
      final cubit = MinuteDetailCubit(repository, _FakeProfileRepository());
      final failure = await cubit.sign(_minute(serverId: 'srv-1'));

      expect(failure, isNull);
      expect(repository.lastSignedByUserId, 'user-1');
    });

    test('finish surfaces a repository failure', () async {
      repository.failure = const ServerFailure(message: 'nope');
      final cubit = MinuteDetailCubit(repository, _FakeProfileRepository());

      final failure = await cubit.finish(_minute(serverId: 'srv-1'));

      expect(failure, isNotNull);
    });
  });
}
