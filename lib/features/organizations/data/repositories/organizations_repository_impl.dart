import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/data/datasources/organizations_remote_datasource.dart';
import 'package:nodorap/features/organizations/domain/domain.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OrganizationsRepository)
class OrganizationsRepositoryImpl
    with NetworkMixin
    implements OrganizationsRepository {
  OrganizationsRepositoryImpl(this._remote);

  final OrganizationsRemoteDatasource _remote;

  @override
  Future<Result<List<OrganizationSummary>, AppFailure>> listMyOrganizations() {
    return ifHasConnection(() async {
      final data = await _remote.listMyOrganizations();
      return data
          .cast<Map<String, dynamic>>()
          .map(
            (org) => OrganizationSummary(
              id: org['id'] as String,
              name: org['name'] as String,
              taxId: org['tax_id'] as String,
            ),
          )
          .toList();
    });
  }
}
