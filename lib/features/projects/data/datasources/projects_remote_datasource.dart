import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// REST-only calls on the projects module (`api/internal/projects/http/
/// handlers.go`) — everything the sync protocol doesn't cover: editing
/// and deleting an existing project, and managing its members.
@lazySingleton
class ProjectsRemoteDatasource with RequestMixin {
  // The backend's PATCH replaces the whole project record (it isn't a
  // partial merge), so every field it accepts has to be re-sent even
  // when only `name` changed — otherwise un-sent fields like
  // `is_finished` would silently revert to their zero value.
  Future<Map<String, dynamic>> updateProject({
    required String projectServerId,
    required String name,
    required bool isFinished,
    Object? address,
    double? investmentAmount,
    double? surfaceArea,
  }) {
    return patch<Map<String, dynamic>>(
      path: '/projects/$projectServerId',
      body: {
        'name': name,
        'is_finished': isFinished,
        'address': address,
        'investment_amount': investmentAmount,
        'surface_area': surfaceArea,
      },
    );
  }

  Future<void> deleteProject(String projectServerId) {
    return delete<void>(path: '/projects/$projectServerId');
  }

  Future<List<dynamic>> listMembers(String projectServerId) {
    return get<List<dynamic>>(path: '/projects/$projectServerId/members');
  }

  Future<void> removeMember({
    required String projectServerId,
    required String userId,
  }) {
    return delete<void>(
      path: '/projects/$projectServerId/members/$userId',
    );
  }
}
