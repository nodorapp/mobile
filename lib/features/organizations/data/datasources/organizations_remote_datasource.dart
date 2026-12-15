import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// Talks to the organizations module's membership-listing route
/// (`api/internal/organizations/http/handlers.go`).
@lazySingleton
class OrganizationsRemoteDatasource with RequestMixin {
  Future<List<dynamic>> listMyOrganizations() {
    return get<List<dynamic>>(path: '/organizations');
  }

  Future<List<dynamic>> listMembers(String organizationId) {
    return get<List<dynamic>>(path: '/organizations/$organizationId/members');
  }
}
