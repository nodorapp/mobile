import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/projects.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeProjectsRepository implements ProjectsRepository {
  final _controller = StreamController<List<Project>>.broadcast();
  AppFailure? failure;
  List<ProjectMember> members = const [];
  String? removedUserId;

  void emit(List<Project> projects) => _controller.add(projects);

  @override
  Stream<List<Project>> watchProjects(String organizationId) =>
      _controller.stream;

  @override
  Stream<int> watchOpenObservationsCount(String projectId) => Stream.value(0);

  @override
  Stream<int> watchActiveChecklistsCount(String projectId) => Stream.value(0);

  @override
  Future<Result<Empty, AppFailure>> createProject({
    required String organizationId,
    required String name,
  }) async {
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> updateProject({
    required Project project,
    required String name,
  }) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> deleteProject(Project project) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<List<ProjectMember>, AppFailure>> listMembers(
    String projectServerId,
  ) async {
    if (failure != null) return Result.failure(failure!);
    return Result.success(members);
  }

  @override
  Future<Result<Empty, AppFailure>> removeMember({
    required String projectServerId,
    required String userId,
  }) async {
    removedUserId = userId;
    members = members.where((m) => m.userId != userId).toList();
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> confirmLocation({
    required Project project,
    required double latitude,
    required double longitude,
  }) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Stream<List<ProjectProgressSnapshot>> watchProgressSnapshots(
    String projectId,
  ) =>
      Stream.value(const []);

  @override
  Future<Result<Empty, AppFailure>> addProgressSnapshot({
    required String projectId,
    required DateTime recordedOn,
    required int percent,
  }) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }
}

Project _project({String? serverId}) => Project(
      id: 'local-1',
      organizationId: 'org-1',
      name: 'Site A',
      isFinished: false,
      createdAt: DateTime.utc(2026),
      serverId: serverId,
    );

void main() {
  late _FakeProjectsRepository repository;

  setUp(() => repository = _FakeProjectsRepository());

  group('ProjectsListCubit —', () {
    test('reflects whatever the repository stream emits', () async {
      final cubit = ProjectsListCubit(repository);
      cubit.watch('org-1');

      repository.emit([_project()]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<ProjectsListLoaded>());
      expect(
        (cubit.state as ProjectsListLoaded).projects.single.name,
        'Site A',
      );
    });
  });

  group('ProjectFormCubit —', () {
    test('createProject reaches success', () async {
      final cubit = ProjectFormCubit(repository);
      await cubit.createProject(organizationId: 'org-1', name: 'Site A');
      expect(cubit.state, const ProjectFormState.success());
    });

    test('updateProject surfaces a repository failure', () async {
      repository.failure = const ConnectionFailure();
      final cubit = ProjectFormCubit(repository);
      await cubit.updateProject(
        project: _project(serverId: 'srv-1'),
        name: 'x',
      );
      expect(cubit.state, isA<ProjectFormFailureState>());
    });
  });

  group('ProjectDetailCubit —', () {
    test('deleteProject reaches deleted on success', () async {
      final cubit = ProjectDetailCubit(repository);
      await cubit.deleteProject(_project(serverId: 'srv-1'));
      expect(cubit.state, const ProjectDetailState.deleted());
    });

    test('deleteProject surfaces a repository failure', () async {
      repository.failure = const ServerFailure(message: 'nope');
      final cubit = ProjectDetailCubit(repository);
      await cubit.deleteProject(_project(serverId: 'srv-1'));
      expect(cubit.state, isA<ProjectDetailFailureState>());
    });
  });

  group('ProjectMembersCubit —', () {
    test('removeMember drops the member and reloads the list', () async {
      repository.members = const [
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
      final cubit = ProjectMembersCubit(repository);
      await cubit.load('srv-1');
      expect((cubit.state as ProjectMembersLoaded).members, hasLength(1));

      await cubit.removeMember(projectServerId: 'srv-1', userId: 'user-1');

      expect(repository.removedUserId, 'user-1');
      expect((cubit.state as ProjectMembersLoaded).members, isEmpty);
    });
  });
}
