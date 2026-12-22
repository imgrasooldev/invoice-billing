// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TradeBill';

  @override
  String get navNotes => 'Notes';

  @override
  String get navSettings => 'Settings';

  @override
  String get notesTitle => 'Notes';

  @override
  String get notesSearchHint => 'Search notes';

  @override
  String get notesEmptyTitle => 'No notes yet';

  @override
  String get notesEmptyMessage =>
      'Your notes stay on this device and work without internet.';

  @override
  String get notesNoResults => 'Nothing matches your search';

  @override
  String get noteNew => 'New note';

  @override
  String get noteEdit => 'Edit note';

  @override
  String get noteUntitled => 'Untitled';

  @override
  String get noteTitleLabel => 'Title';

  @override
  String get noteBodyLabel => 'Write something…';

  @override
  String get noteSaved => 'Note saved';

  @override
  String get noteDeleted => 'Note deleted';

  @override
  String get noteDeleteTitle => 'Delete this note?';

  @override
  String get noteDeleteMessage => 'This cannot be undone.';

  @override
  String get noteTitleRequired => 'Please give the note a title';

  @override
  String noteTitleTooLong(int max) {
    return 'Keep the title under $max characters';
  }

  @override
  String get actionSave => 'Save';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionRefresh => 'Refresh';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorOffline => 'You are offline. Check your connection.';

  @override
  String get errorTimeout =>
      'The server is taking too long. Try again shortly.';

  @override
  String get errorServer => 'The server had a problem. Try again shortly.';

  @override
  String get errorSession => 'Your session has expired. Please sign in again.';

  @override
  String get errorNotFound => 'This item no longer exists.';

  @override
  String get errorConflict =>
      'This was changed on another device. Refresh and try again.';

  @override
  String get errorStorage => 'Could not save on this device. Is storage full?';

  @override
  String get errorValidation => 'Please check the highlighted fields.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get settingsData => 'Data';

  @override
  String get dataModeOffline => 'Offline — data stays on this device';

  @override
  String get dataModeOnline => 'Online — data lives on the server';

  @override
  String get dataModeHybrid => 'Hybrid — works offline, syncs when online';

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncNever => 'Not synced yet';

  @override
  String get syncInProgress => 'Syncing…';

  @override
  String syncLastAt(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'yMMMd Hm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'Last synced $timeString';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting',
      one: '1 change waiting',
      zero: 'All changes synced',
    );
    return '$_temp0';
  }

  @override
  String get offlineBannerOnline =>
      'You\'re offline. Some actions need a connection.';

  @override
  String get offlineBannerHybrid =>
      'You\'re offline. Changes are saved and will sync later.';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginEmailInvalid => 'Enter a valid email address';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginPasswordRequired => 'Enter your password';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginWrongCredentials => 'Email or password is incorrect.';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutMessage => 'You will need to sign in again to use the app.';

  @override
  String get onboarding1Title => 'Fast and simple';

  @override
  String get onboarding1Body => 'Everything you need, one tap away.';

  @override
  String get onboarding2Title => 'Works without internet';

  @override
  String get onboarding2Body =>
      'Keep working offline. Your data is saved on the device.';

  @override
  String get onboarding3Title => 'Yours and private';

  @override
  String get onboarding3Body => 'Your data stays safe and under your control.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get backupExport => 'Back up to a file';

  @override
  String get backupExportHint =>
      'Save all your data and keep the file somewhere safe.';

  @override
  String get backupRestore => 'Restore from a file';

  @override
  String get backupRestoreHint =>
      'Replace the data on this device with a backup.';

  @override
  String get backupRestoreTitle => 'Replace all data?';

  @override
  String get backupRestoreMessage =>
      'Everything on this device will be replaced by the backup. This cannot be undone.';

  @override
  String backupRestored(int rows) {
    return 'Restored $rows records';
  }

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredMessage =>
      'This version is no longer supported. Please update to continue.';

  @override
  String get updateNow => 'Update';

  @override
  String get updateAvailable => 'A new version is available';

  @override
  String get updateLater => 'Later';

  @override
  String get settingsSecurity => 'Security';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get appLockSwitch => 'Lock with fingerprint or face';

  @override
  String get appLockHint =>
      'Ask to unlock when the app opens or returns after 30 seconds.';

  @override
  String get appLockUnavailable =>
      'This device has no fingerprint, face or PIN lock.';

  @override
  String get appLockTitle => 'App locked';

  @override
  String get appLockUnlock => 'Unlock';

  @override
  String get appLockReason => 'Unlock to continue';

  @override
  String get notificationsAllow => 'Allow notifications';

  @override
  String get notificationsAllowed => 'Notifications are on';

  @override
  String get notificationsDenied =>
      'Notifications are off. You can turn them on in system settings.';

  @override
  String get notificationsTest => 'Send a test reminder';

  @override
  String get notificationsTestHint =>
      'Arrives in 5 seconds, even if you close the app.';

  @override
  String get notificationsTestScheduled =>
      'Reminder set for 5 seconds from now';

  @override
  String get notificationsTestTitle => 'It works!';

  @override
  String get notificationsTestBody => 'Tap to open Settings.';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountMessage =>
      'Your account and its data will be removed from the server and this device. This cannot be undone.';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsAbout => 'About';

  @override
  String get privacyAnalytics => 'Share usage statistics';

  @override
  String get privacyAnalyticsHint =>
      'Anonymous screens and actions, to improve the app.';

  @override
  String get privacyCrashReports => 'Send crash reports';

  @override
  String get privacyCrashReportsHint =>
      'Technical details when something breaks. No personal data.';

  @override
  String get aboutPrivacyPolicy => 'Privacy policy';

  @override
  String get aboutTerms => 'Terms of use';

  @override
  String get aboutLicenses => 'Open-source licences';

  @override
  String get aboutVersion => 'Version';

  @override
  String get reviewSection => 'Feedback';

  @override
  String get reviewRateApp => 'Rate this app';

  @override
  String get reviewRateAppHint => 'A review helps others find the app';

  @override
  String get notificationsWhy =>
      'We use notifications only for reminders you set yourself. You can turn them off any time.';

  @override
  String get permissionContinue => 'Continue';

  @override
  String get permissionNotNow => 'Not now';

  @override
  String get permissionBlocked =>
      'This permission is turned off. You can allow it in the system settings for this app.';

  @override
  String get permissionOpenSettings => 'Open settings';

  @override
  String get debugMenu => 'Developer menu';

  @override
  String get debugMenuHint =>
      'Server, network log, sync and test tools. Not in production builds.';

  @override
  String get debugBuild => 'Build';

  @override
  String get debugEnvironment => 'Environment';

  @override
  String get debugDataMode => 'Data mode';

  @override
  String get debugServer => 'Server';

  @override
  String get debugBaseUrl => 'API base URL';

  @override
  String get debugBaseUrlHint => 'Empty = the env file\'s value';

  @override
  String get debugMockServer => 'Mock server';

  @override
  String get debugMockServerHint =>
      'Answer every request from memory, no backend needed';

  @override
  String get debugSave => 'Save';

  @override
  String get debugReset => 'Reset';

  @override
  String get debugRestartToApply => 'Saved. Restart the app to apply.';

  @override
  String get debugSlowNetwork => 'Slow network (2 s)';

  @override
  String get debugFlakyNetwork => 'Flaky network (30% fail)';

  @override
  String get debugClearMockData => 'Clear mock server data';

  @override
  String get debugCleared => 'Cleared';

  @override
  String get debugNetworkLog => 'Network log';

  @override
  String debugRequestCount(int count) {
    return '$count requests';
  }

  @override
  String get debugNoRequests => 'No requests yet';

  @override
  String get debugClear => 'Clear';

  @override
  String get debugSync => 'Sync';

  @override
  String get debugPending => 'Waiting to sync';

  @override
  String get debugLastSynced => 'Last synced';

  @override
  String get debugNever => 'Never';

  @override
  String get debugSyncNow => 'Sync now';

  @override
  String get debugFlags => 'Remote config';

  @override
  String get debugNoFlags => 'No flags';

  @override
  String get debugRefresh => 'Refresh';

  @override
  String get debugTools => 'Tools';

  @override
  String get debugTestNotification => 'Show a test notification';

  @override
  String get debugTestCrash => 'Send a test crash report';

  @override
  String get debugTestCrashSent =>
      'Test crash report sent (if crash reports are on)';

  @override
  String get navDocuments => 'Documents';

  @override
  String get navClients => 'Clients';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionMore => 'More options';

  @override
  String get actionDone => 'Done';

  @override
  String get homeTitle => 'Overview';

  @override
  String get homeOutstanding => 'You’re owed';

  @override
  String homePaidIn(String month) {
    return 'Paid in $month';
  }

  @override
  String get homeEmptyTitle => 'No estimates or invoices yet';

  @override
  String get homeEmptyMessage =>
      'Tap New invoice to start. It takes about a minute.';

  @override
  String get homeFilterEmpty => 'Nothing here yet';

  @override
  String get filterAll => 'All';

  @override
  String get filterEstimates => 'Estimates';

  @override
  String get filterInvoices => 'Invoices';

  @override
  String get filterUnpaid => 'Unpaid';

  @override
  String get docEstimate => 'Estimate';

  @override
  String get docInvoice => 'Invoice';

  @override
  String get statusDraft => 'Draft';

  @override
  String statusSent(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Sent',
      'creditNote': 'Issued',
      'other': 'Sent',
    });
    return '$_temp0';
  }

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusPaid => 'Paid';

  @override
  String statusVoid(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Void',
      'creditNote': 'Void',
      'other': 'Void',
    });
    return '$_temp0';
  }

  @override
  String get statusOverdue => 'Overdue';

  @override
  String get tradePlumber => 'Plumber';

  @override
  String get tradeElectrician => 'Electrician';

  @override
  String get tradePainter => 'Painter';

  @override
  String get tradeCleaner => 'Cleaner';

  @override
  String get tradeHandyman => 'Handyman';

  @override
  String get tradeOther => 'Other trade';

  @override
  String get setupWelcomeTitle => 'Let’s set up your business';

  @override
  String get setupWelcomeMessage =>
      'This goes on every estimate and invoice. You can change it any time in Settings.';

  @override
  String get setupEditTitle => 'Business details';

  @override
  String get setupTradeLabel => 'What kind of work do you do?';

  @override
  String get setupNameLabel => 'Business name';

  @override
  String get setupNameRequired => 'Please enter your business name';

  @override
  String setupNameTooLong(int max) {
    return 'Keep the name under $max characters';
  }

  @override
  String get setupCountryLabel => 'Country and currency';

  @override
  String get setupVatRegistered => 'VAT registered';

  @override
  String get setupVatRegisteredHint =>
      'Adds VAT to your prices and your VAT number to invoices.';

  @override
  String get setupVatNumberLabel => 'VAT number';

  @override
  String get setupVatNumberRequired => 'Please enter your VAT number';

  @override
  String get setupVatRateLabel => 'Usual rate';

  @override
  String get setupAddressLabel => 'Business address';

  @override
  String get setupEmailLabel => 'Email';

  @override
  String get setupPhoneLabel => 'Phone';

  @override
  String get setupPaymentLabel => 'Payment details';

  @override
  String get setupPaymentHint =>
      'Printed on invoices, e.g. your IBAN or a payment link.';

  @override
  String get setupPrivacyNote =>
      'No account and no ads. Your data stays on this phone.';

  @override
  String get setupStart => 'Start';

  @override
  String get countryIE => 'Ireland';

  @override
  String get countryGB => 'United Kingdom';

  @override
  String get countryDE => 'Germany';

  @override
  String get countryAT => 'Austria';

  @override
  String get countryNL => 'Netherlands';

  @override
  String get countryBE => 'Belgium';

  @override
  String get countryFR => 'France';

  @override
  String get countryES => 'Spain';

  @override
  String get countryPT => 'Portugal';

  @override
  String get countryIT => 'Italy';

  @override
  String get countryPL => 'Poland';

  @override
  String get countrySE => 'Sweden';

  @override
  String get countryDK => 'Denmark';

  @override
  String get countryFI => 'Finland';

  @override
  String get countryUS => 'United States';

  @override
  String get countryCA => 'Canada';

  @override
  String get countryAU => 'Australia';

  @override
  String get clientPickTitle => 'Choose a client';

  @override
  String get clientNew => 'New client';

  @override
  String get clientEdit => 'Edit client';

  @override
  String get clientSearchHint => 'Search clients';

  @override
  String get clientsEmptyTitle => 'No clients yet';

  @override
  String get clientsEmptyMessage =>
      'Add the people and companies you work for.';

  @override
  String get clientsNoResults => 'No client matches your search';

  @override
  String get clientNameLabel => 'Name or company';

  @override
  String get clientNameRequired => 'Please enter a name';

  @override
  String clientNameTooLong(int max) {
    return 'Keep the name under $max characters';
  }

  @override
  String get clientEmailLabel => 'Email';

  @override
  String get clientEmailInvalid => 'This email address does not look right';

  @override
  String get clientPhoneLabel => 'Phone';

  @override
  String get clientAddressLabel => 'Address';

  @override
  String get clientVatLabel => 'Client VAT number (optional)';

  @override
  String get clientVatHint =>
      'For business clients. Needed for reverse-charge invoices.';

  @override
  String get lineAddTitle => 'Add a line';

  @override
  String get lineBlank => 'Blank line';

  @override
  String get lineEditTitle => 'Line';

  @override
  String get lineDescription => 'Description';

  @override
  String get lineDescriptionRequired => 'Every line needs a description';

  @override
  String get lineQuantity => 'Quantity';

  @override
  String get lineQuantityRequired => 'Enter a quantity above zero';

  @override
  String get lineUnit => 'Unit';

  @override
  String get linePrice => 'Unit price';

  @override
  String get lineVat => 'VAT';

  @override
  String lineAmount(String amount) {
    return 'Amount $amount';
  }

  @override
  String get editorSaveAndPreview => 'Save and preview';

  @override
  String get editorChooseClient => 'Choose a client';

  @override
  String get editorClientLabel => 'Client';

  @override
  String get editorClientRequired => 'Choose who this is for';

  @override
  String get editorLinesRequired => 'Add at least one line';

  @override
  String get editorAddLine => 'Add a line';

  @override
  String get editorAddFromList => 'Add from price list';

  @override
  String get editorSwipeHint =>
      'Tap a line to change it, swipe left to remove it.';

  @override
  String get editorDueDate => 'Payment due';

  @override
  String get editorValidUntil => 'Valid until';

  @override
  String get editorDeposit => 'Deposit';

  @override
  String get editorNone => 'None';

  @override
  String get editorNotes => 'Notes';

  @override
  String get editorNotesHint => 'Terms, what is included, thank-you note…';

  @override
  String get totalsSubtotal => 'Subtotal';

  @override
  String totalsVat(String rate) {
    return 'VAT $rate';
  }

  @override
  String totalsDeposit(int percent) {
    return 'Deposit requested ($percent %)';
  }

  @override
  String get totalsTotal => 'Total';

  @override
  String get pdfNumber => 'No.';

  @override
  String get pdfIssued => 'Issued';

  @override
  String get pdfDue => 'Due';

  @override
  String get pdfValidUntil => 'Valid until';

  @override
  String get pdfBillTo => 'Bill to';

  @override
  String get pdfPreparedFor => 'Prepared for';

  @override
  String get pdfDescription => 'Description';

  @override
  String get pdfQuantity => 'Qty';

  @override
  String get pdfUnitPrice => 'Unit price';

  @override
  String get pdfAmount => 'Amount';

  @override
  String get pdfVat => 'VAT';

  @override
  String get pdfDeposit => 'Deposit';

  @override
  String get pdfVatNumber => 'VAT no.';

  @override
  String get pdfPaymentDetails => 'Payment details';

  @override
  String get pdfReverseCharge =>
      'Reverse charge: VAT to be accounted for by the recipient (Article 196, Directive 2006/112/EC).';

  @override
  String get pdfFooter => 'Made with TradeBill';

  @override
  String previewSend(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Send invoice',
      'creditNote': 'Issue credit note',
      'other': 'Send estimate',
    });
    return '$_temp0';
  }

  @override
  String get previewShareAgain => 'Share again';

  @override
  String get previewMarkPaid => 'Mark as paid';

  @override
  String get previewToInvoice => 'Turn into invoice';

  @override
  String get previewMarkAccepted => 'Mark as accepted';

  @override
  String get previewVoid => 'Void';

  @override
  String previewVoidTitle(String number) {
    return 'Void $number?';
  }

  @override
  String get previewVoidMessage =>
      'It stays in your records, marked void, so your numbering has no gaps. This cannot be undone.';

  @override
  String get settingsBusiness => 'Business';

  @override
  String get settingsBusinessHint => 'Name, address, VAT and payment details';

  @override
  String get homeSearchHint => 'Search by client or number';

  @override
  String get previewRemind => 'Send payment reminder';

  @override
  String get previewDuplicate => 'Duplicate';

  @override
  String shareSubject(String kind, String number, String business) {
    return '$kind $number from $business';
  }

  @override
  String shareMessage(
    String client,
    String kind,
    String number,
    String amount,
    String business,
  ) {
    return 'Hello $client,\n\nPlease find attached $kind $number for $amount.\n\nKind regards,\n$business';
  }

  @override
  String shareReminderSubject(String number) {
    return 'Payment reminder: invoice $number';
  }

  @override
  String shareReminderMessage(
    String client,
    String number,
    String amount,
    String due,
    String business,
  ) {
    return 'Hello $client,\n\nThis is a friendly reminder that invoice $number for $amount was due on $due. You will find the payment details on the attached invoice.\n\nIf you have already paid, thank you, and please ignore this message.\n\nKind regards,\n$business';
  }

  @override
  String get itemsTitle => 'Price list';

  @override
  String get itemsHint => 'Your services and materials, ready to add';

  @override
  String get itemsNew => 'New item';

  @override
  String get itemsEdit => 'Edit item';

  @override
  String get itemsEmptyTitle => 'Your price list is empty';

  @override
  String get itemsEmptyMessage =>
      'Add the jobs and materials you charge for most. They appear when you add a line.';

  @override
  String get itemsMine => 'Your price list';

  @override
  String get itemsSuggested => 'Suggestions';

  @override
  String get lineSaveToItems => 'Save to my price list';

  @override
  String get editorDiscount => 'Discount';

  @override
  String get editorDiscountInvalid => '0–100';

  @override
  String totalsDiscount(String rate) {
    return 'Discount $rate';
  }

  @override
  String get pdfDiscount => 'Discount';

  @override
  String get pdfSigned => 'Signed';

  @override
  String get brandingTitle => 'Logo and signature';

  @override
  String get brandingLogo => 'Logo';

  @override
  String get brandingLogoHint => 'Shown at the top of your documents';

  @override
  String get brandingLogoUnreadable =>
      'That image could not be read. Try a PNG or JPG.';

  @override
  String get brandingSignature => 'Signature';

  @override
  String get brandingSignatureHint => 'Printed at the end of your documents';

  @override
  String get brandingSignatureTitle => 'Sign here';

  @override
  String get brandingSignatureDrawHint =>
      'Draw your signature with your finger.';

  @override
  String get brandingSignatureClear => 'Clear';

  @override
  String get navReports => 'Reports';

  @override
  String reportsYear(String year) {
    return '$year';
  }

  @override
  String get reportsPaid => 'Paid';

  @override
  String get reportsInvoiced => 'Invoiced';

  @override
  String get reportsVat => 'VAT charged';

  @override
  String get reportsByMonth => 'Money in by month';

  @override
  String reportsWinRate(int percent) {
    return '$percent % of estimates won';
  }

  @override
  String reportsWinRateDetail(int won, int sent) {
    return '$won of $sent sent';
  }

  @override
  String get reportsTopClients => 'Top clients';

  @override
  String get reportsNothingYet => 'Nothing invoiced this year yet.';

  @override
  String reportsExport(String year) {
    return 'Export $year invoices (CSV)';
  }

  @override
  String reportsExportSubject(String year, String business) {
    return 'Invoices $year, $business';
  }

  @override
  String get reportsExportHint =>
      'For your accountant or a spreadsheet. Works with Excel, Google Sheets and Numbers.';

  @override
  String get playUpdateReady => 'A new version of TradeBill is ready.';

  @override
  String get playUpdateRestart => 'Restart';

  @override
  String get playUpdateLater => 'Later';

  @override
  String get privacyLocalOnly => 'Your data stays on this phone';

  @override
  String get privacyLocalOnlyHint =>
      'No account, no ads, no tracking. TradeBill sends nothing to us. Make a backup in Settings to keep a copy.';

  @override
  String get setupTradeHint =>
      'We’ll load a ready list of jobs and materials for your trade. You can change every price later.';

  @override
  String get setupBusinessTitle => 'Your business';

  @override
  String get setupBusinessHint =>
      'This is printed on every estimate and invoice.';

  @override
  String get setupContactTitle => 'How clients reach and pay you';

  @override
  String get setupContactHint =>
      'All optional. You can add these any time in Settings.';

  @override
  String get setupContinue => 'Continue';

  @override
  String setupStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get setupBusinessGroup => 'Business';

  @override
  String get setupVatGroup => 'VAT';

  @override
  String get setupContactGroup => 'Contact';

  @override
  String get setupNameHint => 'e.g. Murphy Plumbing';

  @override
  String setupVatNumberHint(String country) {
    return 'e.g. ${country}1234567X';
  }

  @override
  String setupCountryVat(String rate) {
    return 'VAT $rate';
  }

  @override
  String get setupPaymentFieldLabel => 'Bank details or payment link';

  @override
  String get setupPaymentFieldHint => 'IBAN, account name, or a pay link';

  @override
  String get lineUnitHint => 'h, m², pcs';

  @override
  String get paymentRecordTitle => 'Record payment';

  @override
  String paymentBalance(String amount) {
    return 'Still owed: $amount';
  }

  @override
  String get paymentAmount => 'Amount received';

  @override
  String get paymentAmountRequired => 'Enter the amount you received';

  @override
  String get paymentDate => 'Received on';

  @override
  String get paymentNote => 'Reference';

  @override
  String get paymentNoteHint => 'Optional, e.g. bank reference';

  @override
  String get paymentBank => 'Bank transfer';

  @override
  String get paymentCard => 'Card';

  @override
  String get paymentCash => 'Cash';

  @override
  String get paymentOther => 'Other';

  @override
  String get paymentMoreThanBalance => 'This is more than what is owed.';

  @override
  String get paymentRecordFull => 'Mark as paid in full';

  @override
  String get paymentRecordPart => 'Record part payment';

  @override
  String paymentPaidOf(String paid, String total) {
    return '$paid of $total paid';
  }

  @override
  String paymentLeft(String amount) {
    return '$amount left';
  }

  @override
  String get paymentHistory => 'Payments';

  @override
  String get paymentRemove => 'Remove payment';

  @override
  String get pdfAmountPaid => 'Paid';

  @override
  String get pdfBalanceDue => 'Balance due';

  @override
  String get statusPartlyPaid => 'Part paid';

  @override
  String get defaultsTitle => 'Invoices & estimates';

  @override
  String get defaultsPaymentTerms => 'Invoices are due';

  @override
  String get defaultsEstimateValid => 'Estimates are valid for';

  @override
  String get defaultsOnReceipt => 'On receipt';

  @override
  String defaultsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get defaultsInvoiceNotes => 'Note on every invoice';

  @override
  String get defaultsInvoiceNotesHint => 'e.g. Thank you for your business!';

  @override
  String get defaultsEstimateNotes => 'Note on every estimate';

  @override
  String get defaultsEstimateNotesHint =>
      'e.g. Price includes parts and labour.';

  @override
  String get styleTitle => 'Document look';

  @override
  String get styleClassic => 'Classic';

  @override
  String get styleBold => 'Bold';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String get styleAccent => 'Accent colour';

  @override
  String styleAccentNumber(int number) {
    return 'Colour $number';
  }

  @override
  String get clientStatement => 'Statement';

  @override
  String get clientNewInvoice => 'New invoice';

  @override
  String get clientDocuments => 'Estimates and invoices';

  @override
  String get clientNoDocuments => 'Nothing for this client yet.';

  @override
  String get clientOwes => 'Owes you';

  @override
  String clientInvoicedTotal(String amount) {
    return '$amount invoiced in total';
  }

  @override
  String get statementTitle => 'Statement';

  @override
  String get statementDate => 'Date';

  @override
  String get statementTo => 'Statement for';

  @override
  String get statementInvoice => 'Invoice';

  @override
  String get statementTotalOwed => 'Total owed';

  @override
  String statementOverdue(String amount) {
    return '$amount overdue';
  }

  @override
  String get statementNothingOwed => 'No invoices yet.';

  @override
  String statementSubject(String business) {
    return 'Statement of account from $business';
  }

  @override
  String statementMessage(String client, String amount, String business) {
    return 'Hello $client,\n\nPlease find your statement of account attached. The balance now owed is $amount.\n\nThank you,\n$business';
  }

  @override
  String get repeatMenu => 'Repeat invoice';

  @override
  String get repeatTitle => 'Repeat this invoice';

  @override
  String get repeatHint =>
      'A draft copy appears on the date, ready for you to check and send.';

  @override
  String get repeatOff => 'Don’t repeat';

  @override
  String get repeatMonthly => 'Every month';

  @override
  String get repeatQuarterly => 'Every 3 months';

  @override
  String get repeatYearly => 'Every year';

  @override
  String repeatEveryMonths(int count) {
    return 'Every $count months';
  }

  @override
  String repeatNext(String schedule, String date) {
    return '$schedule · next copy $date';
  }

  @override
  String repeatMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repeating invoices are ready to send',
      one: '1 repeating invoice is ready to send',
    );
    return '$_temp0';
  }

  @override
  String get docCreditNote => 'Credit note';

  @override
  String get statusIssued => 'Issued';

  @override
  String get statusCredited => 'Credited';

  @override
  String get creditNoteCreate => 'Credit note';

  @override
  String get pdfCreditFor => 'For invoice';

  @override
  String get pdfReference => 'Your ref.';

  @override
  String get pdfCredited => 'Credited';

  @override
  String get lineDiscount => 'Discount';

  @override
  String get editorReference => 'Your client’s reference';

  @override
  String get editorReferenceHint => 'PO or job number (optional)';

  @override
  String get numberingTitle => 'Numbering';

  @override
  String numberingPrefix(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Invoice prefix',
      'creditNote': 'Credit note prefix',
      'other': 'Estimate prefix',
    });
    return '$_temp0';
  }

  @override
  String get numberingPrefixInvalid => 'Letters and digits, up to 10';

  @override
  String get numberingNext => 'Next number';

  @override
  String get numberingUsed => 'Already used';

  @override
  String numberingExample(String example) {
    return 'Next invoice: $example';
  }

  @override
  String get paperTitle => 'Paper size';

  @override
  String get paperLetter => 'US Letter';

  @override
  String get receiptShare => 'Send receipt';

  @override
  String get receiptTitle => 'Receipt';

  @override
  String get receiptFrom => 'Received from';

  @override
  String get receiptMethod => 'Paid by';

  @override
  String get receiptForInvoice => 'For invoice';

  @override
  String get receiptPaidToDate => 'Paid to date';

  @override
  String get receiptThanks => 'Thank you for your payment.';

  @override
  String receiptSubject(String number, String business) {
    return 'Receipt $number from $business';
  }

  @override
  String receiptMessage(
    String client,
    String amount,
    String invoice,
    String business,
  ) {
    return 'Hello $client,\n\nThank you for your payment of $amount for invoice $invoice. Your receipt is attached.\n\nKind regards,\n$business';
  }

  @override
  String reminderOverdueTitle(String number) {
    return '$number is overdue';
  }

  @override
  String reminderOverdueBody(String client, String amount) {
    return '$client still owes $amount. Tap to send a reminder.';
  }

  @override
  String reminderRepeatTitle(String client) {
    return 'Invoice for $client is due';
  }

  @override
  String get reminderRepeatBody =>
      'Your repeating invoice is ready to check and send.';

  @override
  String get remindersTitle => 'Payment reminders';

  @override
  String get remindersHint =>
      'A notification the morning after an invoice falls due';

  @override
  String get remindersDenied =>
      'Notifications are off for TradeBill in your phone settings.';

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Good morning',
      'afternoon': 'Good afternoon',
      'other': 'Good evening',
    });
    return '$_temp0';
  }

  @override
  String get homeNewInvoice => 'New invoice';

  @override
  String homeOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count overdue',
      one: '1 overdue',
    );
    return '$_temp0';
  }

  @override
  String get homeShortcutPayment => 'Payment';

  @override
  String get homeShortcutClient => 'Client';

  @override
  String get homeNothingOwed => 'No unpaid invoices right now.';

  @override
  String get homePickInvoice => 'Which invoice was paid?';

  @override
  String get homePaymentSaved => 'Payment saved';

  @override
  String get editorTabEdit => 'Edit';

  @override
  String get editorTabPreview => 'Preview';

  @override
  String get editorSave => 'Save';

  @override
  String get editorItems => 'Items';

  @override
  String get editorNumberLater => 'Number given when saved';

  @override
  String get editorReferenceShort => 'PO number';

  @override
  String detailDueOn(String date) {
    return 'due $date';
  }

  @override
  String detailStillOwes(String client) {
    return '$client still owes';
  }

  @override
  String detailOfTotal(String total, String paid) {
    return 'of $total · $paid received';
  }

  @override
  String get detailOpenPdf => 'Open';

  @override
  String get activityTitle => 'Activity';

  @override
  String get activityCreated => 'Created';

  @override
  String get activityFromEstimate => 'Made from an estimate';

  @override
  String get activitySent => 'Sent';

  @override
  String activityReceived(String amount, String method) {
    return '$amount received · $method';
  }

  @override
  String activityCredited(String amount, String note) {
    return '$amount credited · $note';
  }

  @override
  String get activityDue => 'Due';

  @override
  String get setupLookTitle => 'Pick your look';

  @override
  String get setupLookHint =>
      'Every invoice and estimate uses it. You can change it any time.';

  @override
  String get playUpdateRequiredTitle => 'Update required';

  @override
  String get playUpdateRequiredBody =>
      'This version has a problem that is fixed in the new one. Your invoices and clients are safe on this phone. Update to carry on.';

  @override
  String get playUpdateRequiredButton => 'Update now';

  @override
  String get signAction => 'Client signs';

  @override
  String get signTitle => 'Client signature';

  @override
  String signStatement(String number, String total) {
    return 'I accept estimate $number for $total, as written.';
  }

  @override
  String get signName => 'Full name';

  @override
  String get signHere => 'Sign here with your finger';

  @override
  String get signAccept => 'Accept and sign';

  @override
  String activitySigned(String name) {
    return 'Signed by $name';
  }

  @override
  String get pdfLabourIncluded => 'Of which labour';

  @override
  String get pdfLabourIncluded35a => 'Labour costs included (§ 35a EStG)';

  @override
  String get pdfScanToPay => 'Scan to pay';

  @override
  String get pdfAcceptedBy => 'Accepted and signed by';

  @override
  String get lineLabour => 'Labour (work time)';

  @override
  String get lineLabourHint =>
      'Shown apart on the invoice. In Germany, clients can deduct it from tax.';

  @override
  String get setupVatExemptLabel => 'Note when no VAT is charged';

  @override
  String get setupVatExemptHint => 'e.g. VAT exempt as a small business';

  @override
  String get setupIbanLabel => 'IBAN';

  @override
  String get setupIbanInvalid =>
      'This IBAN doesn’t look right. Check for a typing mistake.';

  @override
  String get setupBicLabel => 'BIC (optional)';

  @override
  String get setupBicHint => 'Only needed outside the EU';

  @override
  String get setupBicInvalid => 'A BIC is 8 or 11 letters and digits.';

  @override
  String get setupIbanQrHint =>
      'With your IBAN, euro invoices get a QR code that clients scan in their banking app to pay the exact amount.';

  @override
  String get taxGeneric => 'Tax';

  @override
  String get clientsStatCount => 'Clients';

  @override
  String get clientsFilterOwing => 'Owe you';

  @override
  String get clientsSort => 'Sort';

  @override
  String get clientsSortName => 'Name';

  @override
  String get clientsSortOwed => 'Owes most';

  @override
  String get clientsSortRecent => 'Recent work';

  @override
  String clientWorkSummary(int invoices, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      invoices,
      locale: localeName,
      other: '$invoices invoices',
      one: '1 invoice',
      zero: 'No invoices',
    );
    return '$_temp0 · last $date';
  }

  @override
  String get clientPaidUp => 'Paid up';

  @override
  String get clientCall => 'Call';

  @override
  String get clientMail => 'Email';

  @override
  String get clientMap => 'Map';

  @override
  String get clientCopied => 'Copied';

  @override
  String get clientDetailsTitle => 'Details';

  @override
  String clientPaidAmount(String amount) {
    return '$amount paid';
  }

  @override
  String get clientOpenEstimates => 'Open estimates';

  @override
  String clientEstimateSummary(int estimates, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      estimates,
      locale: localeName,
      other: '$estimates estimates',
      one: '1 estimate',
    );
    return '$_temp0 · last $date';
  }

  @override
  String get withholdingTax => 'Withholding tax';

  @override
  String get editorWithholdingInvalid => '0–50';

  @override
  String get setupWithholdingLabel => 'Usual withholding tax (%)';

  @override
  String get setupWithholdingHint =>
      'Income tax business clients keep back from your invoices and pay for you. New invoices start with it; 0 = none.';

  @override
  String pricesIncludeTax(String tax) {
    return 'Prices include $tax';
  }

  @override
  String pricesIncludeTaxHint(String tax) {
    return 'For selling to consumers: the $tax is taken out of the prices you type instead of added on.';
  }

  @override
  String get pdfIncluded => 'incl.';

  @override
  String get navExpenses => 'Expenses';

  @override
  String get expensesEmptyTitle => 'No expenses yet';

  @override
  String get expensesEmptyMessage =>
      'Add receipts as you buy: materials, fuel, tools. Profit and the VAT you get back are worked out for you.';

  @override
  String get expenseNew => 'New expense';

  @override
  String get expenseEdit => 'Expense';

  @override
  String get expenseDate => 'Date';

  @override
  String get expenseSupplier => 'Paid to';

  @override
  String get expenseSupplierHint => 'Shop or company';

  @override
  String get expenseDescription => 'What for';

  @override
  String get expenseDescriptionHint => 'e.g. copper pipe, 15 mm';

  @override
  String get expenseCategory => 'Kind';

  @override
  String get expenseAmount => 'Amount paid';

  @override
  String expenseVat(String tax) {
    return '$tax on the receipt';
  }

  @override
  String get expenseVatHint => 'Tap a rate to work it out from the amount';

  @override
  String get expenseReceipt => 'Receipt';

  @override
  String get expenseTakePhoto => 'Take photo';

  @override
  String get expenseChoosePhoto => 'From gallery';

  @override
  String get expenseRemovePhoto => 'Remove photo';

  @override
  String get expensePhotoFailed => 'Couldn\'t get the photo';

  @override
  String get expenseAmountRequired => 'Enter what you paid';

  @override
  String get expenseVatTooHigh => 'Must be less than the amount';

  @override
  String get expenseNameRequired => 'Enter who was paid or what for';

  @override
  String get expenseDeleteTitle => 'Delete this expense?';

  @override
  String get expenseDeleteMessage =>
      'The expense and its receipt photo are removed from this phone.';

  @override
  String expensesYearTotal(String year) {
    return 'Spent in $year';
  }

  @override
  String get expenseCatMaterials => 'Materials';

  @override
  String get expenseCatTools => 'Tools';

  @override
  String get expenseCatFuel => 'Fuel';

  @override
  String get expenseCatVehicle => 'Vehicle';

  @override
  String get expenseCatPhone => 'Phone & internet';

  @override
  String get expenseCatOffice => 'Office';

  @override
  String get expenseCatInsurance => 'Insurance';

  @override
  String get expenseCatTravel => 'Travel';

  @override
  String get expenseCatOther => 'Other';

  @override
  String get reportsExpenses => 'Expenses';

  @override
  String get reportsProfit => 'Profit';

  @override
  String get reportsVatDue => 'VAT to pay';

  @override
  String get reportsProfitHint =>
      'Invoiced without VAT, less expenses. Before income tax.';

  @override
  String reportsExportExpenses(String year) {
    return 'Export $year expenses (CSV)';
  }

  @override
  String get distanceKm => 'km';

  @override
  String get distanceMiles => 'mi';

  @override
  String get expenseCatMileage => 'Mileage';

  @override
  String get expenseDistance => 'Distance';

  @override
  String get expenseDistanceRequired => 'Enter the distance';

  @override
  String expenseTripRate(String unit) {
    return 'Rate per $unit';
  }

  @override
  String expenseTripTotal(String amount) {
    return 'Claimed: $amount';
  }

  @override
  String get expenseTripPurpose => 'Trip';

  @override
  String get expenseTripHint => 'e.g. Site visit, Main St and back';

  @override
  String setupMileageLabel(String unit) {
    return 'Mileage rate per $unit';
  }

  @override
  String get setupMileageHint =>
      'For trips in your own vehicle. A starting point: check this year\'s official rate.';

  @override
  String get timeTitle => 'Time';

  @override
  String get timeStart => 'Start timer';

  @override
  String get timeStop => 'Stop';

  @override
  String get timeWorkingOn => 'What are you working on?';

  @override
  String get timeClient => 'Client';

  @override
  String get timeNoClient => 'No client';

  @override
  String get timeAdd => 'Add time';

  @override
  String get timeAddTitle => 'Time worked';

  @override
  String get timeHours => 'Hours';

  @override
  String get timeHoursInvalid => 'Enter the hours worked';

  @override
  String get timeToBill => 'Not billed yet';

  @override
  String get timeBilled => 'Billed';

  @override
  String get timeBillButton => 'Create invoice';

  @override
  String get timeHourlyRate => 'Hourly rate';

  @override
  String get timeEmptyTitle => 'No time logged yet';

  @override
  String get timeEmptyMessage =>
      'Start the timer when a job starts and stop it when you leave. The hours become an invoice in one tap.';

  @override
  String timeLine(String date) {
    return 'Work on $date';
  }

  @override
  String get timeDeleteTitle => 'Delete this time?';

  @override
  String get timeUnit => 'h';

  @override
  String timeTotalHours(String hours) {
    return '$hours h';
  }
}
