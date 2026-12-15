import 'package:firebase_core/firebase_core.dart';

import 'firebase_options_production.dart' as production;
import 'firebase_options_development.dart' as development;

/// Picks the FlutterFire-CLI-generated [FirebaseOptions] for [environment].
///
/// Only `production` has a generated options file so far (project
/// `nodorap-a1b67`, see `firebase.json` and SETUP.md §4). `development`
/// and `staging` each need their own `flutterfire configure` run first —
/// which also registers the matching Android app so Gradle's
/// `google-services` plugin has a `google-services.json` to read for
/// those build variants — before a case can be added here.
class FirebaseEnvironmentOptions {
  const FirebaseEnvironmentOptions._();

  static FirebaseOptions forEnvironment(String environment) {
    switch (environment) {
      case 'production':
        return production.DefaultFirebaseOptions.currentPlatform;
      case 'development':
        return development.DefaultFirebaseOptions.currentPlatform; 
      case 'staging':
      default:
        throw UnsupportedError(
          'No Firebase config for the "$environment" flavor yet. Run '
          '`flutterfire configure` for it (see SETUP.md §4), which '
          'generates lib/core/firebase/firebase_options_$environment.dart '
          'and android/app/src/$environment/google-services.json — then '
          'wire the new file in here.',
        );
    }
  }
}
