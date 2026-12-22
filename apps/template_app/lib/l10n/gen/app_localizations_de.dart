// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'TradeBill';

  @override
  String get navNotes => 'Notizen';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get notesTitle => 'Notizen';

  @override
  String get notesSearchHint => 'Notizen durchsuchen';

  @override
  String get notesEmptyTitle => 'Noch keine Notizen';

  @override
  String get notesEmptyMessage =>
      'Ihre Notizen bleiben auf diesem Gerät und funktionieren ohne Internet.';

  @override
  String get notesNoResults => 'Keine Treffer für Ihre Suche';

  @override
  String get noteNew => 'Neue Notiz';

  @override
  String get noteEdit => 'Notiz bearbeiten';

  @override
  String get noteUntitled => 'Ohne Titel';

  @override
  String get noteTitleLabel => 'Titel';

  @override
  String get noteBodyLabel => 'Schreiben Sie etwas …';

  @override
  String get noteSaved => 'Notiz gespeichert';

  @override
  String get noteDeleted => 'Notiz gelöscht';

  @override
  String get noteDeleteTitle => 'Diese Notiz löschen?';

  @override
  String get noteDeleteMessage => 'Dies kann nicht rückgängig gemacht werden.';

  @override
  String get noteTitleRequired => 'Bitte geben Sie der Notiz einen Titel';

  @override
  String noteTitleTooLong(int max) {
    return 'Der Titel darf höchstens $max Zeichen lang sein';
  }

  @override
  String get actionSave => 'Speichern';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionRetry => 'Erneut versuchen';

  @override
  String get actionRefresh => 'Aktualisieren';

  @override
  String get errorGeneric =>
      'Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.';

  @override
  String get errorOffline =>
      'Sie sind offline. Bitte prüfen Sie Ihre Verbindung.';

  @override
  String get errorTimeout =>
      'Der Server antwortet nicht rechtzeitig. Bitte versuchen Sie es gleich noch einmal.';

  @override
  String get errorServer =>
      'Beim Server ist ein Problem aufgetreten. Bitte versuchen Sie es gleich noch einmal.';

  @override
  String get errorSession =>
      'Ihre Sitzung ist abgelaufen. Bitte melden Sie sich erneut an.';

  @override
  String get errorNotFound => 'Dieser Eintrag existiert nicht mehr.';

  @override
  String get errorConflict =>
      'Dies wurde auf einem anderen Gerät geändert. Aktualisieren Sie und versuchen Sie es erneut.';

  @override
  String get errorStorage =>
      'Speichern auf diesem Gerät nicht möglich. Ist der Speicher voll?';

  @override
  String get errorValidation => 'Bitte prüfen Sie die markierten Felder.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsAppearance => 'Darstellung';

  @override
  String get settingsTheme => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get languageSystem => 'System';

  @override
  String get settingsData => 'Daten';

  @override
  String get dataModeOffline => 'Offline – Daten bleiben auf diesem Gerät';

  @override
  String get dataModeOnline => 'Online – Daten liegen auf dem Server';

  @override
  String get dataModeHybrid =>
      'Hybrid – funktioniert offline, synchronisiert bei Verbindung';

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String get syncNever => 'Noch nicht synchronisiert';

  @override
  String get syncInProgress => 'Wird synchronisiert …';

  @override
  String syncLastAt(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'yMMMd Hm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'Zuletzt synchronisiert $timeString';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen ausstehend',
      one: '1 Änderung ausstehend',
      zero: 'Alle Änderungen synchronisiert',
    );
    return '$_temp0';
  }

  @override
  String get offlineBannerOnline =>
      'Sie sind offline. Einige Aktionen benötigen eine Verbindung.';

  @override
  String get offlineBannerHybrid =>
      'Sie sind offline. Änderungen werden gespeichert und später synchronisiert.';

  @override
  String get settingsAccount => 'Konto';

  @override
  String get settingsBackup => 'Datensicherung';

  @override
  String get loginTitle => 'Anmelden';

  @override
  String get loginEmail => 'E-Mail';

  @override
  String get loginEmailInvalid => 'Geben Sie eine gültige E-Mail-Adresse ein';

  @override
  String get loginPassword => 'Passwort';

  @override
  String get loginPasswordRequired => 'Geben Sie Ihr Passwort ein';

  @override
  String get loginSubmit => 'Anmelden';

  @override
  String get loginWrongCredentials => 'E-Mail oder Passwort ist falsch.';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutTitle => 'Abmelden?';

  @override
  String get signOutMessage =>
      'Sie müssen sich erneut anmelden, um die App zu nutzen.';

  @override
  String get onboarding1Title => 'Schnell und einfach';

  @override
  String get onboarding1Body =>
      'Alles, was Sie brauchen, nur einen Tipp entfernt.';

  @override
  String get onboarding2Title => 'Funktioniert ohne Internet';

  @override
  String get onboarding2Body =>
      'Arbeiten Sie offline weiter. Ihre Daten werden auf dem Gerät gespeichert.';

  @override
  String get onboarding3Title => 'Ihre Daten, privat';

  @override
  String get onboarding3Body =>
      'Ihre Daten bleiben sicher und unter Ihrer Kontrolle.';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingStart => 'Los geht’s';

  @override
  String get backupExport => 'In Datei sichern';

  @override
  String get backupExportHint =>
      'Sichern Sie alle Ihre Daten und bewahren Sie die Datei an einem sicheren Ort auf.';

  @override
  String get backupRestore => 'Aus Datei wiederherstellen';

  @override
  String get backupRestoreHint =>
      'Ersetzt die Daten auf diesem Gerät durch eine Sicherung.';

  @override
  String get backupRestoreTitle => 'Alle Daten ersetzen?';

  @override
  String get backupRestoreMessage =>
      'Alle Daten auf diesem Gerät werden durch die Sicherung ersetzt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String backupRestored(int rows) {
    return '$rows Datensätze wiederhergestellt';
  }

  @override
  String get updateRequiredTitle => 'Update erforderlich';

  @override
  String get updateRequiredMessage =>
      'Diese Version wird nicht mehr unterstützt. Bitte aktualisieren Sie, um fortzufahren.';

  @override
  String get updateNow => 'Aktualisieren';

  @override
  String get updateAvailable => 'Eine neue Version ist verfügbar';

  @override
  String get updateLater => 'Später';

  @override
  String get settingsSecurity => 'Sicherheit';

  @override
  String get settingsNotifications => 'Benachrichtigungen';

  @override
  String get appLockSwitch => 'Mit Fingerabdruck oder Gesicht sperren';

  @override
  String get appLockHint =>
      'Entsperren beim Öffnen der App oder bei Rückkehr nach 30 Sekunden.';

  @override
  String get appLockUnavailable =>
      'Dieses Gerät hat keine Fingerabdruck-, Gesichts- oder PIN-Sperre.';

  @override
  String get appLockTitle => 'App gesperrt';

  @override
  String get appLockUnlock => 'Entsperren';

  @override
  String get appLockReason => 'Zum Fortfahren entsperren';

  @override
  String get notificationsAllow => 'Benachrichtigungen erlauben';

  @override
  String get notificationsAllowed => 'Benachrichtigungen sind aktiviert';

  @override
  String get notificationsDenied =>
      'Benachrichtigungen sind deaktiviert. Sie können sie in den Systemeinstellungen aktivieren.';

  @override
  String get notificationsTest => 'Test-Erinnerung senden';

  @override
  String get notificationsTestHint =>
      'Kommt in 5 Sekunden an, auch wenn Sie die App schließen.';

  @override
  String get notificationsTestScheduled =>
      'Erinnerung in 5 Sekunden eingestellt';

  @override
  String get notificationsTestTitle => 'Es funktioniert!';

  @override
  String get notificationsTestBody => 'Tippen, um die Einstellungen zu öffnen.';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountTitle => 'Ihr Konto löschen?';

  @override
  String get deleteAccountMessage =>
      'Ihr Konto und die zugehörigen Daten werden vom Server und von diesem Gerät entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get settingsPrivacy => 'Datenschutz';

  @override
  String get settingsAbout => 'Über';

  @override
  String get privacyAnalytics => 'Nutzungsstatistiken teilen';

  @override
  String get privacyAnalyticsHint =>
      'Anonyme Angaben zu genutzten Bildschirmen und Aktionen, um die App zu verbessern.';

  @override
  String get privacyCrashReports => 'Absturzberichte senden';

  @override
  String get privacyCrashReportsHint =>
      'Technische Details, wenn etwas schiefgeht. Keine persönlichen Daten.';

  @override
  String get aboutPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get aboutTerms => 'Nutzungsbedingungen';

  @override
  String get aboutLicenses => 'Open-Source-Lizenzen';

  @override
  String get aboutVersion => 'Version';

  @override
  String get reviewSection => 'Feedback';

  @override
  String get reviewRateApp => 'App bewerten';

  @override
  String get reviewRateAppHint =>
      'Eine Bewertung hilft anderen, die App zu finden';

  @override
  String get notificationsWhy =>
      'Wir nutzen Benachrichtigungen nur für Erinnerungen, die Sie selbst einstellen. Sie können sie jederzeit deaktivieren.';

  @override
  String get permissionContinue => 'Weiter';

  @override
  String get permissionNotNow => 'Nicht jetzt';

  @override
  String get permissionBlocked =>
      'Diese Berechtigung ist deaktiviert. Sie können sie in den Systemeinstellungen für diese App erlauben.';

  @override
  String get permissionOpenSettings => 'Einstellungen öffnen';

  @override
  String get debugMenu => 'Entwicklermenü';

  @override
  String get debugMenuHint =>
      'Server, Netzwerkprotokoll, Synchronisierung und Testwerkzeuge. Nicht in Produktions-Builds.';

  @override
  String get debugBuild => 'Build';

  @override
  String get debugEnvironment => 'Umgebung';

  @override
  String get debugDataMode => 'Datenmodus';

  @override
  String get debugServer => 'Server';

  @override
  String get debugBaseUrl => 'API-Basis-URL';

  @override
  String get debugBaseUrlHint => 'Leer = Wert aus der env-Datei';

  @override
  String get debugMockServer => 'Mock-Server';

  @override
  String get debugMockServerHint =>
      'Jede Anfrage aus dem Speicher beantworten, kein Backend nötig';

  @override
  String get debugSave => 'Speichern';

  @override
  String get debugReset => 'Zurücksetzen';

  @override
  String get debugRestartToApply =>
      'Gespeichert. Starten Sie die App neu, um die Änderung zu übernehmen.';

  @override
  String get debugSlowNetwork => 'Langsames Netzwerk (2 s)';

  @override
  String get debugFlakyNetwork => 'Instabiles Netzwerk (30 % Fehler)';

  @override
  String get debugClearMockData => 'Mock-Server-Daten löschen';

  @override
  String get debugCleared => 'Gelöscht';

  @override
  String get debugNetworkLog => 'Netzwerkprotokoll';

  @override
  String debugRequestCount(int count) {
    return '$count Anfragen';
  }

  @override
  String get debugNoRequests => 'Noch keine Anfragen';

  @override
  String get debugClear => 'Leeren';

  @override
  String get debugSync => 'Synchronisierung';

  @override
  String get debugPending => 'Wartet auf Synchronisierung';

  @override
  String get debugLastSynced => 'Zuletzt synchronisiert';

  @override
  String get debugNever => 'Nie';

  @override
  String get debugSyncNow => 'Jetzt synchronisieren';

  @override
  String get debugFlags => 'Remote-Konfiguration';

  @override
  String get debugNoFlags => 'Keine Flags';

  @override
  String get debugRefresh => 'Aktualisieren';

  @override
  String get debugTools => 'Werkzeuge';

  @override
  String get debugTestNotification => 'Test-Benachrichtigung anzeigen';

  @override
  String get debugTestCrash => 'Test-Absturzbericht senden';

  @override
  String get debugTestCrashSent =>
      'Test-Absturzbericht gesendet (falls Absturzberichte aktiviert sind)';

  @override
  String get navDocuments => 'Dokumente';

  @override
  String get navClients => 'Kunden';

  @override
  String get actionEdit => 'Bearbeiten';

  @override
  String get actionMore => 'Weitere Optionen';

  @override
  String get actionDone => 'Fertig';

  @override
  String get homeTitle => 'Übersicht';

  @override
  String get homeOutstanding => 'Offene Forderungen';

  @override
  String homePaidIn(String month) {
    return 'Bezahlt im $month';
  }

  @override
  String get homeEmptyTitle => 'Noch keine Angebote oder Rechnungen';

  @override
  String get homeEmptyMessage =>
      'Tippen Sie auf „Neue Rechnung“. Das dauert etwa eine Minute.';

  @override
  String get homeFilterEmpty => 'Hier ist noch nichts';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterEstimates => 'Angebote';

  @override
  String get filterInvoices => 'Rechnungen';

  @override
  String get filterUnpaid => 'Unbezahlt';

  @override
  String get docEstimate => 'Angebot';

  @override
  String get docInvoice => 'Rechnung';

  @override
  String get statusDraft => 'Entwurf';

  @override
  String statusSent(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Gesendet',
      'creditNote': 'Ausgestellt',
      'other': 'Gesendet',
    });
    return '$_temp0';
  }

  @override
  String get statusAccepted => 'Angenommen';

  @override
  String get statusPaid => 'Bezahlt';

  @override
  String statusVoid(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Storniert',
      'creditNote': 'Storniert',
      'other': 'Storniert',
    });
    return '$_temp0';
  }

  @override
  String get statusOverdue => 'Überfällig';

  @override
  String get tradePlumber => 'Installateur';

  @override
  String get tradeElectrician => 'Elektriker';

  @override
  String get tradePainter => 'Maler';

  @override
  String get tradeCleaner => 'Reinigungskraft';

  @override
  String get tradeHandyman => 'Handwerkerservice';

  @override
  String get tradeOther => 'Anderes Gewerk';

  @override
  String get setupWelcomeTitle => 'Richten wir Ihr Unternehmen ein';

  @override
  String get setupWelcomeMessage =>
      'Diese Angaben erscheinen auf jedem Angebot und jeder Rechnung. Sie können sie jederzeit in den Einstellungen ändern.';

  @override
  String get setupEditTitle => 'Unternehmensdaten';

  @override
  String get setupTradeLabel => 'In welchem Bereich arbeiten Sie?';

  @override
  String get setupNameLabel => 'Firmenname';

  @override
  String get setupNameRequired => 'Bitte geben Sie Ihren Firmennamen ein';

  @override
  String setupNameTooLong(int max) {
    return 'Der Name darf höchstens $max Zeichen lang sein';
  }

  @override
  String get setupCountryLabel => 'Land und Währung';

  @override
  String get setupVatRegistered => 'Umsatzsteuerpflichtig';

  @override
  String get setupVatRegisteredHint =>
      'Fügt Ihren Preisen die MwSt. und Ihren Rechnungen Ihre USt-IdNr. hinzu.';

  @override
  String get setupVatNumberLabel => 'USt-IdNr.';

  @override
  String get setupVatNumberRequired => 'Bitte geben Sie Ihre USt-IdNr. ein';

  @override
  String get setupVatRateLabel => 'Üblicher Satz';

  @override
  String get setupAddressLabel => 'Geschäftsadresse';

  @override
  String get setupEmailLabel => 'E-Mail';

  @override
  String get setupPhoneLabel => 'Telefon';

  @override
  String get setupPaymentLabel => 'Zahlungsangaben';

  @override
  String get setupPaymentHint =>
      'Wird auf Rechnungen gedruckt, z. B. Ihre IBAN oder ein Zahlungslink.';

  @override
  String get setupPrivacyNote =>
      'Kein Konto und keine Werbung. Ihre Daten bleiben auf diesem Telefon.';

  @override
  String get setupStart => 'Starten';

  @override
  String get countryIE => 'Irland';

  @override
  String get countryGB => 'Vereinigtes Königreich';

  @override
  String get countryDE => 'Deutschland';

  @override
  String get countryAT => 'Österreich';

  @override
  String get countryNL => 'Niederlande';

  @override
  String get countryBE => 'Belgien';

  @override
  String get countryFR => 'Frankreich';

  @override
  String get countryES => 'Spanien';

  @override
  String get countryPT => 'Portugal';

  @override
  String get countryIT => 'Italien';

  @override
  String get countryPL => 'Polen';

  @override
  String get countrySE => 'Schweden';

  @override
  String get countryDK => 'Dänemark';

  @override
  String get countryFI => 'Finnland';

  @override
  String get countryUS => 'Vereinigte Staaten';

  @override
  String get countryCA => 'Kanada';

  @override
  String get countryAU => 'Australien';

  @override
  String get clientPickTitle => 'Kunden auswählen';

  @override
  String get clientNew => 'Neuer Kunde';

  @override
  String get clientEdit => 'Kunden bearbeiten';

  @override
  String get clientSearchHint => 'Kunden durchsuchen';

  @override
  String get clientsEmptyTitle => 'Noch keine Kunden';

  @override
  String get clientsEmptyMessage =>
      'Fügen Sie die Personen und Firmen hinzu, für die Sie arbeiten.';

  @override
  String get clientsNoResults => 'Kein Kunde entspricht Ihrer Suche';

  @override
  String get clientNameLabel => 'Name oder Firma';

  @override
  String get clientNameRequired => 'Bitte geben Sie einen Namen ein';

  @override
  String clientNameTooLong(int max) {
    return 'Der Name darf höchstens $max Zeichen lang sein';
  }

  @override
  String get clientEmailLabel => 'E-Mail';

  @override
  String get clientEmailInvalid =>
      'Diese E-Mail-Adresse scheint nicht korrekt zu sein';

  @override
  String get clientPhoneLabel => 'Telefon';

  @override
  String get clientAddressLabel => 'Adresse';

  @override
  String get clientVatLabel => 'USt-IdNr. des Kunden (optional)';

  @override
  String get clientVatHint =>
      'Für Geschäftskunden. Erforderlich für Rechnungen mit Reverse Charge.';

  @override
  String get lineAddTitle => 'Position hinzufügen';

  @override
  String get lineBlank => 'Leere Position';

  @override
  String get lineEditTitle => 'Position';

  @override
  String get lineDescription => 'Beschreibung';

  @override
  String get lineDescriptionRequired =>
      'Jede Position braucht eine Beschreibung';

  @override
  String get lineQuantity => 'Menge';

  @override
  String get lineQuantityRequired => 'Geben Sie eine Menge größer als null ein';

  @override
  String get lineUnit => 'Einheit';

  @override
  String get linePrice => 'Einzelpreis';

  @override
  String get lineVat => 'MwSt.';

  @override
  String lineAmount(String amount) {
    return 'Betrag $amount';
  }

  @override
  String get editorSaveAndPreview => 'Speichern und Vorschau';

  @override
  String get editorChooseClient => 'Kunden auswählen';

  @override
  String get editorClientLabel => 'Kunde';

  @override
  String get editorClientRequired => 'Wählen Sie aus, für wen das ist';

  @override
  String get editorLinesRequired => 'Fügen Sie mindestens eine Position hinzu';

  @override
  String get editorAddLine => 'Position hinzufügen';

  @override
  String get editorAddFromList => 'Aus Preisliste hinzufügen';

  @override
  String get editorSwipeHint =>
      'Tippen Sie auf eine Position, um sie zu ändern, oder wischen Sie nach links, um sie zu entfernen.';

  @override
  String get editorDueDate => 'Zahlbar bis';

  @override
  String get editorValidUntil => 'Gültig bis';

  @override
  String get editorDeposit => 'Anzahlung';

  @override
  String get editorNone => 'Keine';

  @override
  String get editorNotes => 'Hinweise';

  @override
  String get editorNotesHint =>
      'Bedingungen, enthaltene Leistungen, Dankeschön …';

  @override
  String get totalsSubtotal => 'Zwischensumme';

  @override
  String totalsVat(String rate) {
    return 'MwSt. $rate';
  }

  @override
  String totalsDeposit(int percent) {
    return 'Angeforderte Anzahlung ($percent %)';
  }

  @override
  String get totalsTotal => 'Gesamt';

  @override
  String get pdfNumber => 'Nr.';

  @override
  String get pdfIssued => 'Datum';

  @override
  String get pdfDue => 'Fällig';

  @override
  String get pdfValidUntil => 'Gültig bis';

  @override
  String get pdfBillTo => 'Rechnung an';

  @override
  String get pdfPreparedFor => 'Erstellt für';

  @override
  String get pdfDescription => 'Beschreibung';

  @override
  String get pdfQuantity => 'Menge';

  @override
  String get pdfUnitPrice => 'Einzelpreis';

  @override
  String get pdfAmount => 'Betrag';

  @override
  String get pdfVat => 'MwSt.';

  @override
  String get pdfDeposit => 'Anzahlung';

  @override
  String get pdfVatNumber => 'USt-IdNr.';

  @override
  String get pdfPaymentDetails => 'Zahlungsangaben';

  @override
  String get pdfReverseCharge =>
      'Steuerschuldnerschaft des Leistungsempfängers (Reverse Charge) gemäß Art. 196 der Richtlinie 2006/112/EG.';

  @override
  String get pdfFooter => 'Erstellt mit TradeBill';

  @override
  String previewSend(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Rechnung senden',
      'creditNote': 'Rechnungskorrektur ausstellen',
      'other': 'Angebot senden',
    });
    return '$_temp0';
  }

  @override
  String get previewShareAgain => 'Erneut teilen';

  @override
  String get previewMarkPaid => 'Als bezahlt markieren';

  @override
  String get previewToInvoice => 'In Rechnung umwandeln';

  @override
  String get previewMarkAccepted => 'Als angenommen markieren';

  @override
  String get previewVoid => 'Stornieren';

  @override
  String previewVoidTitle(String number) {
    return '$number stornieren?';
  }

  @override
  String get previewVoidMessage =>
      'Das Dokument bleibt als storniert in Ihren Unterlagen, damit Ihre Nummerierung lückenlos bleibt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get settingsBusiness => 'Unternehmen';

  @override
  String get settingsBusinessHint => 'Name, Adresse, MwSt. und Zahlungsangaben';

  @override
  String get homeSearchHint => 'Nach Kunde oder Nummer suchen';

  @override
  String get previewRemind => 'Zahlungserinnerung senden';

  @override
  String get previewDuplicate => 'Duplizieren';

  @override
  String shareSubject(String kind, String number, String business) {
    return '$kind $number von $business';
  }

  @override
  String shareMessage(
    String client,
    String kind,
    String number,
    String amount,
    String business,
  ) {
    return 'Hallo $client,\n\nanbei erhalten Sie $kind $number über $amount.\n\nMit freundlichen Grüßen\n$business';
  }

  @override
  String shareReminderSubject(String number) {
    return 'Zahlungserinnerung: Rechnung $number';
  }

  @override
  String shareReminderMessage(
    String client,
    String number,
    String amount,
    String due,
    String business,
  ) {
    return 'Hallo $client,\n\nwir möchten Sie freundlich daran erinnern, dass die Rechnung $number über $amount am $due fällig war. Die Zahlungsangaben finden Sie auf der beigefügten Rechnung.\n\nFalls Sie bereits bezahlt haben, vielen Dank – bitte betrachten Sie diese Nachricht dann als gegenstandslos.\n\nMit freundlichen Grüßen\n$business';
  }

  @override
  String get itemsTitle => 'Preisliste';

  @override
  String get itemsHint =>
      'Ihre Leistungen und Materialien, bereit zum Hinzufügen';

  @override
  String get itemsNew => 'Neuer Artikel';

  @override
  String get itemsEdit => 'Artikel bearbeiten';

  @override
  String get itemsEmptyTitle => 'Ihre Preisliste ist leer';

  @override
  String get itemsEmptyMessage =>
      'Fügen Sie die Arbeiten und Materialien hinzu, die Sie am häufigsten berechnen. Sie erscheinen, wenn Sie eine Position hinzufügen.';

  @override
  String get itemsMine => 'Ihre Preisliste';

  @override
  String get itemsSuggested => 'Vorschläge';

  @override
  String get lineSaveToItems => 'In meiner Preisliste speichern';

  @override
  String get editorDiscount => 'Rabatt';

  @override
  String get editorDiscountInvalid => '0–100';

  @override
  String totalsDiscount(String rate) {
    return 'Rabatt $rate';
  }

  @override
  String get pdfDiscount => 'Rabatt';

  @override
  String get pdfSigned => 'Unterschrift';

  @override
  String get brandingTitle => 'Logo und Unterschrift';

  @override
  String get brandingLogo => 'Logo';

  @override
  String get brandingLogoHint => 'Wird oben auf Ihren Dokumenten angezeigt';

  @override
  String get brandingLogoUnreadable =>
      'Dieses Bild konnte nicht gelesen werden. Versuchen Sie es mit PNG oder JPG.';

  @override
  String get brandingSignature => 'Unterschrift';

  @override
  String get brandingSignatureHint => 'Wird am Ende Ihrer Dokumente gedruckt';

  @override
  String get brandingSignatureTitle => 'Hier unterschreiben';

  @override
  String get brandingSignatureDrawHint =>
      'Zeichnen Sie Ihre Unterschrift mit dem Finger.';

  @override
  String get brandingSignatureClear => 'Löschen';

  @override
  String get navReports => 'Berichte';

  @override
  String reportsYear(String year) {
    return '$year';
  }

  @override
  String get reportsPaid => 'Bezahlt';

  @override
  String get reportsInvoiced => 'Berechnet';

  @override
  String get reportsVat => 'Ausgewiesene MwSt.';

  @override
  String get reportsByMonth => 'Zahlungseingänge pro Monat';

  @override
  String reportsWinRate(int percent) {
    return '$percent % der Angebote angenommen';
  }

  @override
  String reportsWinRateDetail(int won, int sent) {
    return '$won von $sent versendeten';
  }

  @override
  String get reportsTopClients => 'Top-Kunden';

  @override
  String get reportsNothingYet => 'In diesem Jahr noch nichts berechnet.';

  @override
  String reportsExport(String year) {
    return 'Rechnungen $year exportieren (CSV)';
  }

  @override
  String reportsExportSubject(String year, String business) {
    return 'Rechnungen $year, $business';
  }

  @override
  String get reportsExportHint =>
      'Für Ihren Steuerberater oder eine Tabelle. Funktioniert mit Excel, Google Sheets und Numbers.';

  @override
  String get playUpdateReady => 'Eine neue Version von TradeBill ist bereit.';

  @override
  String get playUpdateRestart => 'Neu starten';

  @override
  String get playUpdateLater => 'Später';

  @override
  String get privacyLocalOnly => 'Ihre Daten bleiben auf diesem Telefon';

  @override
  String get privacyLocalOnlyHint =>
      'Kein Konto, keine Werbung, kein Tracking. TradeBill sendet nichts an uns. Erstellen Sie in den Einstellungen eine Sicherung, um eine Kopie zu behalten.';

  @override
  String get setupTradeHint =>
      'Wir laden eine fertige Liste mit Arbeiten und Materialien für Ihr Gewerk. Alle Preise können Sie später ändern.';

  @override
  String get setupBusinessTitle => 'Ihr Unternehmen';

  @override
  String get setupBusinessHint =>
      'Diese Angaben stehen auf jedem Angebot und jeder Rechnung.';

  @override
  String get setupContactTitle => 'Wie Kunden Sie erreichen und bezahlen';

  @override
  String get setupContactHint =>
      'Alles optional. Sie können diese Angaben jederzeit in den Einstellungen ergänzen.';

  @override
  String get setupContinue => 'Weiter';

  @override
  String setupStepOf(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get setupBusinessGroup => 'Unternehmen';

  @override
  String get setupVatGroup => 'MwSt.';

  @override
  String get setupContactGroup => 'Kontakt';

  @override
  String get setupNameHint => 'z. B. Müller Sanitär';

  @override
  String setupVatNumberHint(String country) {
    return 'z. B. ${country}1234567X';
  }

  @override
  String setupCountryVat(String rate) {
    return 'MwSt. $rate';
  }

  @override
  String get setupPaymentFieldLabel => 'Bankverbindung oder Zahlungslink';

  @override
  String get setupPaymentFieldHint =>
      'IBAN, Kontoinhaber oder ein Zahlungslink';

  @override
  String get lineUnitHint => 'Std., m², Stk.';

  @override
  String get paymentRecordTitle => 'Zahlung erfassen';

  @override
  String paymentBalance(String amount) {
    return 'Noch offen: $amount';
  }

  @override
  String get paymentAmount => 'Erhaltener Betrag';

  @override
  String get paymentAmountRequired => 'Geben Sie den erhaltenen Betrag ein';

  @override
  String get paymentDate => 'Erhalten am';

  @override
  String get paymentNote => 'Referenz';

  @override
  String get paymentNoteHint => 'Optional, z. B. Verwendungszweck';

  @override
  String get paymentBank => 'Überweisung';

  @override
  String get paymentCard => 'Karte';

  @override
  String get paymentCash => 'Bar';

  @override
  String get paymentOther => 'Sonstige';

  @override
  String get paymentMoreThanBalance => 'Das ist mehr als der offene Betrag.';

  @override
  String get paymentRecordFull => 'Als vollständig bezahlt markieren';

  @override
  String get paymentRecordPart => 'Teilzahlung erfassen';

  @override
  String paymentPaidOf(String paid, String total) {
    return '$paid von $total bezahlt';
  }

  @override
  String paymentLeft(String amount) {
    return '$amount offen';
  }

  @override
  String get paymentHistory => 'Zahlungen';

  @override
  String get paymentRemove => 'Zahlung entfernen';

  @override
  String get pdfAmountPaid => 'Bezahlt';

  @override
  String get pdfBalanceDue => 'Offener Betrag';

  @override
  String get statusPartlyPaid => 'Teilweise bezahlt';

  @override
  String get defaultsTitle => 'Rechnungen & Angebote';

  @override
  String get defaultsPaymentTerms => 'Zahlungsziel';

  @override
  String get defaultsEstimateValid => 'Angebote sind gültig für';

  @override
  String get defaultsOnReceipt => 'Sofort nach Erhalt';

  @override
  String defaultsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get defaultsInvoiceNotes => 'Hinweis auf jeder Rechnung';

  @override
  String get defaultsInvoiceNotesHint => 'z. B. Vielen Dank für Ihren Auftrag!';

  @override
  String get defaultsEstimateNotes => 'Hinweis auf jedem Angebot';

  @override
  String get defaultsEstimateNotesHint =>
      'z. B. Preis inklusive Material und Arbeitszeit.';

  @override
  String get styleTitle => 'Dokumentdesign';

  @override
  String get styleClassic => 'Klassisch';

  @override
  String get styleBold => 'Kräftig';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String get styleAccent => 'Akzentfarbe';

  @override
  String styleAccentNumber(int number) {
    return 'Farbe $number';
  }

  @override
  String get clientStatement => 'Kontoübersicht';

  @override
  String get clientNewInvoice => 'Neue Rechnung';

  @override
  String get clientDocuments => 'Angebote und Rechnungen';

  @override
  String get clientNoDocuments => 'Für diesen Kunden gibt es noch nichts.';

  @override
  String get clientOwes => 'Schuldet Ihnen';

  @override
  String clientInvoicedTotal(String amount) {
    return '$amount insgesamt berechnet';
  }

  @override
  String get statementTitle => 'Kontoübersicht';

  @override
  String get statementDate => 'Datum';

  @override
  String get statementTo => 'Kontoübersicht für';

  @override
  String get statementInvoice => 'Rechnung';

  @override
  String get statementTotalOwed => 'Offener Gesamtbetrag';

  @override
  String statementOverdue(String amount) {
    return '$amount überfällig';
  }

  @override
  String get statementNothingOwed => 'Noch keine Rechnungen.';

  @override
  String statementSubject(String business) {
    return 'Kontoübersicht von $business';
  }

  @override
  String statementMessage(String client, String amount, String business) {
    return 'Hallo $client,\n\nanbei erhalten Sie Ihre Kontoübersicht. Der aktuell offene Betrag beträgt $amount.\n\nVielen Dank\n$business';
  }

  @override
  String get repeatMenu => 'Rechnung wiederholen';

  @override
  String get repeatTitle => 'Diese Rechnung wiederholen';

  @override
  String get repeatHint =>
      'Zum Termin erscheint ein Entwurf als Kopie, den Sie prüfen und senden können.';

  @override
  String get repeatOff => 'Nicht wiederholen';

  @override
  String get repeatMonthly => 'Jeden Monat';

  @override
  String get repeatQuarterly => 'Alle 3 Monate';

  @override
  String get repeatYearly => 'Jedes Jahr';

  @override
  String repeatEveryMonths(int count) {
    return 'Alle $count Monate';
  }

  @override
  String repeatNext(String schedule, String date) {
    return '$schedule · nächste Kopie am $date';
  }

  @override
  String repeatMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiederkehrende Rechnungen sind versandbereit',
      one: '1 wiederkehrende Rechnung ist versandbereit',
    );
    return '$_temp0';
  }

  @override
  String get docCreditNote => 'Rechnungskorrektur';

  @override
  String get statusIssued => 'Ausgestellt';

  @override
  String get statusCredited => 'Gutgeschrieben';

  @override
  String get creditNoteCreate => 'Rechnungskorrektur';

  @override
  String get pdfCreditFor => 'Zur Rechnung';

  @override
  String get pdfReference => 'Ihre Referenz';

  @override
  String get pdfCredited => 'Gutgeschrieben';

  @override
  String get lineDiscount => 'Rabatt';

  @override
  String get editorReference => 'Referenz des Kunden';

  @override
  String get editorReferenceHint => 'Bestell- oder Auftragsnummer (optional)';

  @override
  String get numberingTitle => 'Nummerierung';

  @override
  String numberingPrefix(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Präfix Rechnung',
      'creditNote': 'Präfix Rechnungskorrektur',
      'other': 'Präfix Angebot',
    });
    return '$_temp0';
  }

  @override
  String get numberingPrefixInvalid => 'Buchstaben und Ziffern, max. 10';

  @override
  String get numberingNext => 'Nächste Nummer';

  @override
  String get numberingUsed => 'Bereits vergeben';

  @override
  String numberingExample(String example) {
    return 'Nächste Rechnung: $example';
  }

  @override
  String get paperTitle => 'Papierformat';

  @override
  String get paperLetter => 'US Letter';

  @override
  String get receiptShare => 'Quittung senden';

  @override
  String get receiptTitle => 'Quittung';

  @override
  String get receiptFrom => 'Erhalten von';

  @override
  String get receiptMethod => 'Bezahlt per';

  @override
  String get receiptForInvoice => 'Zur Rechnung';

  @override
  String get receiptPaidToDate => 'Bisher bezahlt';

  @override
  String get receiptThanks => 'Vielen Dank für Ihre Zahlung.';

  @override
  String receiptSubject(String number, String business) {
    return 'Quittung $number von $business';
  }

  @override
  String receiptMessage(
    String client,
    String amount,
    String invoice,
    String business,
  ) {
    return 'Hallo $client,\n\nvielen Dank für Ihre Zahlung von $amount zur Rechnung $invoice. Die Quittung finden Sie im Anhang.\n\nMit freundlichen Grüßen\n$business';
  }

  @override
  String reminderOverdueTitle(String number) {
    return '$number ist überfällig';
  }

  @override
  String reminderOverdueBody(String client, String amount) {
    return '$client schuldet noch $amount. Tippen, um zu erinnern.';
  }

  @override
  String reminderRepeatTitle(String client) {
    return 'Rechnung für $client steht an';
  }

  @override
  String get reminderRepeatBody =>
      'Ihre wiederkehrende Rechnung ist bereit zum Prüfen und Senden.';

  @override
  String get remindersTitle => 'Zahlungserinnerungen';

  @override
  String get remindersHint =>
      'Eine Benachrichtigung am Morgen nach dem Fälligkeitsdatum';

  @override
  String get remindersDenied =>
      'Benachrichtigungen für TradeBill sind in den Telefoneinstellungen deaktiviert.';

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Guten Morgen',
      'afternoon': 'Guten Tag',
      'other': 'Guten Abend',
    });
    return '$_temp0';
  }

  @override
  String get homeNewInvoice => 'Neue Rechnung';

  @override
  String homeOverdueCount(int count) {
    return '$count überfällig';
  }

  @override
  String get homeShortcutPayment => 'Zahlung';

  @override
  String get homeShortcutClient => 'Kunde';

  @override
  String get homeNothingOwed => 'Gerade gibt es keine offenen Rechnungen.';

  @override
  String get homePickInvoice => 'Welche Rechnung wurde bezahlt?';

  @override
  String get homePaymentSaved => 'Zahlung gespeichert';

  @override
  String get editorTabEdit => 'Bearbeiten';

  @override
  String get editorTabPreview => 'Vorschau';

  @override
  String get editorSave => 'Speichern';

  @override
  String get editorItems => 'Positionen';

  @override
  String get editorNumberLater => 'Nummer wird beim Speichern vergeben';

  @override
  String get editorReferenceShort => 'Bestellnummer';

  @override
  String detailDueOn(String date) {
    return 'fällig am $date';
  }

  @override
  String detailStillOwes(String client) {
    return '$client schuldet noch';
  }

  @override
  String detailOfTotal(String total, String paid) {
    return 'von $total · $paid erhalten';
  }

  @override
  String get detailOpenPdf => 'Öffnen';

  @override
  String get activityTitle => 'Verlauf';

  @override
  String get activityCreated => 'Erstellt';

  @override
  String get activityFromEstimate => 'Aus einem Angebot erstellt';

  @override
  String get activitySent => 'Gesendet';

  @override
  String activityReceived(String amount, String method) {
    return '$amount erhalten · $method';
  }

  @override
  String activityCredited(String amount, String note) {
    return '$amount gutgeschrieben · $note';
  }

  @override
  String get activityDue => 'Fällig';

  @override
  String get setupLookTitle => 'Wählen Sie Ihr Design';

  @override
  String get setupLookHint =>
      'Gilt für alle Rechnungen und Angebote. Jederzeit änderbar.';

  @override
  String get playUpdateRequiredTitle => 'Update erforderlich';

  @override
  String get playUpdateRequiredBody =>
      'In dieser Version gibt es einen Fehler, der in der neuen behoben ist. Ihre Rechnungen und Kunden bleiben sicher auf diesem Telefon. Aktualisieren Sie, um weiterzumachen.';

  @override
  String get playUpdateRequiredButton => 'Jetzt aktualisieren';

  @override
  String get signAction => 'Kunde unterschreibt';

  @override
  String get signTitle => 'Unterschrift des Kunden';

  @override
  String signStatement(String number, String total) {
    return 'Ich nehme das Angebot $number über $total wie beschrieben an.';
  }

  @override
  String get signName => 'Vor- und Nachname';

  @override
  String get signHere => 'Hier mit dem Finger unterschreiben';

  @override
  String get signAccept => 'Annehmen und unterschreiben';

  @override
  String activitySigned(String name) {
    return 'Unterschrieben von $name';
  }

  @override
  String get pdfLabourIncluded => 'Davon Arbeitskosten';

  @override
  String get pdfLabourIncluded35a => 'Enthaltene Arbeitskosten (§ 35a EStG)';

  @override
  String get pdfScanToPay => 'Zum Bezahlen scannen';

  @override
  String get pdfAcceptedBy => 'Angenommen und unterschrieben von';

  @override
  String get lineLabour => 'Arbeitszeit (Lohn)';

  @override
  String get lineLabourHint =>
      'Wird auf der Rechnung getrennt ausgewiesen. Privatkunden können das nach § 35a EStG absetzen.';

  @override
  String get setupVatExemptLabel => 'Hinweis ohne Umsatzsteuer';

  @override
  String get setupVatExemptHint =>
      'z. B. Gemäß § 19 UStG wird keine Umsatzsteuer berechnet.';

  @override
  String get setupIbanLabel => 'IBAN';

  @override
  String get setupIbanInvalid =>
      'Diese IBAN scheint falsch zu sein. Bitte auf Tippfehler prüfen.';

  @override
  String get setupBicLabel => 'BIC (optional)';

  @override
  String get setupBicHint => 'Nur außerhalb der EU nötig';

  @override
  String get setupBicInvalid => 'Ein BIC hat 8 oder 11 Buchstaben und Ziffern.';

  @override
  String get setupIbanQrHint =>
      'Mit Ihrer IBAN bekommen Euro-Rechnungen einen QR-Code (GiroCode). Kunden scannen ihn in der Banking-App und zahlen genau den Betrag.';

  @override
  String get taxGeneric => 'Steuer';

  @override
  String get clientsStatCount => 'Kunden';

  @override
  String get clientsFilterOwing => 'Schulden Ihnen';

  @override
  String get clientsSort => 'Sortieren';

  @override
  String get clientsSortName => 'Name';

  @override
  String get clientsSortOwed => 'Höchster offener Betrag';

  @override
  String get clientsSortRecent => 'Zuletzt aktiv';

  @override
  String clientWorkSummary(int invoices, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      invoices,
      locale: localeName,
      other: '$invoices Rechnungen',
      one: '1 Rechnung',
      zero: 'Keine Rechnungen',
    );
    return '$_temp0 · zuletzt $date';
  }

  @override
  String get clientPaidUp => 'Alles bezahlt';

  @override
  String get clientCall => 'Anrufen';

  @override
  String get clientMail => 'E-Mail';

  @override
  String get clientMap => 'Karte';

  @override
  String get clientCopied => 'Kopiert';

  @override
  String get clientDetailsTitle => 'Angaben';

  @override
  String clientPaidAmount(String amount) {
    return '$amount bezahlt';
  }

  @override
  String get clientOpenEstimates => 'Offene Angebote';

  @override
  String clientEstimateSummary(int estimates, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      estimates,
      locale: localeName,
      other: '$estimates Angebote',
      one: '1 Angebot',
    );
    return '$_temp0 · zuletzt $date';
  }

  @override
  String get withholdingTax => 'Steuereinbehalt';

  @override
  String get editorWithholdingInvalid => '0–50';

  @override
  String get setupWithholdingLabel => 'Üblicher Steuereinbehalt (%)';

  @override
  String get setupWithholdingHint =>
      'Einkommensteuer, die Geschäftskunden von Ihren Rechnungen einbehalten und für Sie abführen. Neue Rechnungen starten damit; 0 = keiner.';

  @override
  String pricesIncludeTax(String tax) {
    return 'Preise inkl. $tax';
  }

  @override
  String pricesIncludeTaxHint(String tax) {
    return 'Für Privatkunden: Die $tax wird aus den eingegebenen Preisen herausgerechnet statt aufgeschlagen.';
  }

  @override
  String get pdfIncluded => 'inkl.';

  @override
  String get navExpenses => 'Ausgaben';

  @override
  String get expensesEmptyTitle => 'Noch keine Ausgaben';

  @override
  String get expensesEmptyMessage =>
      'Belege gleich beim Einkauf erfassen: Material, Sprit, Werkzeug. Gewinn und Vorsteuer werden für Sie berechnet.';

  @override
  String get expenseNew => 'Neue Ausgabe';

  @override
  String get expenseEdit => 'Ausgabe';

  @override
  String get expenseDate => 'Datum';

  @override
  String get expenseSupplier => 'Bezahlt an';

  @override
  String get expenseSupplierHint => 'Geschäft oder Firma';

  @override
  String get expenseDescription => 'Wofür';

  @override
  String get expenseDescriptionHint => 'z. B. Kupferrohr, 15 mm';

  @override
  String get expenseCategory => 'Art';

  @override
  String get expenseAmount => 'Bezahlter Betrag';

  @override
  String expenseVat(String tax) {
    return '$tax auf dem Beleg';
  }

  @override
  String get expenseVatHint =>
      'Satz antippen, um die Steuer aus dem Betrag zu berechnen';

  @override
  String get expenseReceipt => 'Beleg';

  @override
  String get expenseTakePhoto => 'Foto aufnehmen';

  @override
  String get expenseChoosePhoto => 'Aus der Galerie';

  @override
  String get expenseRemovePhoto => 'Foto entfernen';

  @override
  String get expensePhotoFailed => 'Foto konnte nicht geladen werden';

  @override
  String get expenseAmountRequired => 'Bezahlten Betrag eingeben';

  @override
  String get expenseVatTooHigh => 'Muss kleiner als der Betrag sein';

  @override
  String get expenseNameRequired => 'Empfänger oder Zweck eingeben';

  @override
  String get expenseDeleteTitle => 'Diese Ausgabe löschen?';

  @override
  String get expenseDeleteMessage =>
      'Die Ausgabe und ihr Belegfoto werden von diesem Telefon entfernt.';

  @override
  String expensesYearTotal(String year) {
    return 'Ausgaben $year';
  }

  @override
  String get expenseCatMaterials => 'Material';

  @override
  String get expenseCatTools => 'Werkzeug';

  @override
  String get expenseCatFuel => 'Kraftstoff';

  @override
  String get expenseCatVehicle => 'Fahrzeug';

  @override
  String get expenseCatPhone => 'Telefon & Internet';

  @override
  String get expenseCatOffice => 'Büro';

  @override
  String get expenseCatInsurance => 'Versicherung';

  @override
  String get expenseCatTravel => 'Reisen';

  @override
  String get expenseCatOther => 'Sonstiges';

  @override
  String get reportsExpenses => 'Ausgaben';

  @override
  String get reportsProfit => 'Gewinn';

  @override
  String get reportsVatDue => 'Zu zahlende MwSt.';

  @override
  String get reportsProfitHint =>
      'Nettoumsatz abzüglich Ausgaben. Vor Einkommensteuer.';

  @override
  String reportsExportExpenses(String year) {
    return 'Ausgaben $year exportieren (CSV)';
  }

  @override
  String get distanceKm => 'km';

  @override
  String get distanceMiles => 'mi';

  @override
  String get expenseCatMileage => 'Fahrtkosten';

  @override
  String get expenseDistance => 'Strecke';

  @override
  String get expenseDistanceRequired => 'Strecke eingeben';

  @override
  String expenseTripRate(String unit) {
    return 'Satz pro $unit';
  }

  @override
  String expenseTripTotal(String amount) {
    return 'Geltend gemacht: $amount';
  }

  @override
  String get expenseTripPurpose => 'Fahrt';

  @override
  String get expenseTripHint => 'z. B. Baustelle Hauptstraße und zurück';

  @override
  String setupMileageLabel(String unit) {
    return 'Kilometersatz pro $unit';
  }

  @override
  String get setupMileageHint =>
      'Für Fahrten mit dem eigenen Fahrzeug. Nur ein Startwert: Prüfen Sie den aktuellen amtlichen Satz.';

  @override
  String get timeTitle => 'Zeit';

  @override
  String get timeStart => 'Timer starten';

  @override
  String get timeStop => 'Stopp';

  @override
  String get timeWorkingOn => 'Woran arbeiten Sie?';

  @override
  String get timeClient => 'Kunde';

  @override
  String get timeNoClient => 'Kein Kunde';

  @override
  String get timeAdd => 'Zeit erfassen';

  @override
  String get timeAddTitle => 'Arbeitszeit';

  @override
  String get timeHours => 'Stunden';

  @override
  String get timeHoursInvalid => 'Gearbeitete Stunden eingeben';

  @override
  String get timeToBill => 'Noch nicht berechnet';

  @override
  String get timeBilled => 'Berechnet';

  @override
  String get timeBillButton => 'Rechnung erstellen';

  @override
  String get timeHourlyRate => 'Stundensatz';

  @override
  String get timeEmptyTitle => 'Noch keine Zeit erfasst';

  @override
  String get timeEmptyMessage =>
      'Timer beim Arbeitsbeginn starten und beim Gehen stoppen. Mit einem Tipp werden die Stunden zur Rechnung.';

  @override
  String timeLine(String date) {
    return 'Arbeit am $date';
  }

  @override
  String get timeDeleteTitle => 'Diese Zeit löschen?';

  @override
  String get timeUnit => 'Std.';

  @override
  String timeTotalHours(String hours) {
    return '$hours Std.';
  }
}
