import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// Talks to the organizations module's `/me` routes
/// (`api/internal/organizations/http/handlers.go`).
@lazySingleton
class ProfileRemoteDatasource with RequestMixin {
  Future<Map<String, dynamic>> getMyProfile() {
    return get<Map<String, dynamic>>(path: '/me');
  }

  Future<Map<String, dynamic>> updateMyProfile({
    required String displayName,
    required String phone,
    required String avatarUrl,
    required String currentOrganizationId,
  }) {
    return patch<Map<String, dynamic>>(
      path: '/me',
      body: {
        'display_name': displayName,
        'phone': phone,
        'avatar_url': avatarUrl,
        'current_organization_id': currentOrganizationId,
      },
    );
  }
}
