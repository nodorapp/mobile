// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helloWorld => 'Hello World';

  @override
  String get loginWelcomeTitle => 'Welcome';

  @override
  String get loginSignInWithGoogle => 'Sign in with Google';

  @override
  String get homeSignedIn => 'Signed in';

  @override
  String homeSignedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get homeSignOut => 'Sign out';

  @override
  String get organizationsTitle => 'Organizations';

  @override
  String get organizationsEmpty => 'You don\'t belong to any organization yet';
}
