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

  @override
  String get observationsTitle => 'Observations';

  @override
  String get observationsEmpty => 'No observations yet — tap + to create one';

  @override
  String get observationPendingSync => 'Pending sync';

  @override
  String get observationNoComment => '(no comment)';

  @override
  String get observationCreateTitle => 'New observation';

  @override
  String get observationEditTitle => 'Edit observation';

  @override
  String get observationKindPhotoReport => 'Photo report';

  @override
  String get observationKindFieldNote => 'Field note';

  @override
  String get observationCommentLabel => 'Comment';

  @override
  String get observationClassificationLabel => 'Classification (1-5)';

  @override
  String observationClassificationValue(int level) {
    return 'Classification: $level/5';
  }

  @override
  String get observationSaveButton => 'Save';

  @override
  String get observationHideConfirmTitle => 'Hide observation?';

  @override
  String get observationHideConfirmMessage =>
      'It will no longer show up in the project\'s observation list.';

  @override
  String get observationHideCancel => 'Cancel';

  @override
  String get observationHideConfirm => 'Hide';

  @override
  String get observationMediaTitle => 'Photos';

  @override
  String get observationMediaEmpty => 'No photos yet';

  @override
  String get observationTakePhoto => 'Take photo';

  @override
  String get observationChooseFromGallery => 'Choose from gallery';
}
