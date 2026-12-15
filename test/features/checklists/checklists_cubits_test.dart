import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/checklists.dart';

class _FakeChecklistsRepository implements ChecklistsRepository {
  final _checklistsController = StreamController<List<Checklist>>.broadcast();
  final _itemsController = StreamController<List<ChecklistItem>>.broadcast();
  AppFailure? failure;
  List<ChecklistTemplateSummary> templates = const [];
  ChecklistItem? lastFilled;
  Checklist? lastFinished;

  void emitChecklists(List<Checklist> checklists) =>
      _checklistsController.add(checklists);
  void emitItems(List<ChecklistItem> items) => _itemsController.add(items);

  @override
  Future<Result<List<ChecklistTemplateSummary>, AppFailure>> listTemplates(
    String organizationId,
  ) async {
    if (failure != null) return Result.failure(failure!);
    return Result.success(templates);
  }

  @override
  Stream<List<Checklist>> watchChecklists(String projectId) =>
      _checklistsController.stream;

  @override
  Stream<List<ChecklistItem>> watchChecklistItems(String checklistId) =>
      _itemsController.stream;

  @override
  Future<Result<Empty, AppFailure>> createChecklist({
    required String projectId,
    required String checklistTemplateId,
    String? location,
  }) async {
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> fillChecklistItem({
    required ChecklistItem item,
    required bool? passes,
    required String comment,
  }) async {
    lastFilled = item.copyWith(passes: passes, comment: comment);
    return const Result.success(empty);
  }

  @override
  Future<Result<Empty, AppFailure>> finishChecklist(
    Checklist checklist,
  ) async {
    lastFinished = checklist;
    return const Result.success(empty);
  }

  final _syncFailureController = StreamController<String?>.broadcast();
  void emitSyncFailure(String? message) => _syncFailureController.add(message);

  @override
  Stream<String?> watchChecklistSyncFailure(String checklistLocalId) =>
      _syncFailureController.stream;
}

Checklist _checklist({String? serverId}) => Checklist(
      id: 'local-1',
      projectId: 'project-1',
      checklistTemplateId: 'template-1',
      version: 1,
      isCurrent: true,
      isFinished: false,
      createdAt: DateTime.utc(2026),
      serverId: serverId,
    );

void main() {
  late _FakeChecklistsRepository repository;

  setUp(() => repository = _FakeChecklistsRepository());

  group('ChecklistsListCubit —', () {
    test('reflects whatever the repository stream emits', () async {
      final cubit = ChecklistsListCubit(repository);
      cubit.watch('project-1');

      repository.emitChecklists([_checklist()]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<ChecklistsListLoaded>());
      expect((cubit.state as ChecklistsListLoaded).checklists, hasLength(1));
    });
  });

  group('ChecklistTemplatesCubit —', () {
    test('loads the organization template pool', () async {
      repository.templates = const [
        ChecklistTemplateSummary(id: 't1', name: 'Fire safety', isMaster: true),
      ];
      final cubit = ChecklistTemplatesCubit(repository);
      await cubit.load('org-1');

      expect(cubit.state, isA<ChecklistTemplatesLoaded>());
      expect(
        (cubit.state as ChecklistTemplatesLoaded).templates.single.name,
        'Fire safety',
      );
    });

    test('surfaces a repository failure', () async {
      repository.failure = const ConnectionFailure();
      final cubit = ChecklistTemplatesCubit(repository);
      await cubit.load('org-1');
      expect(cubit.state, isA<ChecklistTemplatesFailureState>());
    });
  });

  group('ChecklistFormCubit —', () {
    test('createChecklist reaches success', () async {
      final cubit = ChecklistFormCubit(repository);
      await cubit.createChecklist(
        projectId: 'project-1',
        checklistTemplateId: 't1',
      );
      expect(cubit.state, const ChecklistFormState.success());
    });
  });

  group('ChecklistDetailCubit —', () {
    test('fillItem forwards the new passes/comment to the repository',
        () async {
      final cubit = ChecklistDetailCubit(repository);
      const item = ChecklistItem(
        id: 'item-1',
        checklistId: 'local-1',
        concept: 'Fire extinguisher present',
      );

      await cubit.fillItem(item: item, passes: true, comment: 'Checked');

      expect(repository.lastFilled?.passes, true);
      expect(repository.lastFilled?.comment, 'Checked');
    });

    test('finishChecklist forwards the checklist to the repository', () async {
      final cubit = ChecklistDetailCubit(repository);
      final checklist = _checklist(serverId: 'srv-1');

      await cubit.finishChecklist(checklist);

      expect(repository.lastFinished, checklist);
    });

    test('watch reflects whatever the repository stream emits', () async {
      final cubit = ChecklistDetailCubit(repository);
      cubit.watch('local-1');

      repository.emitItems(const [
        ChecklistItem(
          id: 'item-1',
          checklistId: 'local-1',
          concept: 'Fire extinguisher present',
        ),
      ]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<ChecklistDetailLoaded>());
      expect((cubit.state as ChecklistDetailLoaded).items, hasLength(1));
    });
  });

  group('ChecklistSyncStatusCubit —', () {
    test('reflects whatever the repository stream emits', () async {
      final cubit = ChecklistSyncStatusCubit(repository);
      cubit.watch('local-1');

      repository.emitSyncFailure('Template not purchased');
      await Future<void>.delayed(Duration.zero);

      expect(
        cubit.state,
        const ChecklistSyncStatusState.value('Template not purchased'),
      );
    });
  });
}
