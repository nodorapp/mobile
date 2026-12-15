import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/billing/data/datasources/billing_remote_datasource.dart';
import 'package:nodorap/features/billing/domain/domain.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: BillingRepository)
class BillingRepositoryImpl with NetworkMixin implements BillingRepository {
  BillingRepositoryImpl(this._remote);

  final BillingRemoteDatasource _remote;

  @override
  Future<Result<List<Plan>, AppFailure>> listPlans() {
    return ifHasConnection(() async {
      final data = await _remote.listPlans();
      return data.cast<Map<String, dynamic>>().map(_toPlan).toList();
    });
  }

  @override
  Future<Result<Subscription, AppFailure>> getSubscription(
    String organizationId,
  ) {
    return ifHasConnection(() async {
      final data = await _remote.getSubscription(organizationId);
      return Subscription(
        id: data['id'] as String,
        organizationId: data['organization_id'] as String,
        planId: data['plan_id'] as String,
        status: data['status'] as String,
        cancelAtPeriodEnd: data['cancel_at_period_end'] as bool,
      );
    });
  }

  @override
  Future<Result<String, AppFailure>> createCheckoutLink({
    required String organizationId,
    required String planId,
    required String billingCycle,
  }) {
    return ifHasConnection(() {
      return _remote.createCheckoutLink(
        organizationId: organizationId,
        planId: planId,
        billingCycle: billingCycle,
      );
    });
  }

  Plan _toPlan(Map<String, dynamic> raw) {
    return Plan(
      id: raw['id'] as String,
      slug: raw['slug'] as String,
      name: raw['name'] as String,
      monthlyPriceCents: raw['monthly_price_cents'] as int,
      annualPriceCents: raw['annual_price_cents'] as int?,
      projectsLimit: raw['projects_limit'] as int?,
      usersLimit: raw['users_limit'] as int?,
      storageLimitGb: raw['storage_limit_gb'] as int?,
      photoLimit: raw['photo_limit'] as int?,
    );
  }
}
