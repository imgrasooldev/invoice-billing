import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('nl'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TradeBill'**
  String get appTitle;

  /// No description provided for @navNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get navNotes;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @notesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesTitle;

  /// No description provided for @notesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get notesSearchHint;

  /// No description provided for @notesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notes yet'**
  String get notesEmptyTitle;

  /// No description provided for @notesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your notes stay on this device and work without internet.'**
  String get notesEmptyMessage;

  /// No description provided for @notesNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches your search'**
  String get notesNoResults;

  /// No description provided for @noteNew.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get noteNew;

  /// No description provided for @noteEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get noteEdit;

  /// No description provided for @noteUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get noteUntitled;

  /// No description provided for @noteTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get noteTitleLabel;

  /// No description provided for @noteBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Write something…'**
  String get noteBodyLabel;

  /// No description provided for @noteSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get noteSaved;

  /// No description provided for @noteDeleted.
  ///
  /// In en, this message translates to:
  /// **'Note deleted'**
  String get noteDeleted;

  /// No description provided for @noteDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this note?'**
  String get noteDeleteTitle;

  /// No description provided for @noteDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get noteDeleteMessage;

  /// No description provided for @noteTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Please give the note a title'**
  String get noteTitleRequired;

  /// No description provided for @noteTitleTooLong.
  ///
  /// In en, this message translates to:
  /// **'Keep the title under {max} characters'**
  String noteTitleTooLong(int max);

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// No description provided for @actionRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get actionRefresh;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Check your connection.'**
  String get errorOffline;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server is taking too long. Try again shortly.'**
  String get errorTimeout;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Try again shortly.'**
  String get errorServer;

  /// No description provided for @errorSession.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get errorSession;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This item no longer exists.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'This was changed on another device. Refresh and try again.'**
  String get errorConflict;

  /// No description provided for @errorStorage.
  ///
  /// In en, this message translates to:
  /// **'Could not save on this device. Is storage full?'**
  String get errorStorage;

  /// No description provided for @errorValidation.
  ///
  /// In en, this message translates to:
  /// **'Please check the highlighted fields.'**
  String get errorValidation;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @settingsData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsData;

  /// No description provided for @dataModeOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline — data stays on this device'**
  String get dataModeOffline;

  /// No description provided for @dataModeOnline.
  ///
  /// In en, this message translates to:
  /// **'Online — data lives on the server'**
  String get dataModeOnline;

  /// No description provided for @dataModeHybrid.
  ///
  /// In en, this message translates to:
  /// **'Hybrid — works offline, syncs when online'**
  String get dataModeHybrid;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncNever;

  /// No description provided for @syncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncInProgress;

  /// No description provided for @syncLastAt.
  ///
  /// In en, this message translates to:
  /// **'Last synced {time}'**
  String syncLastAt(DateTime time);

  /// No description provided for @syncPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{All changes synced} =1{1 change waiting} other{{count} changes waiting}}'**
  String syncPending(int count);

  /// No description provided for @offlineBannerOnline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Some actions need a connection.'**
  String get offlineBannerOnline;

  /// No description provided for @offlineBannerHybrid.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Changes are saved and will sync later.'**
  String get offlineBannerHybrid;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackup;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @loginEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmail;

  /// No description provided for @loginEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get loginEmailInvalid;

  /// No description provided for @loginPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordRequired;

  /// No description provided for @loginSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSubmit;

  /// No description provided for @loginWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get loginWrongCredentials;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// No description provided for @signOutMessage.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to use the app.'**
  String get signOutMessage;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Fast and simple'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Body.
  ///
  /// In en, this message translates to:
  /// **'Everything you need, one tap away.'**
  String get onboarding1Body;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Works without internet'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Body.
  ///
  /// In en, this message translates to:
  /// **'Keep working offline. Your data is saved on the device.'**
  String get onboarding2Body;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Yours and private'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Body.
  ///
  /// In en, this message translates to:
  /// **'Your data stays safe and under your control.'**
  String get onboarding3Body;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @backupExport.
  ///
  /// In en, this message translates to:
  /// **'Back up to a file'**
  String get backupExport;

  /// No description provided for @backupExportHint.
  ///
  /// In en, this message translates to:
  /// **'Save all your data and keep the file somewhere safe.'**
  String get backupExportHint;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore from a file'**
  String get backupRestore;

  /// No description provided for @backupRestoreHint.
  ///
  /// In en, this message translates to:
  /// **'Replace the data on this device with a backup.'**
  String get backupRestoreHint;

  /// No description provided for @backupRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace all data?'**
  String get backupRestoreTitle;

  /// No description provided for @backupRestoreMessage.
  ///
  /// In en, this message translates to:
  /// **'Everything on this device will be replaced by the backup. This cannot be undone.'**
  String get backupRestoreMessage;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored {rows} records'**
  String backupRestored(int rows);

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'This version is no longer supported. Please update to continue.'**
  String get updateRequiredMessage;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateNow;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'A new version is available'**
  String get updateAvailable;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @settingsSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSecurity;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @appLockSwitch.
  ///
  /// In en, this message translates to:
  /// **'Lock with fingerprint or face'**
  String get appLockSwitch;

  /// No description provided for @appLockHint.
  ///
  /// In en, this message translates to:
  /// **'Ask to unlock when the app opens or returns after 30 seconds.'**
  String get appLockHint;

  /// No description provided for @appLockUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This device has no fingerprint, face or PIN lock.'**
  String get appLockUnavailable;

  /// No description provided for @appLockTitle.
  ///
  /// In en, this message translates to:
  /// **'App locked'**
  String get appLockTitle;

  /// No description provided for @appLockUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get appLockUnlock;

  /// No description provided for @appLockReason.
  ///
  /// In en, this message translates to:
  /// **'Unlock to continue'**
  String get appLockReason;

  /// No description provided for @notificationsAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get notificationsAllow;

  /// No description provided for @notificationsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications are on'**
  String get notificationsAllowed;

  /// No description provided for @notificationsDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off. You can turn them on in system settings.'**
  String get notificationsDenied;

  /// No description provided for @notificationsTest.
  ///
  /// In en, this message translates to:
  /// **'Send a test reminder'**
  String get notificationsTest;

  /// No description provided for @notificationsTestHint.
  ///
  /// In en, this message translates to:
  /// **'Arrives in 5 seconds, even if you close the app.'**
  String get notificationsTestHint;

  /// No description provided for @notificationsTestScheduled.
  ///
  /// In en, this message translates to:
  /// **'Reminder set for 5 seconds from now'**
  String get notificationsTestScheduled;

  /// No description provided for @notificationsTestTitle.
  ///
  /// In en, this message translates to:
  /// **'It works!'**
  String get notificationsTestTitle;

  /// No description provided for @notificationsTestBody.
  ///
  /// In en, this message translates to:
  /// **'Tap to open Settings.'**
  String get notificationsTestBody;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Your account and its data will be removed from the server and this device. This cannot be undone.'**
  String get deleteAccountMessage;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @privacyAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Share usage statistics'**
  String get privacyAnalytics;

  /// No description provided for @privacyAnalyticsHint.
  ///
  /// In en, this message translates to:
  /// **'Anonymous screens and actions, to improve the app.'**
  String get privacyAnalyticsHint;

  /// No description provided for @privacyCrashReports.
  ///
  /// In en, this message translates to:
  /// **'Send crash reports'**
  String get privacyCrashReports;

  /// No description provided for @privacyCrashReportsHint.
  ///
  /// In en, this message translates to:
  /// **'Technical details when something breaks. No personal data.'**
  String get privacyCrashReportsHint;

  /// No description provided for @aboutPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get aboutPrivacyPolicy;

  /// No description provided for @aboutTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get aboutTerms;

  /// No description provided for @aboutLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get aboutLicenses;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// No description provided for @reviewSection.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get reviewSection;

  /// No description provided for @reviewRateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate this app'**
  String get reviewRateApp;

  /// No description provided for @reviewRateAppHint.
  ///
  /// In en, this message translates to:
  /// **'A review helps others find the app'**
  String get reviewRateAppHint;

  /// No description provided for @notificationsWhy.
  ///
  /// In en, this message translates to:
  /// **'We use notifications only for reminders you set yourself. You can turn them off any time.'**
  String get notificationsWhy;

  /// No description provided for @permissionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get permissionContinue;

  /// No description provided for @permissionNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get permissionNotNow;

  /// No description provided for @permissionBlocked.
  ///
  /// In en, this message translates to:
  /// **'This permission is turned off. You can allow it in the system settings for this app.'**
  String get permissionBlocked;

  /// No description provided for @permissionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get permissionOpenSettings;

  /// No description provided for @debugMenu.
  ///
  /// In en, this message translates to:
  /// **'Developer menu'**
  String get debugMenu;

  /// No description provided for @debugMenuHint.
  ///
  /// In en, this message translates to:
  /// **'Server, network log, sync and test tools. Not in production builds.'**
  String get debugMenuHint;

  /// No description provided for @debugBuild.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get debugBuild;

  /// No description provided for @debugEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get debugEnvironment;

  /// No description provided for @debugDataMode.
  ///
  /// In en, this message translates to:
  /// **'Data mode'**
  String get debugDataMode;

  /// No description provided for @debugServer.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get debugServer;

  /// No description provided for @debugBaseUrl.
  ///
  /// In en, this message translates to:
  /// **'API base URL'**
  String get debugBaseUrl;

  /// No description provided for @debugBaseUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Empty = the env file\'s value'**
  String get debugBaseUrlHint;

  /// No description provided for @debugMockServer.
  ///
  /// In en, this message translates to:
  /// **'Mock server'**
  String get debugMockServer;

  /// No description provided for @debugMockServerHint.
  ///
  /// In en, this message translates to:
  /// **'Answer every request from memory, no backend needed'**
  String get debugMockServerHint;

  /// No description provided for @debugSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get debugSave;

  /// No description provided for @debugReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get debugReset;

  /// No description provided for @debugRestartToApply.
  ///
  /// In en, this message translates to:
  /// **'Saved. Restart the app to apply.'**
  String get debugRestartToApply;

  /// No description provided for @debugSlowNetwork.
  ///
  /// In en, this message translates to:
  /// **'Slow network (2 s)'**
  String get debugSlowNetwork;

  /// No description provided for @debugFlakyNetwork.
  ///
  /// In en, this message translates to:
  /// **'Flaky network (30% fail)'**
  String get debugFlakyNetwork;

  /// No description provided for @debugClearMockData.
  ///
  /// In en, this message translates to:
  /// **'Clear mock server data'**
  String get debugClearMockData;

  /// No description provided for @debugCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get debugCleared;

  /// No description provided for @debugNetworkLog.
  ///
  /// In en, this message translates to:
  /// **'Network log'**
  String get debugNetworkLog;

  /// No description provided for @debugRequestCount.
  ///
  /// In en, this message translates to:
  /// **'{count} requests'**
  String debugRequestCount(int count);

  /// No description provided for @debugNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get debugNoRequests;

  /// No description provided for @debugClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get debugClear;

  /// No description provided for @debugSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get debugSync;

  /// No description provided for @debugPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get debugPending;

  /// No description provided for @debugLastSynced.
  ///
  /// In en, this message translates to:
  /// **'Last synced'**
  String get debugLastSynced;

  /// No description provided for @debugNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get debugNever;

  /// No description provided for @debugSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get debugSyncNow;

  /// No description provided for @debugFlags.
  ///
  /// In en, this message translates to:
  /// **'Remote config'**
  String get debugFlags;

  /// No description provided for @debugNoFlags.
  ///
  /// In en, this message translates to:
  /// **'No flags'**
  String get debugNoFlags;

  /// No description provided for @debugRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get debugRefresh;

  /// No description provided for @debugTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get debugTools;

  /// No description provided for @debugTestNotification.
  ///
  /// In en, this message translates to:
  /// **'Show a test notification'**
  String get debugTestNotification;

  /// No description provided for @debugTestCrash.
  ///
  /// In en, this message translates to:
  /// **'Send a test crash report'**
  String get debugTestCrash;

  /// No description provided for @debugTestCrashSent.
  ///
  /// In en, this message translates to:
  /// **'Test crash report sent (if crash reports are on)'**
  String get debugTestCrashSent;

  /// No description provided for @navDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get navDocuments;

  /// No description provided for @navClients.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get navClients;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionMore.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get actionMore;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get homeTitle;

  /// No description provided for @homeOutstanding.
  ///
  /// In en, this message translates to:
  /// **'You’re owed'**
  String get homeOutstanding;

  /// No description provided for @homePaidIn.
  ///
  /// In en, this message translates to:
  /// **'Paid in {month}'**
  String homePaidIn(String month);

  /// No description provided for @homeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No estimates or invoices yet'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap New invoice to start. It takes about a minute.'**
  String get homeEmptyMessage;

  /// No description provided for @homeFilterEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get homeFilterEmpty;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterEstimates.
  ///
  /// In en, this message translates to:
  /// **'Estimates'**
  String get filterEstimates;

  /// No description provided for @filterInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get filterInvoices;

  /// No description provided for @filterUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get filterUnpaid;

  /// No description provided for @docEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get docEstimate;

  /// No description provided for @docInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get docInvoice;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @statusSent.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, invoice{Sent} creditNote{Issued} other{Sent}}'**
  String statusSent(String kind);

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get statusPaid;

  /// No description provided for @statusVoid.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, invoice{Void} creditNote{Void} other{Void}}'**
  String statusVoid(String kind);

  /// No description provided for @statusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get statusOverdue;

  /// No description provided for @tradePlumber.
  ///
  /// In en, this message translates to:
  /// **'Plumber'**
  String get tradePlumber;

  /// No description provided for @tradeElectrician.
  ///
  /// In en, this message translates to:
  /// **'Electrician'**
  String get tradeElectrician;

  /// No description provided for @tradePainter.
  ///
  /// In en, this message translates to:
  /// **'Painter'**
  String get tradePainter;

  /// No description provided for @tradeCleaner.
  ///
  /// In en, this message translates to:
  /// **'Cleaner'**
  String get tradeCleaner;

  /// No description provided for @tradeHandyman.
  ///
  /// In en, this message translates to:
  /// **'Handyman'**
  String get tradeHandyman;

  /// No description provided for @tradeOther.
  ///
  /// In en, this message translates to:
  /// **'Other trade'**
  String get tradeOther;

  /// No description provided for @setupWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Let’s set up your business'**
  String get setupWelcomeTitle;

  /// No description provided for @setupWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'This goes on every estimate and invoice. You can change it any time in Settings.'**
  String get setupWelcomeMessage;

  /// No description provided for @setupEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Business details'**
  String get setupEditTitle;

  /// No description provided for @setupTradeLabel.
  ///
  /// In en, this message translates to:
  /// **'What kind of work do you do?'**
  String get setupTradeLabel;

  /// No description provided for @setupNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get setupNameLabel;

  /// No description provided for @setupNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your business name'**
  String get setupNameRequired;

  /// No description provided for @setupNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Keep the name under {max} characters'**
  String setupNameTooLong(int max);

  /// No description provided for @setupCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country and currency'**
  String get setupCountryLabel;

  /// No description provided for @setupVatRegistered.
  ///
  /// In en, this message translates to:
  /// **'VAT registered'**
  String get setupVatRegistered;

  /// No description provided for @setupVatRegisteredHint.
  ///
  /// In en, this message translates to:
  /// **'Adds VAT to your prices and your VAT number to invoices.'**
  String get setupVatRegisteredHint;

  /// No description provided for @setupVatNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'VAT number'**
  String get setupVatNumberLabel;

  /// No description provided for @setupVatNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your VAT number'**
  String get setupVatNumberRequired;

  /// No description provided for @setupVatRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Usual rate'**
  String get setupVatRateLabel;

  /// No description provided for @setupAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Business address'**
  String get setupAddressLabel;

  /// No description provided for @setupEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get setupEmailLabel;

  /// No description provided for @setupPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get setupPhoneLabel;

  /// No description provided for @setupPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get setupPaymentLabel;

  /// No description provided for @setupPaymentHint.
  ///
  /// In en, this message translates to:
  /// **'Printed on invoices, e.g. your IBAN or a payment link.'**
  String get setupPaymentHint;

  /// No description provided for @setupPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'No account and no ads. Your data stays on this phone.'**
  String get setupPrivacyNote;

  /// No description provided for @setupStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get setupStart;

  /// No description provided for @countryIE.
  ///
  /// In en, this message translates to:
  /// **'Ireland'**
  String get countryIE;

  /// No description provided for @countryGB.
  ///
  /// In en, this message translates to:
  /// **'United Kingdom'**
  String get countryGB;

  /// No description provided for @countryDE.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get countryDE;

  /// No description provided for @countryAT.
  ///
  /// In en, this message translates to:
  /// **'Austria'**
  String get countryAT;

  /// No description provided for @countryNL.
  ///
  /// In en, this message translates to:
  /// **'Netherlands'**
  String get countryNL;

  /// No description provided for @countryBE.
  ///
  /// In en, this message translates to:
  /// **'Belgium'**
  String get countryBE;

  /// No description provided for @countryFR.
  ///
  /// In en, this message translates to:
  /// **'France'**
  String get countryFR;

  /// No description provided for @countryES.
  ///
  /// In en, this message translates to:
  /// **'Spain'**
  String get countryES;

  /// No description provided for @countryPT.
  ///
  /// In en, this message translates to:
  /// **'Portugal'**
  String get countryPT;

  /// No description provided for @countryIT.
  ///
  /// In en, this message translates to:
  /// **'Italy'**
  String get countryIT;

  /// No description provided for @countryPL.
  ///
  /// In en, this message translates to:
  /// **'Poland'**
  String get countryPL;

  /// No description provided for @countrySE.
  ///
  /// In en, this message translates to:
  /// **'Sweden'**
  String get countrySE;

  /// No description provided for @countryDK.
  ///
  /// In en, this message translates to:
  /// **'Denmark'**
  String get countryDK;

  /// No description provided for @countryFI.
  ///
  /// In en, this message translates to:
  /// **'Finland'**
  String get countryFI;

  /// No description provided for @countryUS.
  ///
  /// In en, this message translates to:
  /// **'United States'**
  String get countryUS;

  /// No description provided for @countryCA.
  ///
  /// In en, this message translates to:
  /// **'Canada'**
  String get countryCA;

  /// No description provided for @countryAU.
  ///
  /// In en, this message translates to:
  /// **'Australia'**
  String get countryAU;

  /// No description provided for @clientPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a client'**
  String get clientPickTitle;

  /// No description provided for @clientNew.
  ///
  /// In en, this message translates to:
  /// **'New client'**
  String get clientNew;

  /// No description provided for @clientEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit client'**
  String get clientEdit;

  /// No description provided for @clientSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search clients'**
  String get clientSearchHint;

  /// No description provided for @clientsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No clients yet'**
  String get clientsEmptyTitle;

  /// No description provided for @clientsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add the people and companies you work for.'**
  String get clientsEmptyMessage;

  /// No description provided for @clientsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No client matches your search'**
  String get clientsNoResults;

  /// No description provided for @clientNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name or company'**
  String get clientNameLabel;

  /// No description provided for @clientNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get clientNameRequired;

  /// No description provided for @clientNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Keep the name under {max} characters'**
  String clientNameTooLong(int max);

  /// No description provided for @clientEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get clientEmailLabel;

  /// No description provided for @clientEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'This email address does not look right'**
  String get clientEmailInvalid;

  /// No description provided for @clientPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get clientPhoneLabel;

  /// No description provided for @clientAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get clientAddressLabel;

  /// No description provided for @clientVatLabel.
  ///
  /// In en, this message translates to:
  /// **'Client VAT number (optional)'**
  String get clientVatLabel;

  /// No description provided for @clientVatHint.
  ///
  /// In en, this message translates to:
  /// **'For business clients. Needed for reverse-charge invoices.'**
  String get clientVatHint;

  /// No description provided for @lineAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a line'**
  String get lineAddTitle;

  /// No description provided for @lineBlank.
  ///
  /// In en, this message translates to:
  /// **'Blank line'**
  String get lineBlank;

  /// No description provided for @lineEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get lineEditTitle;

  /// No description provided for @lineDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get lineDescription;

  /// No description provided for @lineDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Every line needs a description'**
  String get lineDescriptionRequired;

  /// No description provided for @lineQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get lineQuantity;

  /// No description provided for @lineQuantityRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity above zero'**
  String get lineQuantityRequired;

  /// No description provided for @lineUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get lineUnit;

  /// No description provided for @linePrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get linePrice;

  /// No description provided for @lineVat.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get lineVat;

  /// No description provided for @lineAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount {amount}'**
  String lineAmount(String amount);

  /// No description provided for @editorSaveAndPreview.
  ///
  /// In en, this message translates to:
  /// **'Save and preview'**
  String get editorSaveAndPreview;

  /// No description provided for @editorChooseClient.
  ///
  /// In en, this message translates to:
  /// **'Choose a client'**
  String get editorChooseClient;

  /// No description provided for @editorClientLabel.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get editorClientLabel;

  /// No description provided for @editorClientRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose who this is for'**
  String get editorClientRequired;

  /// No description provided for @editorLinesRequired.
  ///
  /// In en, this message translates to:
  /// **'Add at least one line'**
  String get editorLinesRequired;

  /// No description provided for @editorAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add a line'**
  String get editorAddLine;

  /// No description provided for @editorAddFromList.
  ///
  /// In en, this message translates to:
  /// **'Add from price list'**
  String get editorAddFromList;

  /// No description provided for @editorSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a line to change it, swipe left to remove it.'**
  String get editorSwipeHint;

  /// No description provided for @editorDueDate.
  ///
  /// In en, this message translates to:
  /// **'Payment due'**
  String get editorDueDate;

  /// No description provided for @editorValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get editorValidUntil;

  /// No description provided for @editorDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get editorDeposit;

  /// No description provided for @editorNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get editorNone;

  /// No description provided for @editorNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get editorNotes;

  /// No description provided for @editorNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Terms, what is included, thank-you note…'**
  String get editorNotesHint;

  /// No description provided for @totalsSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get totalsSubtotal;

  /// No description provided for @totalsVat.
  ///
  /// In en, this message translates to:
  /// **'VAT {rate}'**
  String totalsVat(String rate);

  /// No description provided for @totalsDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit requested ({percent} %)'**
  String totalsDeposit(int percent);

  /// No description provided for @totalsTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalsTotal;

  /// No description provided for @pdfNumber.
  ///
  /// In en, this message translates to:
  /// **'No.'**
  String get pdfNumber;

  /// No description provided for @pdfIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get pdfIssued;

  /// No description provided for @pdfDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get pdfDue;

  /// No description provided for @pdfValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get pdfValidUntil;

  /// No description provided for @pdfBillTo.
  ///
  /// In en, this message translates to:
  /// **'Bill to'**
  String get pdfBillTo;

  /// No description provided for @pdfPreparedFor.
  ///
  /// In en, this message translates to:
  /// **'Prepared for'**
  String get pdfPreparedFor;

  /// No description provided for @pdfDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get pdfDescription;

  /// No description provided for @pdfQuantity.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get pdfQuantity;

  /// No description provided for @pdfUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get pdfUnitPrice;

  /// No description provided for @pdfAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get pdfAmount;

  /// No description provided for @pdfVat.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get pdfVat;

  /// No description provided for @pdfDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get pdfDeposit;

  /// No description provided for @pdfVatNumber.
  ///
  /// In en, this message translates to:
  /// **'VAT no.'**
  String get pdfVatNumber;

  /// No description provided for @pdfPaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get pdfPaymentDetails;

  /// No description provided for @pdfReverseCharge.
  ///
  /// In en, this message translates to:
  /// **'Reverse charge: VAT to be accounted for by the recipient (Article 196, Directive 2006/112/EC).'**
  String get pdfReverseCharge;

  /// No description provided for @pdfFooter.
  ///
  /// In en, this message translates to:
  /// **'Made with TradeBill'**
  String get pdfFooter;

  /// No description provided for @previewSend.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, invoice{Send invoice} creditNote{Issue credit note} other{Send estimate}}'**
  String previewSend(String kind);

  /// No description provided for @previewShareAgain.
  ///
  /// In en, this message translates to:
  /// **'Share again'**
  String get previewShareAgain;

  /// No description provided for @previewMarkPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid'**
  String get previewMarkPaid;

  /// No description provided for @previewToInvoice.
  ///
  /// In en, this message translates to:
  /// **'Turn into invoice'**
  String get previewToInvoice;

  /// No description provided for @previewMarkAccepted.
  ///
  /// In en, this message translates to:
  /// **'Mark as accepted'**
  String get previewMarkAccepted;

  /// No description provided for @previewVoid.
  ///
  /// In en, this message translates to:
  /// **'Void'**
  String get previewVoid;

  /// No description provided for @previewVoidTitle.
  ///
  /// In en, this message translates to:
  /// **'Void {number}?'**
  String previewVoidTitle(String number);

  /// No description provided for @previewVoidMessage.
  ///
  /// In en, this message translates to:
  /// **'It stays in your records, marked void, so your numbering has no gaps. This cannot be undone.'**
  String get previewVoidMessage;

  /// No description provided for @settingsBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get settingsBusiness;

  /// No description provided for @settingsBusinessHint.
  ///
  /// In en, this message translates to:
  /// **'Name, address, VAT and payment details'**
  String get settingsBusinessHint;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by client or number'**
  String get homeSearchHint;

  /// No description provided for @previewRemind.
  ///
  /// In en, this message translates to:
  /// **'Send payment reminder'**
  String get previewRemind;

  /// No description provided for @previewDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get previewDuplicate;

  /// No description provided for @shareSubject.
  ///
  /// In en, this message translates to:
  /// **'{kind} {number} from {business}'**
  String shareSubject(String kind, String number, String business);

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello {client},\n\nPlease find attached {kind} {number} for {amount}.\n\nKind regards,\n{business}'**
  String shareMessage(
    String client,
    String kind,
    String number,
    String amount,
    String business,
  );

  /// No description provided for @shareReminderSubject.
  ///
  /// In en, this message translates to:
  /// **'Payment reminder: invoice {number}'**
  String shareReminderSubject(String number);

  /// No description provided for @shareReminderMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello {client},\n\nThis is a friendly reminder that invoice {number} for {amount} was due on {due}. You will find the payment details on the attached invoice.\n\nIf you have already paid, thank you, and please ignore this message.\n\nKind regards,\n{business}'**
  String shareReminderMessage(
    String client,
    String number,
    String amount,
    String due,
    String business,
  );

  /// No description provided for @itemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Price list'**
  String get itemsTitle;

  /// No description provided for @itemsHint.
  ///
  /// In en, this message translates to:
  /// **'Your services and materials, ready to add'**
  String get itemsHint;

  /// No description provided for @itemsNew.
  ///
  /// In en, this message translates to:
  /// **'New item'**
  String get itemsNew;

  /// No description provided for @itemsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get itemsEdit;

  /// No description provided for @itemsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your price list is empty'**
  String get itemsEmptyTitle;

  /// No description provided for @itemsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add the jobs and materials you charge for most. They appear when you add a line.'**
  String get itemsEmptyMessage;

  /// No description provided for @itemsMine.
  ///
  /// In en, this message translates to:
  /// **'Your price list'**
  String get itemsMine;

  /// No description provided for @itemsSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get itemsSuggested;

  /// No description provided for @lineSaveToItems.
  ///
  /// In en, this message translates to:
  /// **'Save to my price list'**
  String get lineSaveToItems;

  /// No description provided for @editorDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get editorDiscount;

  /// No description provided for @editorDiscountInvalid.
  ///
  /// In en, this message translates to:
  /// **'0–100'**
  String get editorDiscountInvalid;

  /// No description provided for @totalsDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount {rate}'**
  String totalsDiscount(String rate);

  /// No description provided for @pdfDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get pdfDiscount;

  /// No description provided for @pdfSigned.
  ///
  /// In en, this message translates to:
  /// **'Signed'**
  String get pdfSigned;

  /// No description provided for @brandingTitle.
  ///
  /// In en, this message translates to:
  /// **'Logo and signature'**
  String get brandingTitle;

  /// No description provided for @brandingLogo.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get brandingLogo;

  /// No description provided for @brandingLogoHint.
  ///
  /// In en, this message translates to:
  /// **'Shown at the top of your documents'**
  String get brandingLogoHint;

  /// No description provided for @brandingLogoUnreadable.
  ///
  /// In en, this message translates to:
  /// **'That image could not be read. Try a PNG or JPG.'**
  String get brandingLogoUnreadable;

  /// No description provided for @brandingSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get brandingSignature;

  /// No description provided for @brandingSignatureHint.
  ///
  /// In en, this message translates to:
  /// **'Printed at the end of your documents'**
  String get brandingSignatureHint;

  /// No description provided for @brandingSignatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign here'**
  String get brandingSignatureTitle;

  /// No description provided for @brandingSignatureDrawHint.
  ///
  /// In en, this message translates to:
  /// **'Draw your signature with your finger.'**
  String get brandingSignatureDrawHint;

  /// No description provided for @brandingSignatureClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get brandingSignatureClear;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @reportsYear.
  ///
  /// In en, this message translates to:
  /// **'{year}'**
  String reportsYear(String year);

  /// No description provided for @reportsPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get reportsPaid;

  /// No description provided for @reportsInvoiced.
  ///
  /// In en, this message translates to:
  /// **'Invoiced'**
  String get reportsInvoiced;

  /// No description provided for @reportsVat.
  ///
  /// In en, this message translates to:
  /// **'VAT charged'**
  String get reportsVat;

  /// No description provided for @reportsByMonth.
  ///
  /// In en, this message translates to:
  /// **'Money in by month'**
  String get reportsByMonth;

  /// No description provided for @reportsWinRate.
  ///
  /// In en, this message translates to:
  /// **'{percent} % of estimates won'**
  String reportsWinRate(int percent);

  /// No description provided for @reportsWinRateDetail.
  ///
  /// In en, this message translates to:
  /// **'{won} of {sent} sent'**
  String reportsWinRateDetail(int won, int sent);

  /// No description provided for @reportsTopClients.
  ///
  /// In en, this message translates to:
  /// **'Top clients'**
  String get reportsTopClients;

  /// No description provided for @reportsNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing invoiced this year yet.'**
  String get reportsNothingYet;

  /// No description provided for @reportsExport.
  ///
  /// In en, this message translates to:
  /// **'Export {year} invoices (CSV)'**
  String reportsExport(String year);

  /// No description provided for @reportsExportSubject.
  ///
  /// In en, this message translates to:
  /// **'Invoices {year}, {business}'**
  String reportsExportSubject(String year, String business);

  /// No description provided for @reportsExportHint.
  ///
  /// In en, this message translates to:
  /// **'For your accountant or a spreadsheet. Works with Excel, Google Sheets and Numbers.'**
  String get reportsExportHint;

  /// No description provided for @playUpdateReady.
  ///
  /// In en, this message translates to:
  /// **'A new version of TradeBill is ready.'**
  String get playUpdateReady;

  /// No description provided for @playUpdateRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get playUpdateRestart;

  /// No description provided for @playUpdateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get playUpdateLater;

  /// No description provided for @privacyLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this phone'**
  String get privacyLocalOnly;

  /// No description provided for @privacyLocalOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'No account, no ads, no tracking. TradeBill sends nothing to us. Make a backup in Settings to keep a copy.'**
  String get privacyLocalOnlyHint;

  /// No description provided for @setupTradeHint.
  ///
  /// In en, this message translates to:
  /// **'We’ll load a ready list of jobs and materials for your trade. You can change every price later.'**
  String get setupTradeHint;

  /// No description provided for @setupBusinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Your business'**
  String get setupBusinessTitle;

  /// No description provided for @setupBusinessHint.
  ///
  /// In en, this message translates to:
  /// **'This is printed on every estimate and invoice.'**
  String get setupBusinessHint;

  /// No description provided for @setupContactTitle.
  ///
  /// In en, this message translates to:
  /// **'How clients reach and pay you'**
  String get setupContactTitle;

  /// No description provided for @setupContactHint.
  ///
  /// In en, this message translates to:
  /// **'All optional. You can add these any time in Settings.'**
  String get setupContactHint;

  /// No description provided for @setupContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get setupContinue;

  /// No description provided for @setupStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String setupStepOf(int step, int total);

  /// No description provided for @setupBusinessGroup.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get setupBusinessGroup;

  /// No description provided for @setupVatGroup.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get setupVatGroup;

  /// No description provided for @setupContactGroup.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get setupContactGroup;

  /// No description provided for @setupNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Murphy Plumbing'**
  String get setupNameHint;

  /// No description provided for @setupVatNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. {country}1234567X'**
  String setupVatNumberHint(String country);

  /// No description provided for @setupCountryVat.
  ///
  /// In en, this message translates to:
  /// **'VAT {rate}'**
  String setupCountryVat(String rate);

  /// No description provided for @setupPaymentFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank details or payment link'**
  String get setupPaymentFieldLabel;

  /// No description provided for @setupPaymentFieldHint.
  ///
  /// In en, this message translates to:
  /// **'IBAN, account name, or a pay link'**
  String get setupPaymentFieldHint;

  /// No description provided for @lineUnitHint.
  ///
  /// In en, this message translates to:
  /// **'h, m², pcs'**
  String get lineUnitHint;

  /// No description provided for @paymentRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get paymentRecordTitle;

  /// No description provided for @paymentBalance.
  ///
  /// In en, this message translates to:
  /// **'Still owed: {amount}'**
  String paymentBalance(String amount);

  /// No description provided for @paymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount received'**
  String get paymentAmount;

  /// No description provided for @paymentAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount you received'**
  String get paymentAmountRequired;

  /// No description provided for @paymentDate.
  ///
  /// In en, this message translates to:
  /// **'Received on'**
  String get paymentDate;

  /// No description provided for @paymentNote.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get paymentNote;

  /// No description provided for @paymentNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Optional, e.g. bank reference'**
  String get paymentNoteHint;

  /// No description provided for @paymentBank.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get paymentBank;

  /// No description provided for @paymentCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get paymentCard;

  /// No description provided for @paymentCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentCash;

  /// No description provided for @paymentOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get paymentOther;

  /// No description provided for @paymentMoreThanBalance.
  ///
  /// In en, this message translates to:
  /// **'This is more than what is owed.'**
  String get paymentMoreThanBalance;

  /// No description provided for @paymentRecordFull.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid in full'**
  String get paymentRecordFull;

  /// No description provided for @paymentRecordPart.
  ///
  /// In en, this message translates to:
  /// **'Record part payment'**
  String get paymentRecordPart;

  /// No description provided for @paymentPaidOf.
  ///
  /// In en, this message translates to:
  /// **'{paid} of {total} paid'**
  String paymentPaidOf(String paid, String total);

  /// No description provided for @paymentLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String paymentLeft(String amount);

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get paymentHistory;

  /// No description provided for @paymentRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove payment'**
  String get paymentRemove;

  /// No description provided for @pdfAmountPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get pdfAmountPaid;

  /// No description provided for @pdfBalanceDue.
  ///
  /// In en, this message translates to:
  /// **'Balance due'**
  String get pdfBalanceDue;

  /// No description provided for @statusPartlyPaid.
  ///
  /// In en, this message translates to:
  /// **'Part paid'**
  String get statusPartlyPaid;

  /// No description provided for @defaultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices & estimates'**
  String get defaultsTitle;

  /// No description provided for @defaultsPaymentTerms.
  ///
  /// In en, this message translates to:
  /// **'Invoices are due'**
  String get defaultsPaymentTerms;

  /// No description provided for @defaultsEstimateValid.
  ///
  /// In en, this message translates to:
  /// **'Estimates are valid for'**
  String get defaultsEstimateValid;

  /// No description provided for @defaultsOnReceipt.
  ///
  /// In en, this message translates to:
  /// **'On receipt'**
  String get defaultsOnReceipt;

  /// No description provided for @defaultsDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String defaultsDays(int count);

  /// No description provided for @defaultsInvoiceNotes.
  ///
  /// In en, this message translates to:
  /// **'Note on every invoice'**
  String get defaultsInvoiceNotes;

  /// No description provided for @defaultsInvoiceNotesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Thank you for your business!'**
  String get defaultsInvoiceNotesHint;

  /// No description provided for @defaultsEstimateNotes.
  ///
  /// In en, this message translates to:
  /// **'Note on every estimate'**
  String get defaultsEstimateNotes;

  /// No description provided for @defaultsEstimateNotesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Price includes parts and labour.'**
  String get defaultsEstimateNotesHint;

  /// No description provided for @styleTitle.
  ///
  /// In en, this message translates to:
  /// **'Document look'**
  String get styleTitle;

  /// No description provided for @styleClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get styleClassic;

  /// No description provided for @styleBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get styleBold;

  /// No description provided for @styleMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get styleMinimal;

  /// No description provided for @styleAccent.
  ///
  /// In en, this message translates to:
  /// **'Accent colour'**
  String get styleAccent;

  /// No description provided for @styleAccentNumber.
  ///
  /// In en, this message translates to:
  /// **'Colour {number}'**
  String styleAccentNumber(int number);

  /// No description provided for @clientStatement.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get clientStatement;

  /// No description provided for @clientNewInvoice.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get clientNewInvoice;

  /// No description provided for @clientDocuments.
  ///
  /// In en, this message translates to:
  /// **'Estimates and invoices'**
  String get clientDocuments;

  /// No description provided for @clientNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'Nothing for this client yet.'**
  String get clientNoDocuments;

  /// No description provided for @clientOwes.
  ///
  /// In en, this message translates to:
  /// **'Owes you'**
  String get clientOwes;

  /// No description provided for @clientInvoicedTotal.
  ///
  /// In en, this message translates to:
  /// **'{amount} invoiced in total'**
  String clientInvoicedTotal(String amount);

  /// No description provided for @statementTitle.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get statementTitle;

  /// No description provided for @statementDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get statementDate;

  /// No description provided for @statementTo.
  ///
  /// In en, this message translates to:
  /// **'Statement for'**
  String get statementTo;

  /// No description provided for @statementInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get statementInvoice;

  /// No description provided for @statementTotalOwed.
  ///
  /// In en, this message translates to:
  /// **'Total owed'**
  String get statementTotalOwed;

  /// No description provided for @statementOverdue.
  ///
  /// In en, this message translates to:
  /// **'{amount} overdue'**
  String statementOverdue(String amount);

  /// No description provided for @statementNothingOwed.
  ///
  /// In en, this message translates to:
  /// **'No invoices yet.'**
  String get statementNothingOwed;

  /// No description provided for @statementSubject.
  ///
  /// In en, this message translates to:
  /// **'Statement of account from {business}'**
  String statementSubject(String business);

  /// No description provided for @statementMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello {client},\n\nPlease find your statement of account attached. The balance now owed is {amount}.\n\nThank you,\n{business}'**
  String statementMessage(String client, String amount, String business);

  /// No description provided for @repeatMenu.
  ///
  /// In en, this message translates to:
  /// **'Repeat invoice'**
  String get repeatMenu;

  /// No description provided for @repeatTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeat this invoice'**
  String get repeatTitle;

  /// No description provided for @repeatHint.
  ///
  /// In en, this message translates to:
  /// **'A draft copy appears on the date, ready for you to check and send.'**
  String get repeatHint;

  /// No description provided for @repeatOff.
  ///
  /// In en, this message translates to:
  /// **'Don’t repeat'**
  String get repeatOff;

  /// No description provided for @repeatMonthly.
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get repeatMonthly;

  /// No description provided for @repeatQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Every 3 months'**
  String get repeatQuarterly;

  /// No description provided for @repeatYearly.
  ///
  /// In en, this message translates to:
  /// **'Every year'**
  String get repeatYearly;

  /// No description provided for @repeatEveryMonths.
  ///
  /// In en, this message translates to:
  /// **'Every {count} months'**
  String repeatEveryMonths(int count);

  /// No description provided for @repeatNext.
  ///
  /// In en, this message translates to:
  /// **'{schedule} · next copy {date}'**
  String repeatNext(String schedule, String date);

  /// No description provided for @repeatMade.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 repeating invoice is ready to send} other{{count} repeating invoices are ready to send}}'**
  String repeatMade(int count);

  /// No description provided for @docCreditNote.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get docCreditNote;

  /// No description provided for @statusIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get statusIssued;

  /// No description provided for @statusCredited.
  ///
  /// In en, this message translates to:
  /// **'Credited'**
  String get statusCredited;

  /// No description provided for @creditNoteCreate.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get creditNoteCreate;

  /// No description provided for @pdfCreditFor.
  ///
  /// In en, this message translates to:
  /// **'For invoice'**
  String get pdfCreditFor;

  /// No description provided for @pdfReference.
  ///
  /// In en, this message translates to:
  /// **'Your ref.'**
  String get pdfReference;

  /// No description provided for @pdfCredited.
  ///
  /// In en, this message translates to:
  /// **'Credited'**
  String get pdfCredited;

  /// No description provided for @lineDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get lineDiscount;

  /// No description provided for @editorReference.
  ///
  /// In en, this message translates to:
  /// **'Your client’s reference'**
  String get editorReference;

  /// No description provided for @editorReferenceHint.
  ///
  /// In en, this message translates to:
  /// **'PO or job number (optional)'**
  String get editorReferenceHint;

  /// No description provided for @numberingTitle.
  ///
  /// In en, this message translates to:
  /// **'Numbering'**
  String get numberingTitle;

  /// No description provided for @numberingPrefix.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, invoice{Invoice prefix} creditNote{Credit note prefix} other{Estimate prefix}}'**
  String numberingPrefix(String kind);

  /// No description provided for @numberingPrefixInvalid.
  ///
  /// In en, this message translates to:
  /// **'Letters and digits, up to 10'**
  String get numberingPrefixInvalid;

  /// No description provided for @numberingNext.
  ///
  /// In en, this message translates to:
  /// **'Next number'**
  String get numberingNext;

  /// No description provided for @numberingUsed.
  ///
  /// In en, this message translates to:
  /// **'Already used'**
  String get numberingUsed;

  /// No description provided for @numberingExample.
  ///
  /// In en, this message translates to:
  /// **'Next invoice: {example}'**
  String numberingExample(String example);

  /// No description provided for @paperTitle.
  ///
  /// In en, this message translates to:
  /// **'Paper size'**
  String get paperTitle;

  /// No description provided for @paperLetter.
  ///
  /// In en, this message translates to:
  /// **'US Letter'**
  String get paperLetter;

  /// No description provided for @receiptShare.
  ///
  /// In en, this message translates to:
  /// **'Send receipt'**
  String get receiptShare;

  /// No description provided for @receiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receiptTitle;

  /// No description provided for @receiptFrom.
  ///
  /// In en, this message translates to:
  /// **'Received from'**
  String get receiptFrom;

  /// No description provided for @receiptMethod.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get receiptMethod;

  /// No description provided for @receiptForInvoice.
  ///
  /// In en, this message translates to:
  /// **'For invoice'**
  String get receiptForInvoice;

  /// No description provided for @receiptPaidToDate.
  ///
  /// In en, this message translates to:
  /// **'Paid to date'**
  String get receiptPaidToDate;

  /// No description provided for @receiptThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your payment.'**
  String get receiptThanks;

  /// No description provided for @receiptSubject.
  ///
  /// In en, this message translates to:
  /// **'Receipt {number} from {business}'**
  String receiptSubject(String number, String business);

  /// No description provided for @receiptMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello {client},\n\nThank you for your payment of {amount} for invoice {invoice}. Your receipt is attached.\n\nKind regards,\n{business}'**
  String receiptMessage(
    String client,
    String amount,
    String invoice,
    String business,
  );

  /// No description provided for @reminderOverdueTitle.
  ///
  /// In en, this message translates to:
  /// **'{number} is overdue'**
  String reminderOverdueTitle(String number);

  /// No description provided for @reminderOverdueBody.
  ///
  /// In en, this message translates to:
  /// **'{client} still owes {amount}. Tap to send a reminder.'**
  String reminderOverdueBody(String client, String amount);

  /// No description provided for @reminderRepeatTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice for {client} is due'**
  String reminderRepeatTitle(String client);

  /// No description provided for @reminderRepeatBody.
  ///
  /// In en, this message translates to:
  /// **'Your repeating invoice is ready to check and send.'**
  String get reminderRepeatBody;

  /// No description provided for @remindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment reminders'**
  String get remindersTitle;

  /// No description provided for @remindersHint.
  ///
  /// In en, this message translates to:
  /// **'A notification the morning after an invoice falls due'**
  String get remindersHint;

  /// No description provided for @remindersDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for TradeBill in your phone settings.'**
  String get remindersDenied;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'{part, select, morning{Good morning} afternoon{Good afternoon} other{Good evening}}'**
  String homeGreeting(String part);

  /// No description provided for @homeNewInvoice.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get homeNewInvoice;

  /// No description provided for @homeOverdueCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 overdue} other{{count} overdue}}'**
  String homeOverdueCount(int count);

  /// No description provided for @homeShortcutPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get homeShortcutPayment;

  /// No description provided for @homeShortcutClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get homeShortcutClient;

  /// No description provided for @homeNothingOwed.
  ///
  /// In en, this message translates to:
  /// **'No unpaid invoices right now.'**
  String get homeNothingOwed;

  /// No description provided for @homePickInvoice.
  ///
  /// In en, this message translates to:
  /// **'Which invoice was paid?'**
  String get homePickInvoice;

  /// No description provided for @homePaymentSaved.
  ///
  /// In en, this message translates to:
  /// **'Payment saved'**
  String get homePaymentSaved;

  /// No description provided for @editorTabEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editorTabEdit;

  /// No description provided for @editorTabPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get editorTabPreview;

  /// No description provided for @editorSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get editorSave;

  /// No description provided for @editorItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get editorItems;

  /// No description provided for @editorNumberLater.
  ///
  /// In en, this message translates to:
  /// **'Number given when saved'**
  String get editorNumberLater;

  /// No description provided for @editorReferenceShort.
  ///
  /// In en, this message translates to:
  /// **'PO number'**
  String get editorReferenceShort;

  /// No description provided for @detailDueOn.
  ///
  /// In en, this message translates to:
  /// **'due {date}'**
  String detailDueOn(String date);

  /// No description provided for @detailStillOwes.
  ///
  /// In en, this message translates to:
  /// **'{client} still owes'**
  String detailStillOwes(String client);

  /// No description provided for @detailOfTotal.
  ///
  /// In en, this message translates to:
  /// **'of {total} · {paid} received'**
  String detailOfTotal(String total, String paid);

  /// No description provided for @detailOpenPdf.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get detailOpenPdf;

  /// No description provided for @activityTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activityTitle;

  /// No description provided for @activityCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get activityCreated;

  /// No description provided for @activityFromEstimate.
  ///
  /// In en, this message translates to:
  /// **'Made from an estimate'**
  String get activityFromEstimate;

  /// No description provided for @activitySent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get activitySent;

  /// No description provided for @activityReceived.
  ///
  /// In en, this message translates to:
  /// **'{amount} received · {method}'**
  String activityReceived(String amount, String method);

  /// No description provided for @activityCredited.
  ///
  /// In en, this message translates to:
  /// **'{amount} credited · {note}'**
  String activityCredited(String amount, String note);

  /// No description provided for @activityDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get activityDue;

  /// No description provided for @setupLookTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick your look'**
  String get setupLookTitle;

  /// No description provided for @setupLookHint.
  ///
  /// In en, this message translates to:
  /// **'Every invoice and estimate uses it. You can change it any time.'**
  String get setupLookHint;

  /// No description provided for @playUpdateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get playUpdateRequiredTitle;

  /// No description provided for @playUpdateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version has a problem that is fixed in the new one. Your invoices and clients are safe on this phone. Update to carry on.'**
  String get playUpdateRequiredBody;

  /// No description provided for @playUpdateRequiredButton.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get playUpdateRequiredButton;

  /// No description provided for @signAction.
  ///
  /// In en, this message translates to:
  /// **'Client signs'**
  String get signAction;

  /// No description provided for @signTitle.
  ///
  /// In en, this message translates to:
  /// **'Client signature'**
  String get signTitle;

  /// No description provided for @signStatement.
  ///
  /// In en, this message translates to:
  /// **'I accept estimate {number} for {total}, as written.'**
  String signStatement(String number, String total);

  /// No description provided for @signName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get signName;

  /// No description provided for @signHere.
  ///
  /// In en, this message translates to:
  /// **'Sign here with your finger'**
  String get signHere;

  /// No description provided for @signAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept and sign'**
  String get signAccept;

  /// No description provided for @activitySigned.
  ///
  /// In en, this message translates to:
  /// **'Signed by {name}'**
  String activitySigned(String name);

  /// No description provided for @pdfLabourIncluded.
  ///
  /// In en, this message translates to:
  /// **'Of which labour'**
  String get pdfLabourIncluded;

  /// No description provided for @pdfLabourIncluded35a.
  ///
  /// In en, this message translates to:
  /// **'Labour costs included (§ 35a EStG)'**
  String get pdfLabourIncluded35a;

  /// No description provided for @pdfScanToPay.
  ///
  /// In en, this message translates to:
  /// **'Scan to pay'**
  String get pdfScanToPay;

  /// No description provided for @pdfAcceptedBy.
  ///
  /// In en, this message translates to:
  /// **'Accepted and signed by'**
  String get pdfAcceptedBy;

  /// No description provided for @lineLabour.
  ///
  /// In en, this message translates to:
  /// **'Labour (work time)'**
  String get lineLabour;

  /// No description provided for @lineLabourHint.
  ///
  /// In en, this message translates to:
  /// **'Shown apart on the invoice. In Germany, clients can deduct it from tax.'**
  String get lineLabourHint;

  /// No description provided for @setupVatExemptLabel.
  ///
  /// In en, this message translates to:
  /// **'Note when no VAT is charged'**
  String get setupVatExemptLabel;

  /// No description provided for @setupVatExemptHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. VAT exempt as a small business'**
  String get setupVatExemptHint;

  /// No description provided for @setupIbanLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get setupIbanLabel;

  /// No description provided for @setupIbanInvalid.
  ///
  /// In en, this message translates to:
  /// **'This IBAN doesn’t look right. Check for a typing mistake.'**
  String get setupIbanInvalid;

  /// No description provided for @setupBicLabel.
  ///
  /// In en, this message translates to:
  /// **'BIC (optional)'**
  String get setupBicLabel;

  /// No description provided for @setupBicHint.
  ///
  /// In en, this message translates to:
  /// **'Only needed outside the EU'**
  String get setupBicHint;

  /// No description provided for @setupBicInvalid.
  ///
  /// In en, this message translates to:
  /// **'A BIC is 8 or 11 letters and digits.'**
  String get setupBicInvalid;

  /// No description provided for @setupIbanQrHint.
  ///
  /// In en, this message translates to:
  /// **'With your IBAN, euro invoices get a QR code that clients scan in their banking app to pay the exact amount.'**
  String get setupIbanQrHint;

  /// Name of sales tax where it is not VAT or GST (e.g. the US).
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get taxGeneric;

  /// No description provided for @clientsStatCount.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get clientsStatCount;

  /// No description provided for @clientsFilterOwing.
  ///
  /// In en, this message translates to:
  /// **'Owe you'**
  String get clientsFilterOwing;

  /// No description provided for @clientsSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get clientsSort;

  /// No description provided for @clientsSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get clientsSortName;

  /// No description provided for @clientsSortOwed.
  ///
  /// In en, this message translates to:
  /// **'Owes most'**
  String get clientsSortOwed;

  /// No description provided for @clientsSortRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent work'**
  String get clientsSortRecent;

  /// No description provided for @clientWorkSummary.
  ///
  /// In en, this message translates to:
  /// **'{invoices, plural, =0{No invoices} =1{1 invoice} other{{invoices} invoices}} · last {date}'**
  String clientWorkSummary(int invoices, String date);

  /// No description provided for @clientPaidUp.
  ///
  /// In en, this message translates to:
  /// **'Paid up'**
  String get clientPaidUp;

  /// No description provided for @clientCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get clientCall;

  /// No description provided for @clientMail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get clientMail;

  /// No description provided for @clientMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get clientMap;

  /// No description provided for @clientCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get clientCopied;

  /// No description provided for @clientDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get clientDetailsTitle;

  /// No description provided for @clientPaidAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} paid'**
  String clientPaidAmount(String amount);

  /// No description provided for @clientOpenEstimates.
  ///
  /// In en, this message translates to:
  /// **'Open estimates'**
  String get clientOpenEstimates;

  /// No description provided for @clientEstimateSummary.
  ///
  /// In en, this message translates to:
  /// **'{estimates, plural, =1{1 estimate} other{{estimates} estimates}} · last {date}'**
  String clientEstimateSummary(int estimates, String date);

  /// No description provided for @withholdingTax.
  ///
  /// In en, this message translates to:
  /// **'Withholding tax'**
  String get withholdingTax;

  /// No description provided for @editorWithholdingInvalid.
  ///
  /// In en, this message translates to:
  /// **'0–50'**
  String get editorWithholdingInvalid;

  /// No description provided for @setupWithholdingLabel.
  ///
  /// In en, this message translates to:
  /// **'Usual withholding tax (%)'**
  String get setupWithholdingLabel;

  /// No description provided for @setupWithholdingHint.
  ///
  /// In en, this message translates to:
  /// **'Income tax business clients keep back from your invoices and pay for you. New invoices start with it; 0 = none.'**
  String get setupWithholdingHint;

  /// No description provided for @pricesIncludeTax.
  ///
  /// In en, this message translates to:
  /// **'Prices include {tax}'**
  String pricesIncludeTax(String tax);

  /// No description provided for @pricesIncludeTaxHint.
  ///
  /// In en, this message translates to:
  /// **'For selling to consumers: the {tax} is taken out of the prices you type instead of added on.'**
  String pricesIncludeTaxHint(String tax);

  /// No description provided for @pdfIncluded.
  ///
  /// In en, this message translates to:
  /// **'incl.'**
  String get pdfIncluded;

  /// No description provided for @navExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get navExpenses;

  /// No description provided for @expensesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet'**
  String get expensesEmptyTitle;

  /// No description provided for @expensesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add receipts as you buy: materials, fuel, tools. Profit and the VAT you get back are worked out for you.'**
  String get expensesEmptyMessage;

  /// No description provided for @expenseNew.
  ///
  /// In en, this message translates to:
  /// **'New expense'**
  String get expenseNew;

  /// No description provided for @expenseEdit.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expenseEdit;

  /// No description provided for @expenseDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get expenseDate;

  /// No description provided for @expenseSupplier.
  ///
  /// In en, this message translates to:
  /// **'Paid to'**
  String get expenseSupplier;

  /// No description provided for @expenseSupplierHint.
  ///
  /// In en, this message translates to:
  /// **'Shop or company'**
  String get expenseSupplierHint;

  /// No description provided for @expenseDescription.
  ///
  /// In en, this message translates to:
  /// **'What for'**
  String get expenseDescription;

  /// No description provided for @expenseDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. copper pipe, 15 mm'**
  String get expenseDescriptionHint;

  /// No description provided for @expenseCategory.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get expenseCategory;

  /// No description provided for @expenseAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount paid'**
  String get expenseAmount;

  /// No description provided for @expenseVat.
  ///
  /// In en, this message translates to:
  /// **'{tax} on the receipt'**
  String expenseVat(String tax);

  /// No description provided for @expenseVatHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a rate to work it out from the amount'**
  String get expenseVatHint;

  /// No description provided for @expenseReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get expenseReceipt;

  /// No description provided for @expenseTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get expenseTakePhoto;

  /// No description provided for @expenseChoosePhoto.
  ///
  /// In en, this message translates to:
  /// **'From gallery'**
  String get expenseChoosePhoto;

  /// No description provided for @expenseRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get expenseRemovePhoto;

  /// No description provided for @expensePhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the photo'**
  String get expensePhotoFailed;

  /// No description provided for @expenseAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter what you paid'**
  String get expenseAmountRequired;

  /// No description provided for @expenseVatTooHigh.
  ///
  /// In en, this message translates to:
  /// **'Must be less than the amount'**
  String get expenseVatTooHigh;

  /// No description provided for @expenseNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter who was paid or what for'**
  String get expenseNameRequired;

  /// No description provided for @expenseDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this expense?'**
  String get expenseDeleteTitle;

  /// No description provided for @expenseDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'The expense and its receipt photo are removed from this phone.'**
  String get expenseDeleteMessage;

  /// No description provided for @expensesYearTotal.
  ///
  /// In en, this message translates to:
  /// **'Spent in {year}'**
  String expensesYearTotal(String year);

  /// No description provided for @expenseCatMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get expenseCatMaterials;

  /// No description provided for @expenseCatTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get expenseCatTools;

  /// No description provided for @expenseCatFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get expenseCatFuel;

  /// No description provided for @expenseCatVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get expenseCatVehicle;

  /// No description provided for @expenseCatPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone & internet'**
  String get expenseCatPhone;

  /// No description provided for @expenseCatOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get expenseCatOffice;

  /// No description provided for @expenseCatInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get expenseCatInsurance;

  /// No description provided for @expenseCatTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get expenseCatTravel;

  /// No description provided for @expenseCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get expenseCatOther;

  /// No description provided for @reportsExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get reportsExpenses;

  /// No description provided for @reportsProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get reportsProfit;

  /// No description provided for @reportsVatDue.
  ///
  /// In en, this message translates to:
  /// **'VAT to pay'**
  String get reportsVatDue;

  /// No description provided for @reportsProfitHint.
  ///
  /// In en, this message translates to:
  /// **'Invoiced without VAT, less expenses. Before income tax.'**
  String get reportsProfitHint;

  /// No description provided for @reportsExportExpenses.
  ///
  /// In en, this message translates to:
  /// **'Export {year} expenses (CSV)'**
  String reportsExportExpenses(String year);

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get distanceKm;

  /// No description provided for @distanceMiles.
  ///
  /// In en, this message translates to:
  /// **'mi'**
  String get distanceMiles;

  /// No description provided for @expenseCatMileage.
  ///
  /// In en, this message translates to:
  /// **'Mileage'**
  String get expenseCatMileage;

  /// No description provided for @expenseDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get expenseDistance;

  /// No description provided for @expenseDistanceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the distance'**
  String get expenseDistanceRequired;

  /// No description provided for @expenseTripRate.
  ///
  /// In en, this message translates to:
  /// **'Rate per {unit}'**
  String expenseTripRate(String unit);

  /// No description provided for @expenseTripTotal.
  ///
  /// In en, this message translates to:
  /// **'Claimed: {amount}'**
  String expenseTripTotal(String amount);

  /// No description provided for @expenseTripPurpose.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get expenseTripPurpose;

  /// No description provided for @expenseTripHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Site visit, Main St and back'**
  String get expenseTripHint;

  /// No description provided for @setupMileageLabel.
  ///
  /// In en, this message translates to:
  /// **'Mileage rate per {unit}'**
  String setupMileageLabel(String unit);

  /// No description provided for @setupMileageHint.
  ///
  /// In en, this message translates to:
  /// **'For trips in your own vehicle. A starting point: check this year\'s official rate.'**
  String get setupMileageHint;

  /// No description provided for @timeTitle.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeTitle;

  /// No description provided for @timeStart.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get timeStart;

  /// No description provided for @timeStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get timeStop;

  /// No description provided for @timeWorkingOn.
  ///
  /// In en, this message translates to:
  /// **'What are you working on?'**
  String get timeWorkingOn;

  /// No description provided for @timeClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get timeClient;

  /// No description provided for @timeNoClient.
  ///
  /// In en, this message translates to:
  /// **'No client'**
  String get timeNoClient;

  /// No description provided for @timeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add time'**
  String get timeAdd;

  /// No description provided for @timeAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Time worked'**
  String get timeAddTitle;

  /// No description provided for @timeHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get timeHours;

  /// No description provided for @timeHoursInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the hours worked'**
  String get timeHoursInvalid;

  /// No description provided for @timeToBill.
  ///
  /// In en, this message translates to:
  /// **'Not billed yet'**
  String get timeToBill;

  /// No description provided for @timeBilled.
  ///
  /// In en, this message translates to:
  /// **'Billed'**
  String get timeBilled;

  /// No description provided for @timeBillButton.
  ///
  /// In en, this message translates to:
  /// **'Create invoice'**
  String get timeBillButton;

  /// No description provided for @timeHourlyRate.
  ///
  /// In en, this message translates to:
  /// **'Hourly rate'**
  String get timeHourlyRate;

  /// No description provided for @timeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No time logged yet'**
  String get timeEmptyTitle;

  /// No description provided for @timeEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Start the timer when a job starts and stop it when you leave. The hours become an invoice in one tap.'**
  String get timeEmptyMessage;

  /// No description provided for @timeLine.
  ///
  /// In en, this message translates to:
  /// **'Work on {date}'**
  String timeLine(String date);

  /// No description provided for @timeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this time?'**
  String get timeDeleteTitle;

  /// No description provided for @timeUnit.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get timeUnit;

  /// No description provided for @timeTotalHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String timeTotalHours(String hours);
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
      <String>['de', 'en', 'es', 'fr', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
