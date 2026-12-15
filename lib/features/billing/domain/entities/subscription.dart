import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription.freezed.dart';

/// Subscription statuses, matching `subscriptions.status`'s CHECK
/// constraint (`api/internal/billing/domain.go`).
abstract final class SubscriptionStatuses {
  static const trialing = 'trialing';
  static const active = 'active';
  static const pastDue = 'past_due';
  static const canceled = 'canceled';
  static const incomplete = 'incomplete';
}

/// Mirrors `subscriptionResponse`. There's no mobile-visible usage/
/// entitlements endpoint (see [BillingRepository]'s doc) — this is
/// purely "which plan, what state", not "how much of it is used".
@freezed
abstract class Subscription with _$Subscription {
  const factory Subscription({
    required String id,
    required String organizationId,
    required String planId,
    required String status,
    required bool cancelAtPeriodEnd,
  }) = _Subscription;
}
