import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/data/datasources/profile_remote_datasource.dart';
import 'package:nodorap/features/organizations/domain/domain.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl with NetworkMixin implements ProfileRepository {
  ProfileRepositoryImpl(this._remote);

  final ProfileRemoteDatasource _remote;

  @override
  Future<Result<UserProfile, AppFailure>> getMyProfile() {
    return ifHasConnection(() async {
      final data = await _remote.getMyProfile();
      return _toProfile(data);
    });
  }

  @override
  Future<Result<UserProfile, AppFailure>> switchActiveOrganization(
    String organizationId,
  ) {
    return ifHasConnection(() async {
      // The backend's PATCH /me still requires display_name, so the rest
      // of the profile is re-sent unchanged — this is a low-frequency
      // action (ADR-0037), so the extra round-trip isn't a real cost.
      final current = await _remote.getMyProfile();
      final updated = await _remote.updateMyProfile(
        displayName: current['display_name'] as String,
        phone: current['phone'] as String,
        avatarUrl: current['avatar_url'] as String,
        currentOrganizationId: organizationId,
      );
      return _toProfile(updated);
    });
  }

  UserProfile _toProfile(Map<String, dynamic> data) {
    final currentOrganizationId = data['current_organization_id'] as String?;
    return UserProfile(
      id: data['id'] as String,
      email: data['email'] as String,
      displayName: data['display_name'] as String,
      phone: data['phone'] as String,
      avatarUrl: data['avatar_url'] as String,
      currentOrganizationId:
          (currentOrganizationId == null || currentOrganizationId.isEmpty)
              ? null
              : currentOrganizationId,
    );
  }
}
