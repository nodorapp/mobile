// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get helloWorld => 'Olá Mundo';

  @override
  String get loginWelcomeTitle => 'Bem-vindo';

  @override
  String get loginSignInWithGoogle => 'Entrar com o Google';

  @override
  String get homeSignedIn => 'Sessão iniciada';

  @override
  String homeSignedInAs(String email) {
    return 'Sessão iniciada como $email';
  }

  @override
  String get homeSignOut => 'Sair';

  @override
  String get organizationsTitle => 'Organizações';

  @override
  String get organizationsEmpty =>
      'Você ainda não pertence a nenhuma organização';
}
