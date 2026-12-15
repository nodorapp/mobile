import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/billing/domain/entities/entities.dart';

/// Entirely REST-only, same as `tickets`. Deliberately missing:
/// `billing.Service.CheckEntitlement` (usage vs. limit, "can this org
/// still do one more X") has no HTTP route at all in
/// `api/internal/billing/http/handlers.go` — only `ListPlans` and
/// `GetSubscription` are exposed, so this app can show a plan's
/// *configured* limits (via [Plan]) but never a live "used N of M"
/// figure. Confirmed by reading every route `Register` wires up; not a
/// mobile-side omission.
abstract class BillingRepository {
  /// `GET /plans` — public pricing, no auth gate on the backend.
  Future<Result<List<Plan>, AppFailure>> listPlans();

  Future<Result<Subscription, AppFailure>> getSubscription(
    String organizationId,
  );

  /// `POST /organizations/{id}/billing/checkout-link` — requires
  /// `billing.manage` server-side (owner-only); returns this backend's
  /// own single-use redeem URL (ADR-0021), not a Stripe URL directly —
  /// the caller opens *this* URL in an embedded browser tab, which then
  /// 302s to the real Stripe Checkout page.
  Future<Result<String, AppFailure>> createCheckoutLink({
    required String organizationId,
    required String planId,
    required String billingCycle,
  });
}
