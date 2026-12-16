import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/checklists.dart';
import 'package:nodorap/features/minutes/minutes.dart';
import 'package:nodorap/features/observations/observations.dart';
import 'package:nodorap/features/projects/projects.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeProjectsRepository implements ProjectsRepository {
  @override
  Stream<int> watchOpenObservationsCount(String projectId) => Stream.value(0);

  @override
  Stream<int> watchActiveChecklistsCount(String projectId) => Stream.value(0);

  @override
  Stream<List<Project>> watchProjects(String organizationId) =>
      const Stream.empty();

  @override
  Future<Result<Empty, AppFailure>> createProject({
    required String organizationId,
    required String name,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> updateProject({
    required Project project,
    required String name,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> deleteProject(Project project) async =>
      const Result.success(empty);

  @override
  Future<Result<List<ProjectMember>, AppFailure>> listMembers(
    String projectServerId,
  ) async =>
      const Result.success([]);

  @override
  Future<Result<Empty, AppFailure>> removeMember({
    required String projectServerId,
    required String userId,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> confirmLocation({
    required Project project,
    required double latitude,
    required double longitude,
  }) async =>
      const Result.success(empty);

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
  }) async =>
      const Result.success(empty);
}

class _FakeObservationsRepository implements ObservationsRepository {
  @override
  Stream<List<Observation>> watchObservations(String projectId) =>
      Stream.value(const []);

  @override
  Future<Result<Empty, AppFailure>> createObservation({
    required String projectId,
    required String kind,
    String? comment,
    int? classification,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> updateObservation({
    required Observation observation,
    String? comment,
    int? classification,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> hideObservation(
    Observation observation,
  ) async =>
      const Result.success(empty);

  @override
  Future<Result<List<ObservationMedia>, AppFailure>> listMedia(
    String observationServerId,
  ) async =>
      const Result.success([]);

  @override
  Future<Result<Empty, AppFailure>> attachMedia({
    required String observationServerId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async =>
      const Result.success(empty);
}

class _FakeChecklistsRepository implements ChecklistsRepository {
  @override
  Stream<List<Checklist>> watchChecklists(String projectId) =>
      Stream.value(const []);

  @override
  Stream<List<ChecklistItem>> watchChecklistItems(String checklistId) =>
      const Stream.empty();

  @override
  Stream<String?> watchChecklistSyncFailure(String checklistLocalId) =>
      Stream.value(null);

  @override
  Future<Result<List<ChecklistTemplateSummary>, AppFailure>> listTemplates(
    String organizationId,
  ) async =>
      const Result.success([]);

  @override
  Future<Result<Empty, AppFailure>> createChecklist({
    required String projectId,
    required String checklistTemplateId,
    String? location,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> fillChecklistItem({
    required ChecklistItem item,
    required bool? passes,
    required String comment,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> finishChecklist(
    Checklist checklist,
  ) async =>
      const Result.success(empty);
}

class _FakeMinutesRepository implements MinutesRepository {
  @override
  Stream<List<Minute>> watchMinutes(String projectId) => Stream.value(const []);

  @override
  Stream<List<MinutePoint>> watchMinutePoints(String minuteId) =>
      const Stream.empty();

  @override
  Stream<List<MinuteParticipant>> watchMinuteParticipants(
    String minuteId,
  ) =>
      const Stream.empty();

  @override
  Future<Result<Empty, AppFailure>> createMinute({
    required String projectId,
    required String topic,
    required List<MinutePointInput> points,
    required List<MinuteParticipantInput> participants,
  }) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> finishMinute(Minute minute) async =>
      const Result.success(empty);

  @override
  Future<Result<Empty, AppFailure>> signMinute({
    required Minute minute,
    required String signedByUserId,
  }) async =>
      const Result.success(empty);
}

Widget _wrapWithLocalizations(Widget home) {
  return MaterialApp(
    theme: AppTheme.light,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
}

Project _project() => Project(
      id: 'local-1',
      organizationId: 'org-1',
      name: 'Site A',
      isFinished: false,
      createdAt: DateTime.utc(2026),
      serverId: 'server-1',
    );

void main() {
  setUp(() {
    getIt
      ..registerLazySingleton<ProjectDetailCubit>(
        () => ProjectDetailCubit(_FakeProjectsRepository()),
      )
      ..registerLazySingleton<ProjectsRepository>(_FakeProjectsRepository.new)
      ..registerLazySingleton<ObservationsListCubit>(
        () => ObservationsListCubit(_FakeObservationsRepository()),
      )
      ..registerLazySingleton<ChecklistsListCubit>(
        () => ChecklistsListCubit(_FakeChecklistsRepository()),
      )
      ..registerLazySingleton<MinutesListCubit>(
        () => MinutesListCubit(_FakeMinutesRepository()),
      );
  });

  tearDown(() => getIt.reset());

  testWidgets(
    'switching tabs keeps each tab loaded instead of reshowing a spinner',
    (tester) async {
      await tester.pumpWidget(
        _wrapWithLocalizations(ProjectDetailScreen(project: _project())),
      );
      await tester.pump();

      final l10n = await AppLocalizations.delegate.load(const Locale('en'));

      expect(find.text(l10n.observationsEmpty), findsOneWidget);

      await tester.tap(find.text(l10n.checklistsTitle));
      await tester.pump();
      expect(find.text(l10n.checklistsEmpty), findsOneWidget);

      await tester.tap(find.text(l10n.observationsTitle));
      await tester.pump();

      // Still showing the already-loaded empty state, not a spinner —
      // confirms the IndexedStack kept ObservationsListCubit's
      // subscription alive instead of rebuilding it from scratch.
      expect(find.text(l10n.observationsEmpty), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    },
  );
}
