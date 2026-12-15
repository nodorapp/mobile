// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get helloWorld => 'Hola mundo';

  @override
  String get loginWelcomeTitle => 'Bienvenido';

  @override
  String get loginSignInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get homeSignedIn => 'Sesión iniciada';

  @override
  String homeSignedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get homeSignOut => 'Cerrar sesión';

  @override
  String get organizationsTitle => 'Organizaciones';

  @override
  String get organizationsEmpty =>
      'Todavía no perteneces a ninguna organización';
}
