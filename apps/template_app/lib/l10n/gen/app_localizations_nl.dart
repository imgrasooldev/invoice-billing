// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'TradeBill';

  @override
  String get navNotes => 'Notities';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get notesTitle => 'Notities';

  @override
  String get notesSearchHint => 'Zoek in notities';

  @override
  String get notesEmptyTitle => 'Nog geen notities';

  @override
  String get notesEmptyMessage =>
      'Je notities blijven op dit apparaat en werken zonder internet.';

  @override
  String get notesNoResults => 'Niets gevonden voor je zoekopdracht';

  @override
  String get noteNew => 'Nieuwe notitie';

  @override
  String get noteEdit => 'Notitie bewerken';

  @override
  String get noteUntitled => 'Zonder titel';

  @override
  String get noteTitleLabel => 'Titel';

  @override
  String get noteBodyLabel => 'Schrijf iets…';

  @override
  String get noteSaved => 'Notitie opgeslagen';

  @override
  String get noteDeleted => 'Notitie verwijderd';

  @override
  String get noteDeleteTitle => 'Deze notitie verwijderen?';

  @override
  String get noteDeleteMessage => 'Dit kan niet ongedaan worden gemaakt.';

  @override
  String get noteTitleRequired => 'Geef de notitie een titel';

  @override
  String noteTitleTooLong(int max) {
    return 'Houd de titel korter dan $max tekens';
  }

  @override
  String get actionSave => 'Opslaan';

  @override
  String get actionDelete => 'Verwijderen';

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get actionRetry => 'Opnieuw proberen';

  @override
  String get actionRefresh => 'Vernieuwen';

  @override
  String get errorGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get errorOffline => 'Je bent offline. Controleer je verbinding.';

  @override
  String get errorTimeout =>
      'De server reageert te traag. Probeer het zo opnieuw.';

  @override
  String get errorServer =>
      'Er is een probleem met de server. Probeer het zo opnieuw.';

  @override
  String get errorSession => 'Je sessie is verlopen. Log opnieuw in.';

  @override
  String get errorNotFound => 'Dit item bestaat niet meer.';

  @override
  String get errorConflict =>
      'Dit is op een ander apparaat gewijzigd. Vernieuw en probeer het opnieuw.';

  @override
  String get errorStorage =>
      'Opslaan op dit apparaat is mislukt. Is de opslag vol?';

  @override
  String get errorValidation => 'Controleer de gemarkeerde velden.';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsAppearance => 'Weergave';

  @override
  String get settingsTheme => 'Thema';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get languageSystem => 'Systeem';

  @override
  String get settingsData => 'Gegevens';

  @override
  String get dataModeOffline => 'Offline — gegevens blijven op dit apparaat';

  @override
  String get dataModeOnline => 'Online — gegevens staan op de server';

  @override
  String get dataModeHybrid =>
      'Hybride — werkt offline, synchroniseert als je online bent';

  @override
  String get syncNow => 'Nu synchroniseren';

  @override
  String get syncNever => 'Nog niet gesynchroniseerd';

  @override
  String get syncInProgress => 'Synchroniseren…';

  @override
  String syncLastAt(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'yMMMd Hm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'Laatst gesynchroniseerd $timeString';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wijzigingen in de wachtrij',
      one: '1 wijziging in de wachtrij',
      zero: 'Alle wijzigingen gesynchroniseerd',
    );
    return '$_temp0';
  }

  @override
  String get offlineBannerOnline =>
      'Je bent offline. Voor sommige acties is een verbinding nodig.';

  @override
  String get offlineBannerHybrid =>
      'Je bent offline. Wijzigingen worden bewaard en later gesynchroniseerd.';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsBackup => 'Back-up';

  @override
  String get loginTitle => 'Inloggen';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Vul een geldig e-mailadres in';

  @override
  String get loginPassword => 'Wachtwoord';

  @override
  String get loginPasswordRequired => 'Vul je wachtwoord in';

  @override
  String get loginSubmit => 'Inloggen';

  @override
  String get loginWrongCredentials => 'E-mailadres of wachtwoord is onjuist.';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get signOutTitle => 'Uitloggen?';

  @override
  String get signOutMessage =>
      'Je moet opnieuw inloggen om de app te gebruiken.';

  @override
  String get onboarding1Title => 'Snel en eenvoudig';

  @override
  String get onboarding1Body => 'Alles wat je nodig hebt, met één tik.';

  @override
  String get onboarding2Title => 'Werkt zonder internet';

  @override
  String get onboarding2Body =>
      'Werk gewoon offline door. Je gegevens worden op het apparaat bewaard.';

  @override
  String get onboarding3Title => 'Van jou en privé';

  @override
  String get onboarding3Body =>
      'Je gegevens blijven veilig en onder jouw controle.';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingStart => 'Aan de slag';

  @override
  String get backupExport => 'Back-up naar bestand';

  @override
  String get backupExportHint =>
      'Bewaar al je gegevens en zet het bestand op een veilige plek.';

  @override
  String get backupRestore => 'Terugzetten uit bestand';

  @override
  String get backupRestoreHint =>
      'Vervang de gegevens op dit apparaat door een back-up.';

  @override
  String get backupRestoreTitle => 'Alle gegevens vervangen?';

  @override
  String get backupRestoreMessage =>
      'Alles op dit apparaat wordt vervangen door de back-up. Dit kan niet ongedaan worden gemaakt.';

  @override
  String backupRestored(int rows) {
    return '$rows records teruggezet';
  }

  @override
  String get updateRequiredTitle => 'Update vereist';

  @override
  String get updateRequiredMessage =>
      'Deze versie wordt niet meer ondersteund. Werk de app bij om door te gaan.';

  @override
  String get updateNow => 'Bijwerken';

  @override
  String get updateAvailable => 'Er is een nieuwe versie beschikbaar';

  @override
  String get updateLater => 'Later';

  @override
  String get settingsSecurity => 'Beveiliging';

  @override
  String get settingsNotifications => 'Meldingen';

  @override
  String get appLockSwitch => 'Vergrendelen met vingerafdruk of gezicht';

  @override
  String get appLockHint =>
      'Vraagt om ontgrendeling bij openen of als je na 30 seconden terugkeert.';

  @override
  String get appLockUnavailable =>
      'Dit apparaat heeft geen vingerafdruk-, gezichts- of pincodevergrendeling.';

  @override
  String get appLockTitle => 'App vergrendeld';

  @override
  String get appLockUnlock => 'Ontgrendelen';

  @override
  String get appLockReason => 'Ontgrendel om door te gaan';

  @override
  String get notificationsAllow => 'Meldingen toestaan';

  @override
  String get notificationsAllowed => 'Meldingen staan aan';

  @override
  String get notificationsDenied =>
      'Meldingen staan uit. Je kunt ze aanzetten in de systeeminstellingen.';

  @override
  String get notificationsTest => 'Stuur een testherinnering';

  @override
  String get notificationsTestHint =>
      'Komt binnen 5 seconden, ook als je de app sluit.';

  @override
  String get notificationsTestScheduled => 'Herinnering komt over 5 seconden';

  @override
  String get notificationsTestTitle => 'Het werkt!';

  @override
  String get notificationsTestBody => 'Tik om Instellingen te openen.';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountTitle => 'Je account verwijderen?';

  @override
  String get deleteAccountMessage =>
      'Je account en de bijbehorende gegevens worden van de server en dit apparaat verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsAbout => 'Over';

  @override
  String get privacyAnalytics => 'Gebruiksstatistieken delen';

  @override
  String get privacyAnalyticsHint =>
      'Anonieme schermen en acties, om de app te verbeteren.';

  @override
  String get privacyCrashReports => 'Crashrapporten versturen';

  @override
  String get privacyCrashReportsHint =>
      'Technische details als er iets misgaat. Geen persoonsgegevens.';

  @override
  String get aboutPrivacyPolicy => 'Privacybeleid';

  @override
  String get aboutTerms => 'Gebruiksvoorwaarden';

  @override
  String get aboutLicenses => 'Opensourcelicenties';

  @override
  String get aboutVersion => 'Versie';

  @override
  String get reviewSection => 'Feedback';

  @override
  String get reviewRateApp => 'Beoordeel deze app';

  @override
  String get reviewRateAppHint => 'Een review helpt anderen de app te vinden';

  @override
  String get notificationsWhy =>
      'We gebruiken meldingen alleen voor herinneringen die je zelf instelt. Je kunt ze altijd uitzetten.';

  @override
  String get permissionContinue => 'Doorgaan';

  @override
  String get permissionNotNow => 'Niet nu';

  @override
  String get permissionBlocked =>
      'Deze toestemming staat uit. Je kunt die toestaan in de systeeminstellingen van deze app.';

  @override
  String get permissionOpenSettings => 'Instellingen openen';

  @override
  String get debugMenu => 'Ontwikkelaarsmenu';

  @override
  String get debugMenuHint =>
      'Server, netwerklog, synchronisatie en testtools. Niet in productiebuilds.';

  @override
  String get debugBuild => 'Build';

  @override
  String get debugEnvironment => 'Omgeving';

  @override
  String get debugDataMode => 'Gegevensmodus';

  @override
  String get debugServer => 'Server';

  @override
  String get debugBaseUrl => 'API-basis-URL';

  @override
  String get debugBaseUrlHint => 'Leeg = waarde uit het env-bestand';

  @override
  String get debugMockServer => 'Mockserver';

  @override
  String get debugMockServerHint =>
      'Beantwoord elk verzoek vanuit het geheugen, geen backend nodig';

  @override
  String get debugSave => 'Opslaan';

  @override
  String get debugReset => 'Resetten';

  @override
  String get debugRestartToApply =>
      'Opgeslagen. Herstart de app om toe te passen.';

  @override
  String get debugSlowNetwork => 'Traag netwerk (2 s)';

  @override
  String get debugFlakyNetwork => 'Wisselvallig netwerk (30% mislukt)';

  @override
  String get debugClearMockData => 'Mockservergegevens wissen';

  @override
  String get debugCleared => 'Gewist';

  @override
  String get debugNetworkLog => 'Netwerklog';

  @override
  String debugRequestCount(int count) {
    return '$count verzoeken';
  }

  @override
  String get debugNoRequests => 'Nog geen verzoeken';

  @override
  String get debugClear => 'Wissen';

  @override
  String get debugSync => 'Synchronisatie';

  @override
  String get debugPending => 'Wacht op synchronisatie';

  @override
  String get debugLastSynced => 'Laatst gesynchroniseerd';

  @override
  String get debugNever => 'Nooit';

  @override
  String get debugSyncNow => 'Nu synchroniseren';

  @override
  String get debugFlags => 'Remote config';

  @override
  String get debugNoFlags => 'Geen flags';

  @override
  String get debugRefresh => 'Vernieuwen';

  @override
  String get debugTools => 'Tools';

  @override
  String get debugTestNotification => 'Toon een testmelding';

  @override
  String get debugTestCrash => 'Stuur een testcrashrapport';

  @override
  String get debugTestCrashSent =>
      'Testcrashrapport verstuurd (als crashrapporten aan staan)';

  @override
  String get navDocuments => 'Documenten';

  @override
  String get navClients => 'Klanten';

  @override
  String get actionEdit => 'Bewerken';

  @override
  String get actionMore => 'Meer opties';

  @override
  String get actionDone => 'Klaar';

  @override
  String get homeTitle => 'Overzicht';

  @override
  String get homeOutstanding => 'Nog te ontvangen';

  @override
  String homePaidIn(String month) {
    return 'Betaald in $month';
  }

  @override
  String get homeEmptyTitle => 'Nog geen offertes of facturen';

  @override
  String get homeEmptyMessage =>
      'Tik op Nieuwe factuur om te beginnen. Dat duurt ongeveer een minuut.';

  @override
  String get homeFilterEmpty => 'Hier staat nog niets';

  @override
  String get filterAll => 'Alles';

  @override
  String get filterEstimates => 'Offertes';

  @override
  String get filterInvoices => 'Facturen';

  @override
  String get filterUnpaid => 'Onbetaald';

  @override
  String get docEstimate => 'Offerte';

  @override
  String get docInvoice => 'Factuur';

  @override
  String get statusDraft => 'Concept';

  @override
  String statusSent(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Verzonden',
      'creditNote': 'Uitgereikt',
      'other': 'Verzonden',
    });
    return '$_temp0';
  }

  @override
  String get statusAccepted => 'Geaccepteerd';

  @override
  String get statusPaid => 'Betaald';

  @override
  String statusVoid(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Geannuleerd',
      'creditNote': 'Geannuleerd',
      'other': 'Geannuleerd',
    });
    return '$_temp0';
  }

  @override
  String get statusOverdue => 'Te laat';

  @override
  String get tradePlumber => 'Loodgieter';

  @override
  String get tradeElectrician => 'Elektricien';

  @override
  String get tradePainter => 'Schilder';

  @override
  String get tradeCleaner => 'Schoonmaker';

  @override
  String get tradeHandyman => 'Klusjesman';

  @override
  String get tradeOther => 'Ander vak';

  @override
  String get setupWelcomeTitle => 'Laten we je bedrijf instellen';

  @override
  String get setupWelcomeMessage =>
      'Dit komt op elke offerte en factuur. Je kunt het altijd wijzigen in Instellingen.';

  @override
  String get setupEditTitle => 'Bedrijfsgegevens';

  @override
  String get setupTradeLabel => 'Wat voor werk doe je?';

  @override
  String get setupNameLabel => 'Bedrijfsnaam';

  @override
  String get setupNameRequired => 'Vul je bedrijfsnaam in';

  @override
  String setupNameTooLong(int max) {
    return 'Houd de naam korter dan $max tekens';
  }

  @override
  String get setupCountryLabel => 'Land en valuta';

  @override
  String get setupVatRegistered => 'Btw-plichtig';

  @override
  String get setupVatRegisteredHint =>
      'Voegt btw toe aan je prijzen en je btw-nummer aan facturen.';

  @override
  String get setupVatNumberLabel => 'Btw-nummer';

  @override
  String get setupVatNumberRequired => 'Vul je btw-nummer in';

  @override
  String get setupVatRateLabel => 'Standaardtarief';

  @override
  String get setupAddressLabel => 'Bedrijfsadres';

  @override
  String get setupEmailLabel => 'E-mail';

  @override
  String get setupPhoneLabel => 'Telefoon';

  @override
  String get setupPaymentLabel => 'Betaalgegevens';

  @override
  String get setupPaymentHint =>
      'Staat op facturen, bijv. je IBAN of een betaallink.';

  @override
  String get setupPrivacyNote =>
      'Geen account en geen advertenties. Je gegevens blijven op deze telefoon.';

  @override
  String get setupStart => 'Starten';

  @override
  String get countryIE => 'Ierland';

  @override
  String get countryGB => 'Verenigd Koninkrijk';

  @override
  String get countryDE => 'Duitsland';

  @override
  String get countryAT => 'Oostenrijk';

  @override
  String get countryNL => 'Nederland';

  @override
  String get countryBE => 'België';

  @override
  String get countryFR => 'Frankrijk';

  @override
  String get countryES => 'Spanje';

  @override
  String get countryPT => 'Portugal';

  @override
  String get countryIT => 'Italië';

  @override
  String get countryPL => 'Polen';

  @override
  String get countrySE => 'Zweden';

  @override
  String get countryDK => 'Denemarken';

  @override
  String get countryFI => 'Finland';

  @override
  String get countryUS => 'Verenigde Staten';

  @override
  String get countryCA => 'Canada';

  @override
  String get countryAU => 'Australië';

  @override
  String get clientPickTitle => 'Kies een klant';

  @override
  String get clientNew => 'Nieuwe klant';

  @override
  String get clientEdit => 'Klant bewerken';

  @override
  String get clientSearchHint => 'Zoek klanten';

  @override
  String get clientsEmptyTitle => 'Nog geen klanten';

  @override
  String get clientsEmptyMessage =>
      'Voeg de mensen en bedrijven toe voor wie je werkt.';

  @override
  String get clientsNoResults => 'Geen klant gevonden voor je zoekopdracht';

  @override
  String get clientNameLabel => 'Naam of bedrijf';

  @override
  String get clientNameRequired => 'Vul een naam in';

  @override
  String clientNameTooLong(int max) {
    return 'Houd de naam korter dan $max tekens';
  }

  @override
  String get clientEmailLabel => 'E-mail';

  @override
  String get clientEmailInvalid => 'Dit e-mailadres lijkt niet te kloppen';

  @override
  String get clientPhoneLabel => 'Telefoon';

  @override
  String get clientAddressLabel => 'Adres';

  @override
  String get clientVatLabel => 'Btw-nummer klant (optioneel)';

  @override
  String get clientVatHint =>
      'Voor zakelijke klanten. Nodig voor facturen met btw verlegd.';

  @override
  String get lineAddTitle => 'Regel toevoegen';

  @override
  String get lineBlank => 'Lege regel';

  @override
  String get lineEditTitle => 'Regel';

  @override
  String get lineDescription => 'Omschrijving';

  @override
  String get lineDescriptionRequired =>
      'Elke regel heeft een omschrijving nodig';

  @override
  String get lineQuantity => 'Aantal';

  @override
  String get lineQuantityRequired => 'Vul een aantal groter dan nul in';

  @override
  String get lineUnit => 'Eenheid';

  @override
  String get linePrice => 'Prijs per eenheid';

  @override
  String get lineVat => 'Btw';

  @override
  String lineAmount(String amount) {
    return 'Bedrag $amount';
  }

  @override
  String get editorSaveAndPreview => 'Opslaan en bekijken';

  @override
  String get editorChooseClient => 'Kies een klant';

  @override
  String get editorClientLabel => 'Klant';

  @override
  String get editorClientRequired => 'Kies voor wie dit is';

  @override
  String get editorLinesRequired => 'Voeg minstens één regel toe';

  @override
  String get editorAddLine => 'Regel toevoegen';

  @override
  String get editorAddFromList => 'Toevoegen uit prijslijst';

  @override
  String get editorSwipeHint =>
      'Tik op een regel om die te wijzigen, veeg naar links om te verwijderen.';

  @override
  String get editorDueDate => 'Vervaldatum';

  @override
  String get editorValidUntil => 'Geldig tot';

  @override
  String get editorDeposit => 'Aanbetaling';

  @override
  String get editorNone => 'Geen';

  @override
  String get editorNotes => 'Opmerkingen';

  @override
  String get editorNotesHint => 'Voorwaarden, wat inbegrepen is, bedankje…';

  @override
  String get totalsSubtotal => 'Subtotaal';

  @override
  String totalsVat(String rate) {
    return 'Btw $rate';
  }

  @override
  String totalsDeposit(int percent) {
    return 'Gevraagde aanbetaling ($percent %)';
  }

  @override
  String get totalsTotal => 'Totaal';

  @override
  String get pdfNumber => 'Nr.';

  @override
  String get pdfIssued => 'Datum';

  @override
  String get pdfDue => 'Vervaldatum';

  @override
  String get pdfValidUntil => 'Geldig tot';

  @override
  String get pdfBillTo => 'Factuur aan';

  @override
  String get pdfPreparedFor => 'Opgesteld voor';

  @override
  String get pdfDescription => 'Omschrijving';

  @override
  String get pdfQuantity => 'Aantal';

  @override
  String get pdfUnitPrice => 'Prijs per eenheid';

  @override
  String get pdfAmount => 'Bedrag';

  @override
  String get pdfVat => 'Btw';

  @override
  String get pdfDeposit => 'Aanbetaling';

  @override
  String get pdfVatNumber => 'Btw-nr.';

  @override
  String get pdfPaymentDetails => 'Betaalgegevens';

  @override
  String get pdfReverseCharge =>
      'Btw verlegd (artikel 196, Richtlijn 2006/112/EG).';

  @override
  String get pdfFooter => 'Gemaakt met TradeBill';

  @override
  String previewSend(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Factuur versturen',
      'creditNote': 'Creditnota uitreiken',
      'other': 'Offerte versturen',
    });
    return '$_temp0';
  }

  @override
  String get previewShareAgain => 'Opnieuw delen';

  @override
  String get previewMarkPaid => 'Markeren als betaald';

  @override
  String get previewToInvoice => 'Omzetten naar factuur';

  @override
  String get previewMarkAccepted => 'Markeren als geaccepteerd';

  @override
  String get previewVoid => 'Document annuleren';

  @override
  String previewVoidTitle(String number) {
    return '$number annuleren?';
  }

  @override
  String get previewVoidMessage =>
      'Het blijft in je administratie staan, gemarkeerd als geannuleerd, zodat je nummering geen gaten heeft. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get settingsBusiness => 'Bedrijf';

  @override
  String get settingsBusinessHint => 'Naam, adres, btw en betaalgegevens';

  @override
  String get homeSearchHint => 'Zoek op klant of nummer';

  @override
  String get previewRemind => 'Betalingsherinnering sturen';

  @override
  String get previewDuplicate => 'Dupliceren';

  @override
  String shareSubject(String kind, String number, String business) {
    return '$kind $number van $business';
  }

  @override
  String shareMessage(
    String client,
    String kind,
    String number,
    String amount,
    String business,
  ) {
    return 'Beste $client,\n\nIn de bijlage vind je $kind $number van $amount.\n\nMet vriendelijke groet,\n$business';
  }

  @override
  String shareReminderSubject(String number) {
    return 'Betalingsherinnering: factuur $number';
  }

  @override
  String shareReminderMessage(
    String client,
    String number,
    String amount,
    String due,
    String business,
  ) {
    return 'Beste $client,\n\nDit is een vriendelijke herinnering dat factuur $number van $amount op $due betaald had moeten zijn. De betaalgegevens vind je op de bijgevoegde factuur.\n\nHeb je al betaald? Dan bedankt, en beschouw dit bericht als niet verzonden.\n\nMet vriendelijke groet,\n$business';
  }

  @override
  String get itemsTitle => 'Prijslijst';

  @override
  String get itemsHint => 'Je diensten en materialen, klaar om toe te voegen';

  @override
  String get itemsNew => 'Nieuw item';

  @override
  String get itemsEdit => 'Item bewerken';

  @override
  String get itemsEmptyTitle => 'Je prijslijst is leeg';

  @override
  String get itemsEmptyMessage =>
      'Voeg de klussen en materialen toe die je het vaakst rekent. Ze verschijnen als je een regel toevoegt.';

  @override
  String get itemsMine => 'Jouw prijslijst';

  @override
  String get itemsSuggested => 'Suggesties';

  @override
  String get lineSaveToItems => 'Opslaan in mijn prijslijst';

  @override
  String get editorDiscount => 'Korting';

  @override
  String get editorDiscountInvalid => '0–100';

  @override
  String totalsDiscount(String rate) {
    return 'Korting $rate';
  }

  @override
  String get pdfDiscount => 'Korting';

  @override
  String get pdfSigned => 'Ondertekend';

  @override
  String get brandingTitle => 'Logo en handtekening';

  @override
  String get brandingLogo => 'Logo';

  @override
  String get brandingLogoHint => 'Staat boven aan je documenten';

  @override
  String get brandingLogoUnreadable =>
      'Die afbeelding kon niet worden gelezen. Probeer een PNG of JPG.';

  @override
  String get brandingSignature => 'Handtekening';

  @override
  String get brandingSignatureHint => 'Staat onder aan je documenten';

  @override
  String get brandingSignatureTitle => 'Teken hier';

  @override
  String get brandingSignatureDrawHint =>
      'Teken je handtekening met je vinger.';

  @override
  String get brandingSignatureClear => 'Wissen';

  @override
  String get navReports => 'Rapporten';

  @override
  String reportsYear(String year) {
    return '$year';
  }

  @override
  String get reportsPaid => 'Betaald';

  @override
  String get reportsInvoiced => 'Gefactureerd';

  @override
  String get reportsVat => 'Btw berekend';

  @override
  String get reportsByMonth => 'Ontvangsten per maand';

  @override
  String reportsWinRate(int percent) {
    return '$percent % van de offertes gewonnen';
  }

  @override
  String reportsWinRateDetail(int won, int sent) {
    return '$won van $sent verstuurd';
  }

  @override
  String get reportsTopClients => 'Topklanten';

  @override
  String get reportsNothingYet => 'Dit jaar nog niets gefactureerd.';

  @override
  String reportsExport(String year) {
    return 'Facturen $year exporteren (CSV)';
  }

  @override
  String reportsExportSubject(String year, String business) {
    return 'Facturen $year, $business';
  }

  @override
  String get reportsExportHint =>
      'Voor je boekhouder of een spreadsheet. Werkt met Excel, Google Sheets en Numbers.';

  @override
  String get playUpdateReady =>
      'Er staat een nieuwe versie van TradeBill klaar.';

  @override
  String get playUpdateRestart => 'Herstarten';

  @override
  String get playUpdateLater => 'Later';

  @override
  String get privacyLocalOnly => 'Je gegevens blijven op deze telefoon';

  @override
  String get privacyLocalOnlyHint =>
      'Geen account, geen advertenties, geen tracking. TradeBill stuurt niets naar ons. Maak een back-up in Instellingen om een kopie te bewaren.';

  @override
  String get setupTradeHint =>
      'We laden een kant-en-klare lijst met klussen en materialen voor jouw vak. Je kunt elke prijs later aanpassen.';

  @override
  String get setupBusinessTitle => 'Je bedrijf';

  @override
  String get setupBusinessHint => 'Dit komt op elke offerte en factuur.';

  @override
  String get setupContactTitle => 'Hoe klanten je bereiken en betalen';

  @override
  String get setupContactHint =>
      'Allemaal optioneel. Je kunt dit altijd toevoegen in Instellingen.';

  @override
  String get setupContinue => 'Doorgaan';

  @override
  String setupStepOf(int step, int total) {
    return 'Stap $step van $total';
  }

  @override
  String get setupBusinessGroup => 'Bedrijf';

  @override
  String get setupVatGroup => 'Btw';

  @override
  String get setupContactGroup => 'Contact';

  @override
  String get setupNameHint => 'bijv. Jansen Loodgieters';

  @override
  String setupVatNumberHint(String country) {
    return 'bijv. ${country}1234567X';
  }

  @override
  String setupCountryVat(String rate) {
    return 'Btw $rate';
  }

  @override
  String get setupPaymentFieldLabel => 'Bankgegevens of betaallink';

  @override
  String get setupPaymentFieldHint => 'IBAN, tenaamstelling of een betaallink';

  @override
  String get lineUnitHint => 'uur, m², st.';

  @override
  String get paymentRecordTitle => 'Betaling registreren';

  @override
  String paymentBalance(String amount) {
    return 'Nog te betalen: $amount';
  }

  @override
  String get paymentAmount => 'Ontvangen bedrag';

  @override
  String get paymentAmountRequired => 'Vul het ontvangen bedrag in';

  @override
  String get paymentDate => 'Ontvangen op';

  @override
  String get paymentNote => 'Kenmerk';

  @override
  String get paymentNoteHint => 'Optioneel, bijv. betalingskenmerk';

  @override
  String get paymentBank => 'Bankoverschrijving';

  @override
  String get paymentCard => 'Pin/kaart';

  @override
  String get paymentCash => 'Contant';

  @override
  String get paymentOther => 'Anders';

  @override
  String get paymentMoreThanBalance =>
      'Dit is meer dan het openstaande bedrag.';

  @override
  String get paymentRecordFull => 'Markeren als volledig betaald';

  @override
  String get paymentRecordPart => 'Deelbetaling registreren';

  @override
  String paymentPaidOf(String paid, String total) {
    return '$paid van $total betaald';
  }

  @override
  String paymentLeft(String amount) {
    return 'Nog $amount open';
  }

  @override
  String get paymentHistory => 'Betalingen';

  @override
  String get paymentRemove => 'Betaling verwijderen';

  @override
  String get pdfAmountPaid => 'Betaald';

  @override
  String get pdfBalanceDue => 'Nog te betalen';

  @override
  String get statusPartlyPaid => 'Deels betaald';

  @override
  String get defaultsTitle => 'Facturen en offertes';

  @override
  String get defaultsPaymentTerms => 'Betaaltermijn facturen';

  @override
  String get defaultsEstimateValid => 'Geldigheid offertes';

  @override
  String get defaultsOnReceipt => 'Bij ontvangst';

  @override
  String defaultsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get defaultsInvoiceNotes => 'Opmerking op elke factuur';

  @override
  String get defaultsInvoiceNotesHint => 'bijv. Bedankt voor je opdracht!';

  @override
  String get defaultsEstimateNotes => 'Opmerking op elke offerte';

  @override
  String get defaultsEstimateNotesHint =>
      'bijv. Prijs inclusief materiaal en arbeid.';

  @override
  String get styleTitle => 'Opmaak documenten';

  @override
  String get styleClassic => 'Klassiek';

  @override
  String get styleBold => 'Krachtig';

  @override
  String get styleMinimal => 'Minimaal';

  @override
  String get styleAccent => 'Accentkleur';

  @override
  String styleAccentNumber(int number) {
    return 'Kleur $number';
  }

  @override
  String get clientStatement => 'Rekeningoverzicht';

  @override
  String get clientNewInvoice => 'Nieuwe factuur';

  @override
  String get clientDocuments => 'Offertes en facturen';

  @override
  String get clientNoDocuments => 'Nog niets voor deze klant.';

  @override
  String get clientOwes => 'Nog te ontvangen';

  @override
  String clientInvoicedTotal(String amount) {
    return 'In totaal $amount gefactureerd';
  }

  @override
  String get statementTitle => 'Rekeningoverzicht';

  @override
  String get statementDate => 'Datum';

  @override
  String get statementTo => 'Rekeningoverzicht voor';

  @override
  String get statementInvoice => 'Factuur';

  @override
  String get statementTotalOwed => 'Totaal openstaand';

  @override
  String statementOverdue(String amount) {
    return '$amount achterstallig';
  }

  @override
  String get statementNothingOwed => 'Nog geen facturen.';

  @override
  String statementSubject(String business) {
    return 'Rekeningoverzicht van $business';
  }

  @override
  String statementMessage(String client, String amount, String business) {
    return 'Beste $client,\n\nIn de bijlage vind je je rekeningoverzicht. Het openstaande bedrag is nu $amount.\n\nBedankt,\n$business';
  }

  @override
  String get repeatMenu => 'Factuur herhalen';

  @override
  String get repeatTitle => 'Deze factuur herhalen';

  @override
  String get repeatHint =>
      'Op de datum verschijnt een conceptkopie, klaar om te controleren en te versturen.';

  @override
  String get repeatOff => 'Niet herhalen';

  @override
  String get repeatMonthly => 'Elke maand';

  @override
  String get repeatQuarterly => 'Elke 3 maanden';

  @override
  String get repeatYearly => 'Elk jaar';

  @override
  String repeatEveryMonths(int count) {
    return 'Elke $count maanden';
  }

  @override
  String repeatNext(String schedule, String date) {
    return '$schedule · volgende kopie $date';
  }

  @override
  String repeatMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terugkerende facturen staan klaar om te versturen',
      one: '1 terugkerende factuur staat klaar om te versturen',
    );
    return '$_temp0';
  }

  @override
  String get docCreditNote => 'Creditnota';

  @override
  String get statusIssued => 'Uitgereikt';

  @override
  String get statusCredited => 'Gecrediteerd';

  @override
  String get creditNoteCreate => 'Creditnota';

  @override
  String get pdfCreditFor => 'Betreft factuur';

  @override
  String get pdfReference => 'Uw ref.';

  @override
  String get pdfCredited => 'Gecrediteerd';

  @override
  String get lineDiscount => 'Korting';

  @override
  String get editorReference => 'Referentie van de klant';

  @override
  String get editorReferenceHint => 'Order- of werknummer (optioneel)';

  @override
  String get numberingTitle => 'Nummering';

  @override
  String numberingPrefix(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Voorvoegsel factuur',
      'creditNote': 'Voorvoegsel creditnota',
      'other': 'Voorvoegsel offerte',
    });
    return '$_temp0';
  }

  @override
  String get numberingPrefixInvalid => 'Letters en cijfers, max. 10';

  @override
  String get numberingNext => 'Volgend nummer';

  @override
  String get numberingUsed => 'Al gebruikt';

  @override
  String numberingExample(String example) {
    return 'Volgende factuur: $example';
  }

  @override
  String get paperTitle => 'Papierformaat';

  @override
  String get paperLetter => 'US Letter';

  @override
  String get receiptShare => 'Kwitantie sturen';

  @override
  String get receiptTitle => 'Kwitantie';

  @override
  String get receiptFrom => 'Ontvangen van';

  @override
  String get receiptMethod => 'Betaald met';

  @override
  String get receiptForInvoice => 'Betreft factuur';

  @override
  String get receiptPaidToDate => 'Tot nu toe betaald';

  @override
  String get receiptThanks => 'Bedankt voor je betaling.';

  @override
  String receiptSubject(String number, String business) {
    return 'Kwitantie $number van $business';
  }

  @override
  String receiptMessage(
    String client,
    String amount,
    String invoice,
    String business,
  ) {
    return 'Beste $client,\n\nBedankt voor je betaling van $amount voor factuur $invoice. De kwitantie zit in de bijlage.\n\nMet vriendelijke groet,\n$business';
  }

  @override
  String reminderOverdueTitle(String number) {
    return '$number is te laat';
  }

  @override
  String reminderOverdueBody(String client, String amount) {
    return '$client moet nog $amount betalen. Tik om een herinnering te sturen.';
  }

  @override
  String reminderRepeatTitle(String client) {
    return 'Factuur voor $client is aan de beurt';
  }

  @override
  String get reminderRepeatBody =>
      'Je terugkerende factuur staat klaar om te controleren en te versturen.';

  @override
  String get remindersTitle => 'Betalingsherinneringen';

  @override
  String get remindersHint => 'Een melding de ochtend na de vervaldatum';

  @override
  String get remindersDenied =>
      'Meldingen voor TradeBill staan uit in de telefooninstellingen.';

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Goedemorgen',
      'afternoon': 'Goedemiddag',
      'other': 'Goedenavond',
    });
    return '$_temp0';
  }

  @override
  String get homeNewInvoice => 'Nieuwe factuur';

  @override
  String homeOverdueCount(int count) {
    return '$count te laat';
  }

  @override
  String get homeShortcutPayment => 'Betaling';

  @override
  String get homeShortcutClient => 'Klant';

  @override
  String get homeNothingOwed => 'Er zijn nu geen openstaande facturen.';

  @override
  String get homePickInvoice => 'Welke factuur is betaald?';

  @override
  String get homePaymentSaved => 'Betaling opgeslagen';

  @override
  String get editorTabEdit => 'Bewerken';

  @override
  String get editorTabPreview => 'Voorbeeld';

  @override
  String get editorSave => 'Opslaan';

  @override
  String get editorItems => 'Regels';

  @override
  String get editorNumberLater => 'Nummer volgt bij opslaan';

  @override
  String get editorReferenceShort => 'Ordernummer';

  @override
  String detailDueOn(String date) {
    return 'vervalt $date';
  }

  @override
  String detailStillOwes(String client) {
    return '$client moet nog betalen';
  }

  @override
  String detailOfTotal(String total, String paid) {
    return 'van $total · $paid ontvangen';
  }

  @override
  String get detailOpenPdf => 'Openen';

  @override
  String get activityTitle => 'Activiteit';

  @override
  String get activityCreated => 'Aangemaakt';

  @override
  String get activityFromEstimate => 'Omgezet uit offerte';

  @override
  String get activitySent => 'Verzonden';

  @override
  String activityReceived(String amount, String method) {
    return '$amount ontvangen · $method';
  }

  @override
  String activityCredited(String amount, String note) {
    return '$amount gecrediteerd · $note';
  }

  @override
  String get activityDue => 'Vervalt';

  @override
  String get setupLookTitle => 'Kies je stijl';

  @override
  String get setupLookHint =>
      'Geldt voor al je facturen en offertes. Altijd aan te passen.';

  @override
  String get playUpdateRequiredTitle => 'Update vereist';

  @override
  String get playUpdateRequiredBody =>
      'Deze versie heeft een fout die in de nieuwe is opgelost. Je facturen en klanten blijven veilig op deze telefoon. Werk bij om verder te gaan.';

  @override
  String get playUpdateRequiredButton => 'Nu bijwerken';

  @override
  String get signAction => 'Klant tekent';

  @override
  String get signTitle => 'Handtekening klant';

  @override
  String signStatement(String number, String total) {
    return 'Ik ga akkoord met offerte $number voor $total, zoals beschreven.';
  }

  @override
  String get signName => 'Voor- en achternaam';

  @override
  String get signHere => 'Teken hier met je vinger';

  @override
  String get signAccept => 'Akkoord en tekenen';

  @override
  String activitySigned(String name) {
    return 'Getekend door $name';
  }

  @override
  String get pdfLabourIncluded => 'Waarvan arbeid';

  @override
  String get pdfLabourIncluded35a => 'Arbeidskosten inbegrepen (§ 35a EStG)';

  @override
  String get pdfScanToPay => 'Scan om te betalen';

  @override
  String get pdfAcceptedBy => 'Akkoord en getekend door';

  @override
  String get lineLabour => 'Arbeid (werktijd)';

  @override
  String get lineLabourHint => 'Staat apart op de factuur.';

  @override
  String get setupVatExemptLabel => 'Tekst als je geen btw rekent';

  @override
  String get setupVatExemptHint => 'bijv. Vrijgesteld van btw (KOR)';

  @override
  String get setupIbanLabel => 'IBAN';

  @override
  String get setupIbanInvalid =>
      'Deze IBAN lijkt niet te kloppen. Controleer op typfouten.';

  @override
  String get setupBicLabel => 'BIC (optioneel)';

  @override
  String get setupBicHint => 'Alleen nodig buiten de EU';

  @override
  String get setupBicInvalid => 'Een BIC heeft 8 of 11 letters en cijfers.';

  @override
  String get setupIbanQrHint =>
      'Met je IBAN krijgen eurofacturen een QR-code die klanten in hun bankapp scannen om precies het bedrag te betalen.';

  @override
  String get taxGeneric => 'Belasting';

  @override
  String get clientsStatCount => 'Klanten';

  @override
  String get clientsFilterOwing => 'Openstaand';

  @override
  String get clientsSort => 'Sorteren';

  @override
  String get clientsSortName => 'Naam';

  @override
  String get clientsSortOwed => 'Hoogste saldo';

  @override
  String get clientsSortRecent => 'Recent actief';

  @override
  String clientWorkSummary(int invoices, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      invoices,
      locale: localeName,
      other: '$invoices facturen',
      one: '1 factuur',
      zero: 'Geen facturen',
    );
    return '$_temp0 · laatst $date';
  }

  @override
  String get clientPaidUp => 'Alles betaald';

  @override
  String get clientCall => 'Bellen';

  @override
  String get clientMail => 'E-mail';

  @override
  String get clientMap => 'Kaart';

  @override
  String get clientCopied => 'Gekopieerd';

  @override
  String get clientDetailsTitle => 'Gegevens';

  @override
  String clientPaidAmount(String amount) {
    return '$amount betaald';
  }

  @override
  String get clientOpenEstimates => 'Open offertes';

  @override
  String clientEstimateSummary(int estimates, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      estimates,
      locale: localeName,
      other: '$estimates offertes',
      one: '1 offerte',
    );
    return '$_temp0 · laatst $date';
  }

  @override
  String get withholdingTax => 'Inhouding';

  @override
  String get editorWithholdingInvalid => '0–50';

  @override
  String get setupWithholdingLabel => 'Gebruikelijke inhouding (%)';

  @override
  String get setupWithholdingHint =>
      'Inkomstenbelasting die zakelijke klanten op je facturen inhouden en voor je afdragen. Nieuwe facturen beginnen hiermee; 0 = geen.';

  @override
  String pricesIncludeTax(String tax) {
    return 'Prijzen incl. $tax';
  }

  @override
  String pricesIncludeTaxHint(String tax) {
    return 'Voor particulieren: de $tax wordt uit de ingevoerde prijzen gehaald in plaats van erbij opgeteld.';
  }

  @override
  String get pdfIncluded => 'waarvan';

  @override
  String get navExpenses => 'Uitgaven';

  @override
  String get expensesEmptyTitle => 'Nog geen uitgaven';

  @override
  String get expensesEmptyMessage =>
      'Voeg bonnetjes toe bij aankoop: materiaal, brandstof, gereedschap. Winst en terug te krijgen btw worden voor je berekend.';

  @override
  String get expenseNew => 'Nieuwe uitgave';

  @override
  String get expenseEdit => 'Uitgave';

  @override
  String get expenseDate => 'Datum';

  @override
  String get expenseSupplier => 'Betaald aan';

  @override
  String get expenseSupplierHint => 'Winkel of bedrijf';

  @override
  String get expenseDescription => 'Waarvoor';

  @override
  String get expenseDescriptionHint => 'bijv. koperen buis, 15 mm';

  @override
  String get expenseCategory => 'Soort';

  @override
  String get expenseAmount => 'Betaald bedrag';

  @override
  String expenseVat(String tax) {
    return '$tax op de bon';
  }

  @override
  String get expenseVatHint =>
      'Tik op een tarief om het uit het bedrag te berekenen';

  @override
  String get expenseReceipt => 'Bon';

  @override
  String get expenseTakePhoto => 'Foto maken';

  @override
  String get expenseChoosePhoto => 'Uit galerij';

  @override
  String get expenseRemovePhoto => 'Foto verwijderen';

  @override
  String get expensePhotoFailed => 'Foto ophalen mislukt';

  @override
  String get expenseAmountRequired => 'Vul het betaalde bedrag in';

  @override
  String get expenseVatTooHigh => 'Moet lager zijn dan het bedrag';

  @override
  String get expenseNameRequired =>
      'Vul in aan wie je betaald hebt of waarvoor';

  @override
  String get expenseDeleteTitle => 'Deze uitgave verwijderen?';

  @override
  String get expenseDeleteMessage =>
      'De uitgave en de foto van de bon worden van deze telefoon verwijderd.';

  @override
  String expensesYearTotal(String year) {
    return 'Uitgegeven in $year';
  }

  @override
  String get expenseCatMaterials => 'Materiaal';

  @override
  String get expenseCatTools => 'Gereedschap';

  @override
  String get expenseCatFuel => 'Brandstof';

  @override
  String get expenseCatVehicle => 'Voertuig';

  @override
  String get expenseCatPhone => 'Telefoon & internet';

  @override
  String get expenseCatOffice => 'Kantoor';

  @override
  String get expenseCatInsurance => 'Verzekering';

  @override
  String get expenseCatTravel => 'Reizen';

  @override
  String get expenseCatOther => 'Overig';

  @override
  String get reportsExpenses => 'Uitgaven';

  @override
  String get reportsProfit => 'Winst';

  @override
  String get reportsVatDue => 'Te betalen btw';

  @override
  String get reportsProfitHint =>
      'Gefactureerd zonder btw, min uitgaven. Vóór inkomstenbelasting.';

  @override
  String reportsExportExpenses(String year) {
    return 'Uitgaven $year exporteren (CSV)';
  }

  @override
  String get distanceKm => 'km';

  @override
  String get distanceMiles => 'mi';

  @override
  String get expenseCatMileage => 'Kilometers';

  @override
  String get expenseDistance => 'Afstand';

  @override
  String get expenseDistanceRequired => 'Vul de afstand in';

  @override
  String expenseTripRate(String unit) {
    return 'Tarief per $unit';
  }

  @override
  String expenseTripTotal(String amount) {
    return 'Vergoeding: $amount';
  }

  @override
  String get expenseTripPurpose => 'Rit';

  @override
  String get expenseTripHint => 'bijv. klus Hoofdstraat, heen en terug';

  @override
  String setupMileageLabel(String unit) {
    return 'Kilometertarief per $unit';
  }

  @override
  String get setupMileageHint =>
      'Voor ritten met je eigen auto. Een startwaarde: controleer het officiële tarief van dit jaar.';

  @override
  String get timeTitle => 'Uren';

  @override
  String get timeStart => 'Timer starten';

  @override
  String get timeStop => 'Stop';

  @override
  String get timeWorkingOn => 'Waar werk je aan?';

  @override
  String get timeClient => 'Klant';

  @override
  String get timeNoClient => 'Geen klant';

  @override
  String get timeAdd => 'Uren toevoegen';

  @override
  String get timeAddTitle => 'Gewerkte tijd';

  @override
  String get timeHours => 'Uren';

  @override
  String get timeHoursInvalid => 'Vul de gewerkte uren in';

  @override
  String get timeToBill => 'Nog niet gefactureerd';

  @override
  String get timeBilled => 'Gefactureerd';

  @override
  String get timeBillButton => 'Factuur maken';

  @override
  String get timeHourlyRate => 'Uurtarief';

  @override
  String get timeEmptyTitle => 'Nog geen uren geregistreerd';

  @override
  String get timeEmptyMessage =>
      'Start de timer als een klus begint en stop hem als je weggaat. Met één tik worden de uren een factuur.';

  @override
  String timeLine(String date) {
    return 'Werk op $date';
  }

  @override
  String get timeDeleteTitle => 'Deze uren verwijderen?';

  @override
  String get timeUnit => 'uur';

  @override
  String timeTotalHours(String hours) {
    return '$hours uur';
  }
}
