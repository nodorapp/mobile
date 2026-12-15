import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/domain/entities/entities.dart';

/// Mobile Phase 5, part 4 (`checklists`). Unlike `projects`/
/// `observations`, every mutation here is offline-first — see
/// [Checklist]'s doc for why. Creating, editing, archiving, and pricing
/// a *template* (`checklist_template.manage`, platform-admin for master
/// templates, Stripe entitlements) is explicitly out of scope: plan.md
/// defers all of that to Phase 7. This module only ever reads the
/// template pool to let a project pick one to instantiate.
abstract class ChecklistsRepository {
  Future<Result<List<ChecklistTemplateSummary>, AppFailure>> listTemplates(
    String organizationId,
  );

  Stream<List<Checklist>> watchChecklists(String projectId);

  Stream<List<ChecklistItem>> watchChecklistItems(String checklistId);

  Future<Result<Empty, AppFailure>> createChecklist({
    required String projectId,
    required String checklistTemplateId,
    String? location,
  });

  Future<Result<Empty, AppFailure>> fillChecklistItem({
    required ChecklistItem item,
    required bool? passes,
    required String comment,
  });

  Future<Result<Empty, AppFailure>> finishChecklist(Checklist checklist);
}
