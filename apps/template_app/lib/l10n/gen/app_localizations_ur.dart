// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'فلٹر کِٹ';

  @override
  String get navNotes => 'نوٹس';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get notesTitle => 'نوٹس';

  @override
  String get notesSearchHint => 'نوٹس تلاش کریں';

  @override
  String get notesEmptyTitle => 'ابھی کوئی نوٹ نہیں';

  @override
  String get notesEmptyMessage =>
      'آپ کے نوٹس اسی فون پر رہتے ہیں اور انٹرنیٹ کے بغیر چلتے ہیں۔';

  @override
  String get notesNoResults => 'تلاش سے کچھ نہیں ملا';

  @override
  String get noteNew => 'نیا نوٹ';

  @override
  String get noteEdit => 'نوٹ بدلیں';

  @override
  String get noteUntitled => 'بے عنوان';

  @override
  String get noteTitleLabel => 'عنوان';

  @override
  String get noteBodyLabel => 'کچھ لکھیں…';

  @override
  String get noteSaved => 'نوٹ محفوظ ہو گیا';

  @override
  String get noteDeleted => 'نوٹ مٹا دیا گیا';

  @override
  String get noteDeleteTitle => 'یہ نوٹ مٹا دیں؟';

  @override
  String get noteDeleteMessage => 'یہ واپس نہیں ہو سکے گا۔';

  @override
  String get noteTitleRequired => 'نوٹ کا عنوان لکھیں';

  @override
  String noteTitleTooLong(int max) {
    return 'عنوان $max حروف سے کم رکھیں';
  }

  @override
  String get actionSave => 'محفوظ کریں';

  @override
  String get actionDelete => 'مٹائیں';

  @override
  String get actionCancel => 'رہنے دیں';

  @override
  String get actionRetry => 'دوبارہ کوشش کریں';

  @override
  String get actionRefresh => 'تازہ کریں';

  @override
  String get errorGeneric => 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get errorOffline => 'انٹرنیٹ نہیں ہے۔ کنکشن دیکھیں۔';

  @override
  String get errorTimeout => 'سرور جواب دینے میں دیر کر رہا ہے۔';

  @override
  String get errorServer => 'سرور میں مسئلہ ہے۔ تھوڑی دیر بعد کوشش کریں۔';

  @override
  String get errorSession => 'آپ کا سیشن ختم ہو گیا۔ دوبارہ لاگ اِن کریں۔';

  @override
  String get errorNotFound => 'یہ چیز اب موجود نہیں۔';

  @override
  String get errorConflict =>
      'یہ کسی اور ڈیوائس پر بدلا گیا۔ تازہ کر کے دوبارہ کوشش کریں۔';

  @override
  String get errorStorage => 'اس فون پر محفوظ نہیں ہو سکا۔ کیا جگہ بھر گئی ہے؟';

  @override
  String get errorValidation => 'نشان زدہ خانے دیکھیں۔';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsAppearance => 'شکل و صورت';

  @override
  String get settingsTheme => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'گہرا';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get languageSystem => 'سسٹم';

  @override
  String get settingsData => 'ڈیٹا';

  @override
  String get dataModeOffline => 'آف لائن — ڈیٹا اسی فون پر';

  @override
  String get dataModeOnline => 'آن لائن — ڈیٹا سرور پر';

  @override
  String get dataModeHybrid => 'ہائبرڈ — آف لائن چلے، نیٹ آنے پر سنک';

  @override
  String get syncNow => 'ابھی سنک کریں';

  @override
  String get syncNever => 'ابھی سنک نہیں ہوا';

  @override
  String get syncInProgress => 'سنک ہو رہا ہے…';

  @override
  String syncLastAt(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'yMMMd Hm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'آخری سنک $timeString';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تبدیلیاں باقی',
      one: '1 تبدیلی باقی',
      zero: 'سب تبدیلیاں سنک ہو گئیں',
    );
    return '$_temp0';
  }

  @override
  String get offlineBannerOnline =>
      'آپ آف لائن ہیں۔ کچھ کاموں کے لیے انٹرنیٹ چاہیے۔';

  @override
  String get offlineBannerHybrid =>
      'آپ آف لائن ہیں۔ تبدیلیاں محفوظ ہیں اور بعد میں سنک ہو جائیں گی۔';

  @override
  String get settingsAccount => 'اکاؤنٹ';

  @override
  String get settingsBackup => 'بیک اپ';

  @override
  String get loginTitle => 'سائن اِن';

  @override
  String get loginEmail => 'ای میل';

  @override
  String get loginEmailInvalid => 'درست ای میل لکھیں';

  @override
  String get loginPassword => 'پاس ورڈ';

  @override
  String get loginPasswordRequired => 'اپنا پاس ورڈ لکھیں';

  @override
  String get loginSubmit => 'سائن اِن';

  @override
  String get loginWrongCredentials => 'ای میل یا پاس ورڈ غلط ہے۔';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get signOutTitle => 'سائن آؤٹ کریں؟';

  @override
  String get signOutMessage =>
      'ایپ استعمال کرنے کے لیے دوبارہ سائن اِن کرنا ہوگا۔';

  @override
  String get onboarding1Title => 'تیز اور آسان';

  @override
  String get onboarding1Body => 'ہر چیز بس ایک ٹیپ کی دوری پر۔';

  @override
  String get onboarding2Title => 'انٹرنیٹ کے بغیر بھی';

  @override
  String get onboarding2Body =>
      'آف لائن کام جاری رکھیں۔ آپ کا ڈیٹا ڈیوائس پر محفوظ ہے۔';

  @override
  String get onboarding3Title => 'آپ کا اور نجی';

  @override
  String get onboarding3Body => 'آپ کا ڈیٹا محفوظ اور آپ کے اختیار میں ہے۔';

  @override
  String get onboardingSkip => 'چھوڑیں';

  @override
  String get onboardingNext => 'اگلا';

  @override
  String get onboardingStart => 'شروع کریں';

  @override
  String get backupExport => 'فائل میں بیک اپ';

  @override
  String get backupExportHint =>
      'سارا ڈیٹا محفوظ کریں اور فائل سنبھال کر رکھیں۔';

  @override
  String get backupRestore => 'فائل سے واپس لائیں';

  @override
  String get backupRestoreHint => 'اس ڈیوائس کا ڈیٹا بیک اپ سے بدل دیں۔';

  @override
  String get backupRestoreTitle => 'سارا ڈیٹا بدل دیں؟';

  @override
  String get backupRestoreMessage =>
      'اس ڈیوائس کی ہر چیز بیک اپ سے بدل جائے گی۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String backupRestored(int rows) {
    return '$rows ریکارڈ واپس آ گئے';
  }

  @override
  String get updateRequiredTitle => 'اپ ڈیٹ ضروری ہے';

  @override
  String get updateRequiredMessage =>
      'یہ ورژن اب نہیں چلتا۔ جاری رکھنے کے لیے اپ ڈیٹ کریں۔';

  @override
  String get updateNow => 'اپ ڈیٹ';

  @override
  String get updateAvailable => 'نیا ورژن آ گیا ہے';

  @override
  String get updateLater => 'بعد میں';

  @override
  String get settingsSecurity => 'حفاظت';

  @override
  String get settingsNotifications => 'اطلاعات';

  @override
  String get appLockSwitch => 'فنگر پرنٹ یا چہرے سے لاک';

  @override
  String get appLockHint =>
      'ایپ کھلنے پر یا 30 سیکنڈ بعد واپس آنے پر ان لاک مانگیں۔';

  @override
  String get appLockUnavailable =>
      'اس ڈیوائس پر فنگر پرنٹ، چہرہ یا پن لاک نہیں ہے۔';

  @override
  String get appLockTitle => 'ایپ لاک ہے';

  @override
  String get appLockUnlock => 'ان لاک کریں';

  @override
  String get appLockReason => 'جاری رکھنے کے لیے ان لاک کریں';

  @override
  String get notificationsAllow => 'اطلاعات کی اجازت دیں';

  @override
  String get notificationsAllowed => 'اطلاعات آن ہیں';

  @override
  String get notificationsDenied =>
      'اطلاعات بند ہیں۔ سسٹم سیٹنگز سے آن کر سکتے ہیں۔';

  @override
  String get notificationsTest => 'آزمائشی یاد دہانی بھیجیں';

  @override
  String get notificationsTestHint =>
      '5 سیکنڈ میں آئے گی، چاہے ایپ بند کر دیں۔';

  @override
  String get notificationsTestScheduled =>
      'یاد دہانی 5 سیکنڈ بعد کے لیے لگ گئی';

  @override
  String get notificationsTestTitle => 'کام کر رہا ہے!';

  @override
  String get notificationsTestBody => 'سیٹنگز کھولنے کے لیے ٹیپ کریں۔';

  @override
  String get deleteAccount => 'اکاؤنٹ ختم کریں';

  @override
  String get deleteAccountTitle => 'اپنا اکاؤنٹ ختم کریں؟';

  @override
  String get deleteAccountMessage =>
      'آپ کا اکاؤنٹ اور اس کا ڈیٹا سرور اور اس ڈیوائس سے ہٹا دیا جائے گا۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String get settingsPrivacy => 'پرائیویسی';

  @override
  String get settingsAbout => 'ایپ کے بارے میں';

  @override
  String get privacyAnalytics => 'استعمال کے اعداد و شمار بھیجیں';

  @override
  String get privacyAnalyticsHint =>
      'گمنام اسکرینز اور کام، ایپ بہتر بنانے کے لیے۔';

  @override
  String get privacyCrashReports => 'خرابی کی رپورٹ بھیجیں';

  @override
  String get privacyCrashReportsHint =>
      'کچھ ٹوٹنے پر تکنیکی تفصیل۔ کوئی ذاتی ڈیٹا نہیں۔';

  @override
  String get aboutPrivacyPolicy => 'پرائیویسی پالیسی';

  @override
  String get aboutTerms => 'استعمال کی شرائط';

  @override
  String get aboutLicenses => 'اوپن سورس لائسنس';

  @override
  String get aboutVersion => 'ورژن';

  @override
  String get reviewSection => 'رائے';

  @override
  String get reviewRateApp => 'ایپ کو ریٹ کریں';

  @override
  String get reviewRateAppHint =>
      'آپ کا ریویو دوسروں کو ایپ ڈھونڈنے میں مدد دیتا ہے';

  @override
  String get notificationsWhy =>
      'ہم نوٹیفکیشن صرف آپ کی اپنی لگائی یاد دہانیوں کے لیے استعمال کرتے ہیں۔ آپ انہیں کبھی بھی بند کر سکتے ہیں۔';

  @override
  String get permissionContinue => 'جاری رکھیں';

  @override
  String get permissionNotNow => 'ابھی نہیں';

  @override
  String get permissionBlocked =>
      'یہ اجازت بند ہے۔ آپ اسے اس ایپ کی سسٹم سیٹنگز میں کھول سکتے ہیں۔';

  @override
  String get permissionOpenSettings => 'سیٹنگز کھولیں';

  @override
  String get debugMenu => 'ڈیولپر مینو';

  @override
  String get debugMenuHint =>
      'سرور، نیٹ ورک لاگ، سنک اور ٹیسٹ ٹولز۔ پروڈکشن بلڈ میں نہیں۔';

  @override
  String get debugBuild => 'بلڈ';

  @override
  String get debugEnvironment => 'انوائرنمنٹ';

  @override
  String get debugDataMode => 'ڈیٹا موڈ';

  @override
  String get debugServer => 'سرور';

  @override
  String get debugBaseUrl => 'API بیس URL';

  @override
  String get debugBaseUrlHint => 'خالی = env فائل والا';

  @override
  String get debugMockServer => 'موک سرور';

  @override
  String get debugMockServerHint =>
      'ہر درخواست کا جواب میموری سے، بیک اینڈ کی ضرورت نہیں';

  @override
  String get debugSave => 'محفوظ کریں';

  @override
  String get debugReset => 'ری سیٹ';

  @override
  String get debugRestartToApply =>
      'محفوظ ہو گیا۔ لاگو کرنے کے لیے ایپ دوبارہ کھولیں۔';

  @override
  String get debugSlowNetwork => 'سست نیٹ ورک (2 سیکنڈ)';

  @override
  String get debugFlakyNetwork => 'کمزور نیٹ ورک (30% ناکام)';

  @override
  String get debugClearMockData => 'موک سرور کا ڈیٹا صاف کریں';

  @override
  String get debugCleared => 'صاف ہو گیا';

  @override
  String get debugNetworkLog => 'نیٹ ورک لاگ';

  @override
  String debugRequestCount(int count) {
    return '$count درخواستیں';
  }

  @override
  String get debugNoRequests => 'ابھی کوئی درخواست نہیں';

  @override
  String get debugClear => 'صاف کریں';

  @override
  String get debugSync => 'سنک';

  @override
  String get debugPending => 'سنک کے انتظار میں';

  @override
  String get debugLastSynced => 'آخری سنک';

  @override
  String get debugNever => 'کبھی نہیں';

  @override
  String get debugSyncNow => 'ابھی سنک کریں';

  @override
  String get debugFlags => 'ریموٹ کنفگ';

  @override
  String get debugNoFlags => 'کوئی فلیگ نہیں';

  @override
  String get debugRefresh => 'تازہ کریں';

  @override
  String get debugTools => 'ٹولز';

  @override
  String get debugTestNotification => 'ٹیسٹ نوٹیفکیشن دکھائیں';

  @override
  String get debugTestCrash => 'ٹیسٹ کریش رپورٹ بھیجیں';

  @override
  String get debugTestCrashSent =>
      'ٹیسٹ کریش رپورٹ بھیج دی (اگر کریش رپورٹس آن ہیں)';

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
  String get homeOutstanding => 'Waiting to be paid';

  @override
  String homePaidIn(String month) {
    return 'Paid in $month';
  }

  @override
  String get homeEmptyTitle => 'No estimates or invoices yet';

  @override
  String get homeEmptyMessage =>
      'Create your first estimate below. It takes about a minute.';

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
}
