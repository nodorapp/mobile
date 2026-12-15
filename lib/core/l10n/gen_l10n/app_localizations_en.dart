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

  @override
  String get projectsTitle => 'Projects';

  @override
  String get projectsEmpty => 'No projects yet — tap + to create one';

  @override
  String get projectPendingSync => 'Pending sync';

  @override
  String get projectCreateTitle => 'New project';

  @override
  String get projectEditTitle => 'Edit project';

  @override
  String get projectNameLabel => 'Name';

  @override
  String get projectNameRequired => 'Name is required';

  @override
  String get projectSaveButton => 'Save';

  @override
  String get projectDeleteConfirmTitle => 'Delete project?';

  @override
  String get projectDeleteConfirmMessage => 'This can\'t be undone.';

  @override
  String get projectDeleteCancel => 'Cancel';

  @override
  String get projectDeleteConfirm => 'Delete';

  @override
  String get projectFinishedBadge => 'Finished';

  @override
  String get projectMembersTitle => 'Members';

  @override
  String get projectMembersEmpty => 'No members yet';

  @override
  String get projectRemoveMemberConfirmTitle => 'Remove member?';

  @override
  String get projectRemoveMemberConfirmMessage =>
      'They\'ll lose access to this project.';
}
