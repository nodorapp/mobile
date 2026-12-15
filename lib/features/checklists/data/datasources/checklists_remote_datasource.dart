import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// The only REST call this module needs: everything else (creating a
/// checklist, filling an item, finishing it) goes through [SyncEngine]
/// instead (`api/internal/checklists/http/handlers.go`).
@lazySingleton
class ChecklistsRemoteDatasource with RequestMixin {
  Future<List<dynamic>> listTemplates(String organizationId) {
    return get<List<dynamic>>(
      path: '/organizations/$organizationId/checklist-templates',
    );
  }
}
