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
  String get homeAppearance => 'Appearance';

  @override
  String get homeDarkMode => 'Dark mode';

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
  String projectOpenObservationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open observations',
      one: '1 open observation',
      zero: 'No open observations',
    );
    return '$_temp0';
  }

  @override
  String projectActiveChecklistsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending checklists',
      one: '1 pending checklist',
      zero: 'No pending checklists',
    );
    return '$_temp0';
  }

  @override
  String get projectInfoTitle => 'Project info';

  @override
  String get projectInvestmentLabel => 'Investment';

  @override
  String get projectSurfaceAreaLabel => 'Surface area';

  @override
  String get projectAddressLabel => 'Address';

  @override
  String get projectLocationLabel => 'Location';

  @override
  String get projectLocationNotConfirmed => 'Not yet confirmed';

  @override
  String projectLocationConfirmedAt(String date) {
    return 'Confirmed $date';
  }

  @override
  String get projectConfirmLocationButton => 'Confirm location';

  @override
  String get projectLocationPermissionDenied => 'Location permission denied';

  @override
  String get projectLocationPermissionDeniedForever =>
      'Location permission permanently denied — enable it in Settings';

  @override
  String get projectLocationServiceDisabled =>
      'Turn on location services to confirm this project\'s location';

  @override
  String get projectLocationConfirmedSnackbar => 'Location confirmed';

  @override
  String get projectLogProgressButton => 'Log progress';

  @override
  String get projectLogProgressTitle => 'Log progress';

  @override
  String get projectLogProgressPercentLabel => 'Progress (%)';

  @override
  String get projectLogProgressSnackbar => 'Progress logged';

  @override
  String projectProgressCardLabel(int percent) {
    return '$percent% complete';
  }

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

  @override
  String get checklistsTitle => 'Checklists';

  @override
  String get checklistsEmpty => 'No checklists yet — tap + to create one';

  @override
  String get checklistPendingSync => 'Pending sync';

  @override
  String get checklistPendingSyncItems =>
      'This checklist\'s items will appear once it finishes syncing';

  @override
  String get checklistNoLocation => '(no location)';

  @override
  String get checklistFinishedBadge => 'Finished';

  @override
  String get checklistTemplatePickerTitle => 'Choose a template';

  @override
  String get checklistTemplatesEmpty =>
      'No templates available for this organization';

  @override
  String get checklistLocationLabel => 'Location (optional)';

  @override
  String get checklistCreateCancel => 'Cancel';

  @override
  String get checklistCreateConfirm => 'Create';

  @override
  String get checklistFinishConfirmTitle => 'Finish checklist?';

  @override
  String get checklistFinishConfirmMessage =>
      'Its items can no longer be edited afterward.';

  @override
  String get checklistFinishCancel => 'Cancel';

  @override
  String get checklistFinishConfirm => 'Finish';

  @override
  String get checklistItemPass => 'Pass';

  @override
  String get checklistItemFail => 'Fail';

  @override
  String get checklistItemCommentDialogTitle => 'Comment';

  @override
  String get checklistItemCommentSave => 'Save';

  @override
  String get checklistViewPlans => 'View plans';

  @override
  String get minutesTitle => 'Minutes';

  @override
  String get minutesEmpty => 'No minutes yet — tap + to create one';

  @override
  String get minutePendingSync => 'Pending sync';

  @override
  String get minuteFinishedBadge => 'Finished';

  @override
  String get minuteProjectNotSynced =>
      'This project needs to finish syncing before you can create a minute';

  @override
  String get minuteNoLocalDetail =>
      'This minute\'s points and participants aren\'t available on this device';

  @override
  String get minuteCreateTitle => 'New minute';

  @override
  String get minuteTopicLabel => 'Topic';

  @override
  String get minutePointsLabel => 'Points';

  @override
  String get minutePointLabel => 'Point';

  @override
  String get minuteConclusionLabel => 'Conclusion (optional)';

  @override
  String get minuteAddPoint => 'Add point';

  @override
  String get minuteParticipantsLabel => 'Participants';

  @override
  String get minuteSaveButton => 'Save';

  @override
  String get minuteSignButton => 'Sign';

  @override
  String get minuteFinishConfirmTitle => 'Finish minute?';

  @override
  String get minuteFinishConfirmMessage =>
      'It can no longer be edited, signed, or re-opened afterward.';

  @override
  String get minuteFinishCancel => 'Cancel';

  @override
  String get minuteFinishConfirm => 'Finish';

  @override
  String get documentsTitle => 'Documents';

  @override
  String get documentsEmpty => 'No documents yet — tap + to add one';

  @override
  String get documentPendingSync => 'Pending sync';

  @override
  String get documentUploadPending => 'Uploading…';

  @override
  String get documentUploaded => 'Uploaded';

  @override
  String get documentCreateTitle => 'New document';

  @override
  String get documentPickFile => 'Choose a file';

  @override
  String get documentTitleLabel => 'Title';

  @override
  String get documentCategoryLabel => 'Category';

  @override
  String get documentCategoryGeneral => 'General';

  @override
  String get documentCategoryLegal => 'Legal';

  @override
  String get documentCategoryTechnical => 'Technical';

  @override
  String get documentCategoryAdministrative => 'Administrative';

  @override
  String get documentCategoryOther => 'Other';

  @override
  String get documentSaveButton => 'Save';

  @override
  String get ticketsTitle => 'Support tickets';

  @override
  String get ticketsEmpty => 'No tickets yet — tap + to open one';

  @override
  String get ticketClosedBadge => 'Closed';

  @override
  String get ticketCreateTitle => 'New ticket';

  @override
  String get ticketTitleLabel => 'Title';

  @override
  String get ticketCreateCancel => 'Cancel';

  @override
  String get ticketCreateConfirm => 'Create';

  @override
  String get ticketMessagesEmpty => 'No messages yet';

  @override
  String get ticketMessageHint => 'Write a message…';

  @override
  String get ticketTakePhoto => 'Take photo';

  @override
  String get ticketChooseFromGallery => 'Choose from gallery';

  @override
  String ticketAttachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attachments',
      one: '1 attachment',
    );
    return '$_temp0';
  }

  @override
  String get ticketCloseConfirmTitle => 'Close ticket?';

  @override
  String get ticketCloseConfirmMessage =>
      'You won\'t be able to send new messages on it afterward.';

  @override
  String get ticketCloseCancel => 'Cancel';

  @override
  String get ticketCloseConfirm => 'Close';

  @override
  String get billingTitle => 'Billing';

  @override
  String get billingCurrentPlanTitle => 'Current plan';

  @override
  String get billingCancelAtPeriodEnd => 'Cancels at period end';

  @override
  String billingLimitsSummary(
      String projects, String users, String storage, String photos) {
    return 'Projects: $projects · Users: $users · Storage: $storage GB · Photos: $photos';
  }

  @override
  String get billingLimitUnlimited => 'Unlimited';

  @override
  String get billingPlansTitle => 'Plans';

  @override
  String get billingUpgradeButton => 'Upgrade';

  @override
  String get billingChooseCycleTitle => 'Choose a billing cycle';

  @override
  String billingMonthlyOption(String price) {
    return 'Monthly ($price/mo)';
  }

  @override
  String billingAnnualOption(String price) {
    return 'Annual ($price/yr)';
  }

  @override
  String get routeNotFoundTitle => 'Page not found';

  @override
  String get routeNotFoundMessage => '404 – route not found';
}
