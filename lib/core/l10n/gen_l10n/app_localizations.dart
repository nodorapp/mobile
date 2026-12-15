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
