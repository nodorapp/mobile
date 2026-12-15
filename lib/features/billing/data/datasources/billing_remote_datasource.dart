import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// Every call the billing module needs (`api/internal/billing/http/
/// handlers.go`) — entirely REST-only, no sync entity type.
@lazySingleton
class BillingRemoteDatasource with RequestMixin {
  Future<List<dynamic>> listPlans() {
    return get<List<dynamic>>(path: '/plans');
  }

  Future<Map<String, dynamic>> getSubscription(String organizationId) {
    return get<Map<String, dynamic>>(
      path: '/organizations/$organizationId/subscription',
    );
  }

  Future<String> createCheckoutLink({
    required String organizationId,
    required String planId,
    required String billingCycle,
  }) async {
    final data = await post<Map<String, dynamic>>(
      path: '/organizations/$organizationId/billing/checkout-link',
      body: {'plan_id': planId, 'billing_cycle': billingCycle},
    );
    return data['checkout_url'] as String;
  }
}
