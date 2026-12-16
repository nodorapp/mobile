/// Sentry DSN for project `mobile` in the `bank-master` org (a placeholder
/// org/project name until Nodora has its own; see the API's equivalent in
/// internal/platform/config). Shared across all three flavors — events are
/// told apart by the `environment` tag set from the same `environment`
/// string `main_*.dart` already passes to `run()`.
const sentryDsn =
    'https://a48d1fddc77f104b179137451bca2f87@o4511463540391936.ingest.de.sentry.io/4512608760365136';
