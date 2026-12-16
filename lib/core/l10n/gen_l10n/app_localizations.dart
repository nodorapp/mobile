import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt')
  ];

  /// The ubiquitous hello world example
  ///
  /// In en, this message translates to:
  /// **'Hello World'**
  String get helloWorld;

  /// Headline on the login screen
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get loginWelcomeTitle;

  /// Label on the Google sign-in button
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get loginSignInWithGoogle;

  /// Shown on the home screen when the signed-in user has no email to display
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get homeSignedIn;

  /// Shown on the home screen with the signed-in user's email
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String homeSignedInAs(String email);

  /// Label on the sign-out button
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get homeSignOut;

  /// Section label above the dark mode switch on the home screen
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get homeAppearance;

  /// Label on the home screen's dark mode switch row
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get homeDarkMode;

  /// Title of the organizations list/switcher screen, and the tooltip on the button that opens it
  ///
  /// In en, this message translates to:
  /// **'Organizations'**
  String get organizationsTitle;

  /// Shown on the organizations screen when the user's membership list is empty
  ///
  /// In en, this message translates to:
  /// **'You don\'t belong to any organization yet'**
  String get organizationsEmpty;

  /// Title of the projects list screen, and the button on the home screen that opens it
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projectsTitle;

  /// Shown on the projects screen when the organization has no projects
  ///
  /// In en, this message translates to:
  /// **'No projects yet — tap + to create one'**
  String get projectsEmpty;

  /// Shown on a project that was created offline and hasn't reached the server yet
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get projectPendingSync;

  /// Title of the project creation form
  ///
  /// In en, this message translates to:
  /// **'New project'**
  String get projectCreateTitle;

  /// Title of the project edit form, and the tooltip on its edit button
  ///
  /// In en, this message translates to:
  /// **'Edit project'**
  String get projectEditTitle;

  /// Label on the project name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get projectNameLabel;

  /// Validation message when the project name field is left empty
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get projectNameRequired;

  /// Label on the project form's submit button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get projectSaveButton;

  /// Title of the delete-project confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete project?'**
  String get projectDeleteConfirmTitle;

  /// Body of the delete-project confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone.'**
  String get projectDeleteConfirmMessage;

  /// Cancel button on a confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get projectDeleteCancel;

  /// Confirm button on the delete-project dialog, and the tooltip on the project's delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get projectDeleteConfirm;

  /// Shown on a project that has been marked finished
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get projectFinishedBadge;

  /// Count of a project's still-open observations, shown on its card and detail info sheet
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No open observations} one{1 open observation} other{{count} open observations}}'**
  String projectOpenObservationsCount(int count);

  /// Count of a project's current, unfinished checklists, shown on its card and detail info sheet
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No pending checklists} one{1 pending checklist} other{{count} pending checklists}}'**
  String projectActiveChecklistsCount(int count);

  /// Title of the bottom sheet showing a project's status, address, investment, surface area, and actions
  ///
  /// In en, this message translates to:
  /// **'Project info'**
  String get projectInfoTitle;

  /// Label for a project's investment amount
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get projectInvestmentLabel;

  /// Label for a project's surface area
  ///
  /// In en, this message translates to:
  /// **'Surface area'**
  String get projectSurfaceAreaLabel;

  /// Label for a project's address
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get projectAddressLabel;

  /// Label for a project's GPS-confirmed location, in the info sheet
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get projectLocationLabel;

  /// Shown instead of a confirmed-location date when a project's location has never been confirmed
  ///
  /// In en, this message translates to:
  /// **'Not yet confirmed'**
  String get projectLocationNotConfirmed;

  /// Shown with a project's location, once a field crew member has confirmed it from their device
  ///
  /// In en, this message translates to:
  /// **'Confirmed {date}'**
  String projectLocationConfirmedAt(String date);

  /// Button that captures the device's current GPS position and confirms it as the project's location
  ///
  /// In en, this message translates to:
  /// **'Confirm location'**
  String get projectConfirmLocationButton;

  /// Shown when the user denies the location permission prompt
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get projectLocationPermissionDenied;

  /// Shown when the location permission was permanently denied and can only be changed from the OS settings
  ///
  /// In en, this message translates to:
  /// **'Location permission permanently denied — enable it in Settings'**
  String get projectLocationPermissionDeniedForever;

  /// Shown when the device's location services are off
  ///
  /// In en, this message translates to:
  /// **'Turn on location services to confirm this project\'s location'**
  String get projectLocationServiceDisabled;

  /// Snackbar shown right after a location confirmation succeeds
  ///
  /// In en, this message translates to:
  /// **'Location confirmed'**
  String get projectLocationConfirmedSnackbar;

  /// Button in the project info sheet that opens the log-progress dialog
  ///
  /// In en, this message translates to:
  /// **'Log progress'**
  String get projectLogProgressButton;

  /// Title of the log-progress dialog
  ///
  /// In en, this message translates to:
  /// **'Log progress'**
  String get projectLogProgressTitle;

  /// Label for the percent input in the log-progress dialog
  ///
  /// In en, this message translates to:
  /// **'Progress (%)'**
  String get projectLogProgressPercentLabel;

  /// Snackbar shown right after logging a progress snapshot succeeds
  ///
  /// In en, this message translates to:
  /// **'Progress logged'**
  String get projectLogProgressSnackbar;

  /// Project card's progress indicator, from its latest logged snapshot
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String projectProgressCardLabel(int percent);

  /// Title of the project members screen, and the button that opens it
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get projectMembersTitle;

  /// Shown on the project members screen when the list is empty
  ///
  /// In en, this message translates to:
  /// **'No members yet'**
  String get projectMembersEmpty;

  /// Title of the remove-member confirmation dialog, and the tooltip on a member's remove button
  ///
  /// In en, this message translates to:
  /// **'Remove member?'**
  String get projectRemoveMemberConfirmTitle;

  /// Body of the remove-member confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'They\'ll lose access to this project.'**
  String get projectRemoveMemberConfirmMessage;

  /// Title of the observations list screen, and the button on the project detail screen that opens it
  ///
  /// In en, this message translates to:
  /// **'Observations'**
  String get observationsTitle;

  /// Shown on the observations screen when the project has no observations
  ///
  /// In en, this message translates to:
  /// **'No observations yet — tap + to create one'**
  String get observationsEmpty;

  /// Shown on an observation that was created offline and hasn't reached the server yet
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get observationPendingSync;

  /// Shown in the observations list in place of an empty comment
  ///
  /// In en, this message translates to:
  /// **'(no comment)'**
  String get observationNoComment;

  /// Title of the observation creation form
  ///
  /// In en, this message translates to:
  /// **'New observation'**
  String get observationCreateTitle;

  /// Title of the observation edit form, and the tooltip on its edit button
  ///
  /// In en, this message translates to:
  /// **'Edit observation'**
  String get observationEditTitle;

  /// Label for the photo_report observation kind
  ///
  /// In en, this message translates to:
  /// **'Photo report'**
  String get observationKindPhotoReport;

  /// Label for the field_note observation kind
  ///
  /// In en, this message translates to:
  /// **'Field note'**
  String get observationKindFieldNote;

  /// Label on the observation comment field
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get observationCommentLabel;

  /// Label above the observation classification selector
  ///
  /// In en, this message translates to:
  /// **'Classification (1-5)'**
  String get observationClassificationLabel;

  /// Shown on the observation detail screen when it has a classification
  ///
  /// In en, this message translates to:
  /// **'Classification: {level}/5'**
  String observationClassificationValue(int level);

  /// Label on the observation form's submit button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get observationSaveButton;

  /// Title of the hide-observation confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Hide observation?'**
  String get observationHideConfirmTitle;

  /// Body of the hide-observation confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'It will no longer show up in the project\'s observation list.'**
  String get observationHideConfirmMessage;

  /// Cancel button on the hide-observation dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get observationHideCancel;

  /// Confirm button on the hide-observation dialog, and the tooltip on the observation's hide button
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get observationHideConfirm;

  /// Title of the observation media screen, and the button that opens it
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get observationMediaTitle;

  /// Shown on the observation media screen when the list is empty
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get observationMediaEmpty;

  /// Option to open the camera when attaching a photo
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get observationTakePhoto;

  /// Option to pick an existing photo when attaching one
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get observationChooseFromGallery;

  /// Title of the checklists list screen, and the button on the project detail screen that opens it
  ///
  /// In en, this message translates to:
  /// **'Checklists'**
  String get checklistsTitle;

  /// Shown on the checklists screen when the project has no checklists
  ///
  /// In en, this message translates to:
  /// **'No checklists yet — tap + to create one'**
  String get checklistsEmpty;

  /// Shown on a checklist that was created offline and hasn't reached the server yet
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get checklistPendingSync;

  /// Shown on the checklist detail screen while its items haven't been seeded yet
  ///
  /// In en, this message translates to:
  /// **'This checklist\'s items will appear once it finishes syncing'**
  String get checklistPendingSyncItems;

  /// Shown in place of an empty checklist location
  ///
  /// In en, this message translates to:
  /// **'(no location)'**
  String get checklistNoLocation;

  /// Shown on a checklist that has been finished
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get checklistFinishedBadge;

  /// Title of the checklist template picker screen
  ///
  /// In en, this message translates to:
  /// **'Choose a template'**
  String get checklistTemplatePickerTitle;

  /// Shown on the template picker when the list is empty
  ///
  /// In en, this message translates to:
  /// **'No templates available for this organization'**
  String get checklistTemplatesEmpty;

  /// Label on the optional location field when creating a checklist
  ///
  /// In en, this message translates to:
  /// **'Location (optional)'**
  String get checklistLocationLabel;

  /// Cancel button on the create-checklist location dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get checklistCreateCancel;

  /// Confirm button on the create-checklist location dialog
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get checklistCreateConfirm;

  /// Title of the finish-checklist confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Finish checklist?'**
  String get checklistFinishConfirmTitle;

  /// Body of the finish-checklist confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Its items can no longer be edited afterward.'**
  String get checklistFinishConfirmMessage;

  /// Cancel button on the finish-checklist dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get checklistFinishCancel;

  /// Confirm button on the finish-checklist dialog, and the button that opens it
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get checklistFinishConfirm;

  /// Label on a checklist item's pass option
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get checklistItemPass;

  /// Label on a checklist item's fail option
  ///
  /// In en, this message translates to:
  /// **'Fail'**
  String get checklistItemFail;

  /// Title of the dialog used to edit a checklist item's comment
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get checklistItemCommentDialogTitle;

  /// Save button on the checklist item comment dialog
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get checklistItemCommentSave;

  /// Button shown when a checklist failed to sync because its template needs purchasing — opens Billing
  ///
  /// In en, this message translates to:
  /// **'View plans'**
  String get checklistViewPlans;

  /// Title of the minutes list screen, and the button on the project detail screen that opens it
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutesTitle;

  /// Shown on the minutes screen when the project has no minutes
  ///
  /// In en, this message translates to:
  /// **'No minutes yet — tap + to create one'**
  String get minutesEmpty;

  /// Shown on a minute that was created offline and hasn't reached the server yet
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get minutePendingSync;

  /// Shown on a minute that has been finished
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get minuteFinishedBadge;

  /// Shown when tapping create on a project that hasn't synced yet
  ///
  /// In en, this message translates to:
  /// **'This project needs to finish syncing before you can create a minute'**
  String get minuteProjectNotSynced;

  /// Shown on the minute detail screen for a minute created on another device
  ///
  /// In en, this message translates to:
  /// **'This minute\'s points and participants aren\'t available on this device'**
  String get minuteNoLocalDetail;

  /// Title of the minute creation form
  ///
  /// In en, this message translates to:
  /// **'New minute'**
  String get minuteCreateTitle;

  /// Label on the minute topic field
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get minuteTopicLabel;

  /// Label above the list of minute points
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get minutePointsLabel;

  /// Label on a single point's text field
  ///
  /// In en, this message translates to:
  /// **'Point'**
  String get minutePointLabel;

  /// Label on a single point's conclusion field
  ///
  /// In en, this message translates to:
  /// **'Conclusion (optional)'**
  String get minuteConclusionLabel;

  /// Button that adds another point row to the minute form
  ///
  /// In en, this message translates to:
  /// **'Add point'**
  String get minuteAddPoint;

  /// Label above the minute's participant list/picker
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get minuteParticipantsLabel;

  /// Label on the minute form's submit button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get minuteSaveButton;

  /// Button that signs the minute as the current user
  ///
  /// In en, this message translates to:
  /// **'Sign'**
  String get minuteSignButton;

  /// Title of the finish-minute confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Finish minute?'**
  String get minuteFinishConfirmTitle;

  /// Body of the finish-minute confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'It can no longer be edited, signed, or re-opened afterward.'**
  String get minuteFinishConfirmMessage;

  /// Cancel button on the finish-minute dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get minuteFinishCancel;

  /// Confirm button on the finish-minute dialog, and the button that opens it
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get minuteFinishConfirm;

  /// Title of the documents list screen, and the button on the project detail screen that opens it
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documentsTitle;

  /// Shown on the documents screen when the project has no documents
  ///
  /// In en, this message translates to:
  /// **'No documents yet — tap + to add one'**
  String get documentsEmpty;

  /// Shown on a document that was created offline and hasn't reached the server yet
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get documentPendingSync;

  /// Shown on a synced document whose file hasn't finished uploading yet
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get documentUploadPending;

  /// Shown on a document whose file has finished uploading
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get documentUploaded;

  /// Title of the document creation form
  ///
  /// In en, this message translates to:
  /// **'New document'**
  String get documentCreateTitle;

  /// Button that opens the file picker
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get documentPickFile;

  /// Label on the document title field
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get documentTitleLabel;

  /// Label on the document category dropdown
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get documentCategoryLabel;

  /// The 'general' document category
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get documentCategoryGeneral;

  /// The 'legal' document category
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get documentCategoryLegal;

  /// The 'technical' document category
  ///
  /// In en, this message translates to:
  /// **'Technical'**
  String get documentCategoryTechnical;

  /// The 'administrative' document category
  ///
  /// In en, this message translates to:
  /// **'Administrative'**
  String get documentCategoryAdministrative;

  /// The 'other' document category
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get documentCategoryOther;

  /// Label on the document form's submit button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get documentSaveButton;

  /// Title of the tickets list screen, and the button on the home screen that opens it
  ///
  /// In en, this message translates to:
  /// **'Support tickets'**
  String get ticketsTitle;

  /// Shown on the tickets screen when the organization has no tickets
  ///
  /// In en, this message translates to:
  /// **'No tickets yet — tap + to open one'**
  String get ticketsEmpty;

  /// Shown next to a closed ticket in the list
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get ticketClosedBadge;

  /// Title of the ticket creation dialog
  ///
  /// In en, this message translates to:
  /// **'New ticket'**
  String get ticketCreateTitle;

  /// Label on the ticket title field
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get ticketTitleLabel;

  /// Cancel button on the ticket creation dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ticketCreateCancel;

  /// Confirm button on the ticket creation dialog
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get ticketCreateConfirm;

  /// Shown on the ticket detail screen when the thread has no messages
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get ticketMessagesEmpty;

  /// Hint text on the ticket message composer
  ///
  /// In en, this message translates to:
  /// **'Write a message…'**
  String get ticketMessageHint;

  /// Option to take a photo to attach to a ticket message
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get ticketTakePhoto;

  /// Option to pick a gallery photo to attach to a ticket message
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get ticketChooseFromGallery;

  /// Count of attachments on a ticket message
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {1 attachment} other {{count} attachments}}'**
  String ticketAttachmentsCount(int count);

  /// Title of the close-ticket confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Close ticket?'**
  String get ticketCloseConfirmTitle;

  /// Body of the close-ticket confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'You won\'t be able to send new messages on it afterward.'**
  String get ticketCloseConfirmMessage;

  /// Cancel button on the close-ticket dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ticketCloseCancel;

  /// Confirm button on the close-ticket dialog, and the button that opens it
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get ticketCloseConfirm;

  /// Title of the billing screen, and the button on the home screen that opens it
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get billingTitle;

  /// Heading above the organization's current plan/subscription status
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get billingCurrentPlanTitle;

  /// Shown when the subscription is set to cancel at the end of its current period
  ///
  /// In en, this message translates to:
  /// **'Cancels at period end'**
  String get billingCancelAtPeriodEnd;

  /// Summary of the current plan's configured limits
  ///
  /// In en, this message translates to:
  /// **'Projects: {projects} · Users: {users} · Storage: {storage} GB · Photos: {photos}'**
  String billingLimitsSummary(
      String projects, String users, String storage, String photos);

  /// Shown for a plan limit that has no cap
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get billingLimitUnlimited;

  /// Heading above the list of available plans
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get billingPlansTitle;

  /// Button that starts the upgrade/checkout flow for a plan
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get billingUpgradeButton;

  /// Title of the dialog that picks monthly vs. annual billing before checkout
  ///
  /// In en, this message translates to:
  /// **'Choose a billing cycle'**
  String get billingChooseCycleTitle;

  /// Monthly billing cycle option, with its price
  ///
  /// In en, this message translates to:
  /// **'Monthly ({price}/mo)'**
  String billingMonthlyOption(String price);

  /// Annual billing cycle option, with its price
  ///
  /// In en, this message translates to:
  /// **'Annual ({price}/yr)'**
  String billingAnnualOption(String price);

  /// AppBar title on the 404/unknown-route screen
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get routeNotFoundTitle;

  /// Fallback body text on the 404/unknown-route screen when there's no more specific error
  ///
  /// In en, this message translates to:
  /// **'404 – route not found'**
  String get routeNotFoundMessage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
