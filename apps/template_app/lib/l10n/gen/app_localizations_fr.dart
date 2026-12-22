// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'TradeBill';

  @override
  String get navNotes => 'Notes';

  @override
  String get navSettings => 'Réglages';

  @override
  String get notesTitle => 'Notes';

  @override
  String get notesSearchHint => 'Rechercher dans les notes';

  @override
  String get notesEmptyTitle => 'Aucune note pour le moment';

  @override
  String get notesEmptyMessage =>
      'Vos notes restent sur cet appareil et fonctionnent sans internet.';

  @override
  String get notesNoResults => 'Aucun résultat pour votre recherche';

  @override
  String get noteNew => 'Nouvelle note';

  @override
  String get noteEdit => 'Modifier la note';

  @override
  String get noteUntitled => 'Sans titre';

  @override
  String get noteTitleLabel => 'Titre';

  @override
  String get noteBodyLabel => 'Écrivez quelque chose…';

  @override
  String get noteSaved => 'Note enregistrée';

  @override
  String get noteDeleted => 'Note supprimée';

  @override
  String get noteDeleteTitle => 'Supprimer cette note ?';

  @override
  String get noteDeleteMessage => 'Cette action est irréversible.';

  @override
  String get noteTitleRequired => 'Veuillez donner un titre à la note';

  @override
  String noteTitleTooLong(int max) {
    return 'Le titre doit faire moins de $max caractères';
  }

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionRefresh => 'Actualiser';

  @override
  String get errorGeneric => 'Une erreur s’est produite. Veuillez réessayer.';

  @override
  String get errorOffline => 'Vous êtes hors ligne. Vérifiez votre connexion.';

  @override
  String get errorTimeout =>
      'Le serveur met trop de temps à répondre. Réessayez dans un instant.';

  @override
  String get errorServer =>
      'Le serveur a rencontré un problème. Réessayez dans un instant.';

  @override
  String get errorSession =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get errorNotFound => 'Cet élément n’existe plus.';

  @override
  String get errorConflict =>
      'Cet élément a été modifié sur un autre appareil. Actualisez et réessayez.';

  @override
  String get errorStorage =>
      'Impossible d’enregistrer sur cet appareil. Le stockage est-il plein ?';

  @override
  String get errorValidation => 'Veuillez vérifier les champs en surbrillance.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get languageSystem => 'Système';

  @override
  String get settingsData => 'Données';

  @override
  String get dataModeOffline =>
      'Hors ligne — les données restent sur cet appareil';

  @override
  String get dataModeOnline => 'En ligne — les données sont sur le serveur';

  @override
  String get dataModeHybrid =>
      'Hybride — fonctionne hors ligne, se synchronise en ligne';

  @override
  String get syncNow => 'Synchroniser';

  @override
  String get syncNever => 'Pas encore synchronisé';

  @override
  String get syncInProgress => 'Synchronisation…';

  @override
  String syncLastAt(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'yMMMd Hm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'Dernière synchronisation : $timeString';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en attente',
      one: '1 modification en attente',
      zero: 'Toutes les modifications sont synchronisées',
    );
    return '$_temp0';
  }

  @override
  String get offlineBannerOnline =>
      'Vous êtes hors ligne. Certaines actions nécessitent une connexion.';

  @override
  String get offlineBannerHybrid =>
      'Vous êtes hors ligne. Vos modifications sont enregistrées et seront synchronisées plus tard.';

  @override
  String get settingsAccount => 'Compte';

  @override
  String get settingsBackup => 'Sauvegarde';

  @override
  String get loginTitle => 'Connexion';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Saisissez une adresse e-mail valide';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginPasswordRequired => 'Saisissez votre mot de passe';

  @override
  String get loginSubmit => 'Se connecter';

  @override
  String get loginWrongCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutTitle => 'Se déconnecter ?';

  @override
  String get signOutMessage =>
      'Vous devrez vous reconnecter pour utiliser l’app.';

  @override
  String get onboarding1Title => 'Rapide et simple';

  @override
  String get onboarding1Body => 'Tout ce dont vous avez besoin, en un geste.';

  @override
  String get onboarding2Title => 'Fonctionne sans internet';

  @override
  String get onboarding2Body =>
      'Continuez à travailler hors ligne. Vos données sont enregistrées sur l’appareil.';

  @override
  String get onboarding3Title => 'À vous, en toute confidentialité';

  @override
  String get onboarding3Body =>
      'Vos données restent en sécurité et sous votre contrôle.';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get backupExport => 'Sauvegarder dans un fichier';

  @override
  String get backupExportHint =>
      'Enregistrez toutes vos données et conservez le fichier en lieu sûr.';

  @override
  String get backupRestore => 'Restaurer depuis un fichier';

  @override
  String get backupRestoreHint =>
      'Remplacer les données de cet appareil par une sauvegarde.';

  @override
  String get backupRestoreTitle => 'Remplacer toutes les données ?';

  @override
  String get backupRestoreMessage =>
      'Tout le contenu de cet appareil sera remplacé par la sauvegarde. Cette action est irréversible.';

  @override
  String backupRestored(int rows) {
    return '$rows enregistrements restaurés';
  }

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateRequiredMessage =>
      'Cette version n’est plus prise en charge. Veuillez mettre à jour l’app pour continuer.';

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateAvailable => 'Une nouvelle version est disponible';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get settingsSecurity => 'Sécurité';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get appLockSwitch => 'Verrouiller par empreinte ou visage';

  @override
  String get appLockHint =>
      'Demander le déverrouillage à l’ouverture de l’app ou après 30 secondes d’absence.';

  @override
  String get appLockUnavailable =>
      'Cet appareil n’a ni empreinte, ni reconnaissance faciale, ni code de verrouillage.';

  @override
  String get appLockTitle => 'App verrouillée';

  @override
  String get appLockUnlock => 'Déverrouiller';

  @override
  String get appLockReason => 'Déverrouillez pour continuer';

  @override
  String get notificationsAllow => 'Autoriser les notifications';

  @override
  String get notificationsAllowed => 'Les notifications sont activées';

  @override
  String get notificationsDenied =>
      'Les notifications sont désactivées. Vous pouvez les activer dans les réglages du système.';

  @override
  String get notificationsTest => 'Envoyer un rappel test';

  @override
  String get notificationsTestHint =>
      'Arrive dans 5 secondes, même si vous fermez l’app.';

  @override
  String get notificationsTestScheduled => 'Rappel programmé dans 5 secondes';

  @override
  String get notificationsTestTitle => 'Ça marche !';

  @override
  String get notificationsTestBody => 'Touchez pour ouvrir les réglages.';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountTitle => 'Supprimer votre compte ?';

  @override
  String get deleteAccountMessage =>
      'Votre compte et ses données seront supprimés du serveur et de cet appareil. Cette action est irréversible.';

  @override
  String get settingsPrivacy => 'Confidentialité';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get privacyAnalytics => 'Partager les statistiques d’utilisation';

  @override
  String get privacyAnalyticsHint =>
      'Écrans et actions anonymes, pour améliorer l’app.';

  @override
  String get privacyCrashReports => 'Envoyer les rapports de plantage';

  @override
  String get privacyCrashReportsHint =>
      'Détails techniques en cas de problème. Aucune donnée personnelle.';

  @override
  String get aboutPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get aboutTerms => 'Conditions d’utilisation';

  @override
  String get aboutLicenses => 'Licences open source';

  @override
  String get aboutVersion => 'Version';

  @override
  String get reviewSection => 'Votre avis';

  @override
  String get reviewRateApp => 'Noter l’app';

  @override
  String get reviewRateAppHint =>
      'Votre avis aide d’autres personnes à trouver l’app';

  @override
  String get notificationsWhy =>
      'Nous utilisons les notifications uniquement pour les rappels que vous programmez vous-même. Vous pouvez les désactiver à tout moment.';

  @override
  String get permissionContinue => 'Continuer';

  @override
  String get permissionNotNow => 'Pas maintenant';

  @override
  String get permissionBlocked =>
      'Cette autorisation est désactivée. Vous pouvez l’accorder dans les réglages système de l’app.';

  @override
  String get permissionOpenSettings => 'Ouvrir les réglages';

  @override
  String get debugMenu => 'Menu développeur';

  @override
  String get debugMenuHint =>
      'Serveur, journal réseau, synchronisation et outils de test. Absent des versions de production.';

  @override
  String get debugBuild => 'Build';

  @override
  String get debugEnvironment => 'Environnement';

  @override
  String get debugDataMode => 'Mode de données';

  @override
  String get debugServer => 'Serveur';

  @override
  String get debugBaseUrl => 'URL de base de l’API';

  @override
  String get debugBaseUrlHint => 'Vide = valeur du fichier env';

  @override
  String get debugMockServer => 'Serveur simulé';

  @override
  String get debugMockServerHint =>
      'Répondre à chaque requête depuis la mémoire, sans backend';

  @override
  String get debugSave => 'Enregistrer';

  @override
  String get debugReset => 'Réinitialiser';

  @override
  String get debugRestartToApply =>
      'Enregistré. Redémarrez l’app pour appliquer.';

  @override
  String get debugSlowNetwork => 'Réseau lent (2 s)';

  @override
  String get debugFlakyNetwork => 'Réseau instable (30 % d’échecs)';

  @override
  String get debugClearMockData => 'Effacer les données du serveur simulé';

  @override
  String get debugCleared => 'Effacé';

  @override
  String get debugNetworkLog => 'Journal réseau';

  @override
  String debugRequestCount(int count) {
    return '$count requêtes';
  }

  @override
  String get debugNoRequests => 'Aucune requête pour le moment';

  @override
  String get debugClear => 'Effacer';

  @override
  String get debugSync => 'Synchronisation';

  @override
  String get debugPending => 'En attente de synchronisation';

  @override
  String get debugLastSynced => 'Dernière synchronisation';

  @override
  String get debugNever => 'Jamais';

  @override
  String get debugSyncNow => 'Synchroniser';

  @override
  String get debugFlags => 'Configuration distante';

  @override
  String get debugNoFlags => 'Aucun flag';

  @override
  String get debugRefresh => 'Actualiser';

  @override
  String get debugTools => 'Outils';

  @override
  String get debugTestNotification => 'Afficher une notification test';

  @override
  String get debugTestCrash => 'Envoyer un rapport de plantage test';

  @override
  String get debugTestCrashSent =>
      'Rapport de plantage test envoyé (si les rapports sont activés)';

  @override
  String get navDocuments => 'Documents';

  @override
  String get navClients => 'Clients';

  @override
  String get actionEdit => 'Modifier';

  @override
  String get actionMore => 'Plus d’options';

  @override
  String get actionDone => 'OK';

  @override
  String get homeTitle => 'Vue d’ensemble';

  @override
  String get homeOutstanding => 'À encaisser';

  @override
  String homePaidIn(String month) {
    return 'Encaissé en $month';
  }

  @override
  String get homeEmptyTitle => 'Aucun devis ni facture pour le moment';

  @override
  String get homeEmptyMessage =>
      'Touchez « Nouvelle facture » pour commencer. Cela prend environ une minute.';

  @override
  String get homeFilterEmpty => 'Rien ici pour le moment';

  @override
  String get filterAll => 'Tout';

  @override
  String get filterEstimates => 'Devis';

  @override
  String get filterInvoices => 'Factures';

  @override
  String get filterUnpaid => 'Impayées';

  @override
  String get docEstimate => 'Devis';

  @override
  String get docInvoice => 'Facture';

  @override
  String get statusDraft => 'Brouillon';

  @override
  String statusSent(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Envoyée',
      'creditNote': 'Émis',
      'other': 'Envoyé',
    });
    return '$_temp0';
  }

  @override
  String get statusAccepted => 'Accepté';

  @override
  String get statusPaid => 'Payée';

  @override
  String statusVoid(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Annulée',
      'creditNote': 'Annulé',
      'other': 'Annulé',
    });
    return '$_temp0';
  }

  @override
  String get statusOverdue => 'En retard';

  @override
  String get tradePlumber => 'Plombier';

  @override
  String get tradeElectrician => 'Électricien';

  @override
  String get tradePainter => 'Peintre';

  @override
  String get tradeCleaner => 'Agent d’entretien';

  @override
  String get tradeHandyman => 'Multiservices';

  @override
  String get tradeOther => 'Autre métier';

  @override
  String get setupWelcomeTitle => 'Configurons votre entreprise';

  @override
  String get setupWelcomeMessage =>
      'Ces informations figurent sur chaque devis et chaque facture. Vous pouvez les modifier à tout moment dans les réglages.';

  @override
  String get setupEditTitle => 'Informations de l’entreprise';

  @override
  String get setupTradeLabel => 'Quel est votre métier ?';

  @override
  String get setupNameLabel => 'Nom de l’entreprise';

  @override
  String get setupNameRequired => 'Veuillez saisir le nom de votre entreprise';

  @override
  String setupNameTooLong(int max) {
    return 'Le nom doit faire moins de $max caractères';
  }

  @override
  String get setupCountryLabel => 'Pays et devise';

  @override
  String get setupVatRegistered => 'Assujetti à la TVA';

  @override
  String get setupVatRegisteredHint =>
      'Ajoute la TVA à vos prix et votre N° de TVA à vos factures.';

  @override
  String get setupVatNumberLabel => 'N° de TVA';

  @override
  String get setupVatNumberRequired => 'Veuillez saisir votre N° de TVA';

  @override
  String get setupVatRateLabel => 'Taux habituel';

  @override
  String get setupAddressLabel => 'Adresse de l’entreprise';

  @override
  String get setupEmailLabel => 'E-mail';

  @override
  String get setupPhoneLabel => 'Téléphone';

  @override
  String get setupPaymentLabel => 'Coordonnées de paiement';

  @override
  String get setupPaymentHint =>
      'Imprimées sur les factures, par ex. votre IBAN ou un lien de paiement.';

  @override
  String get setupPrivacyNote =>
      'Pas de compte, pas de publicité. Vos données restent sur ce téléphone.';

  @override
  String get setupStart => 'Commencer';

  @override
  String get countryIE => 'Irlande';

  @override
  String get countryGB => 'Royaume-Uni';

  @override
  String get countryDE => 'Allemagne';

  @override
  String get countryAT => 'Autriche';

  @override
  String get countryNL => 'Pays-Bas';

  @override
  String get countryBE => 'Belgique';

  @override
  String get countryFR => 'France';

  @override
  String get countryES => 'Espagne';

  @override
  String get countryPT => 'Portugal';

  @override
  String get countryIT => 'Italie';

  @override
  String get countryPL => 'Pologne';

  @override
  String get countrySE => 'Suède';

  @override
  String get countryDK => 'Danemark';

  @override
  String get countryFI => 'Finlande';

  @override
  String get countryUS => 'États-Unis';

  @override
  String get countryCA => 'Canada';

  @override
  String get countryAU => 'Australie';

  @override
  String get clientPickTitle => 'Choisir un client';

  @override
  String get clientNew => 'Nouveau client';

  @override
  String get clientEdit => 'Modifier le client';

  @override
  String get clientSearchHint => 'Rechercher un client';

  @override
  String get clientsEmptyTitle => 'Aucun client pour le moment';

  @override
  String get clientsEmptyMessage =>
      'Ajoutez les particuliers et les entreprises pour qui vous travaillez.';

  @override
  String get clientsNoResults => 'Aucun client ne correspond à votre recherche';

  @override
  String get clientNameLabel => 'Nom ou entreprise';

  @override
  String get clientNameRequired => 'Veuillez saisir un nom';

  @override
  String clientNameTooLong(int max) {
    return 'Le nom doit faire moins de $max caractères';
  }

  @override
  String get clientEmailLabel => 'E-mail';

  @override
  String get clientEmailInvalid => 'Cette adresse e-mail semble incorrecte';

  @override
  String get clientPhoneLabel => 'Téléphone';

  @override
  String get clientAddressLabel => 'Adresse';

  @override
  String get clientVatLabel => 'N° de TVA du client (facultatif)';

  @override
  String get clientVatHint =>
      'Pour les clients professionnels. Nécessaire pour les factures en autoliquidation.';

  @override
  String get lineAddTitle => 'Ajouter une ligne';

  @override
  String get lineBlank => 'Ligne vide';

  @override
  String get lineEditTitle => 'Ligne';

  @override
  String get lineDescription => 'Désignation';

  @override
  String get lineDescriptionRequired =>
      'Chaque ligne doit avoir une désignation';

  @override
  String get lineQuantity => 'Quantité';

  @override
  String get lineQuantityRequired => 'Saisissez une quantité supérieure à zéro';

  @override
  String get lineUnit => 'Unité';

  @override
  String get linePrice => 'Prix unitaire';

  @override
  String get lineVat => 'TVA';

  @override
  String lineAmount(String amount) {
    return 'Montant $amount';
  }

  @override
  String get editorSaveAndPreview => 'Enregistrer et prévisualiser';

  @override
  String get editorChooseClient => 'Choisir un client';

  @override
  String get editorClientLabel => 'Client';

  @override
  String get editorClientRequired => 'Choisissez le destinataire';

  @override
  String get editorLinesRequired => 'Ajoutez au moins une ligne';

  @override
  String get editorAddLine => 'Ajouter une ligne';

  @override
  String get editorAddFromList => 'Ajouter depuis les tarifs';

  @override
  String get editorSwipeHint =>
      'Touchez une ligne pour la modifier, balayez vers la gauche pour la supprimer.';

  @override
  String get editorDueDate => 'Échéance de paiement';

  @override
  String get editorValidUntil => 'Valable jusqu’au';

  @override
  String get editorDeposit => 'Acompte';

  @override
  String get editorNone => 'Aucun';

  @override
  String get editorNotes => 'Notes';

  @override
  String get editorNotesHint =>
      'Conditions, prestations incluses, mot de remerciement…';

  @override
  String get totalsSubtotal => 'Sous-total';

  @override
  String totalsVat(String rate) {
    return 'TVA $rate';
  }

  @override
  String totalsDeposit(int percent) {
    return 'Acompte demandé ($percent %)';
  }

  @override
  String get totalsTotal => 'Total';

  @override
  String get pdfNumber => 'N°';

  @override
  String get pdfIssued => 'Date d’émission';

  @override
  String get pdfDue => 'Échéance';

  @override
  String get pdfValidUntil => 'Valable jusqu’au';

  @override
  String get pdfBillTo => 'Facturé à';

  @override
  String get pdfPreparedFor => 'Établi pour';

  @override
  String get pdfDescription => 'Désignation';

  @override
  String get pdfQuantity => 'Qté';

  @override
  String get pdfUnitPrice => 'Prix unitaire';

  @override
  String get pdfAmount => 'Montant';

  @override
  String get pdfVat => 'TVA';

  @override
  String get pdfDeposit => 'Acompte';

  @override
  String get pdfVatNumber => 'N° de TVA';

  @override
  String get pdfPaymentDetails => 'Coordonnées de paiement';

  @override
  String get pdfReverseCharge =>
      'Autoliquidation – TVA due par le preneur (art. 196 de la directive 2006/112/CE)';

  @override
  String get pdfFooter => 'Réalisé avec TradeBill';

  @override
  String previewSend(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Envoyer la facture',
      'creditNote': 'Émettre l’avoir',
      'other': 'Envoyer le devis',
    });
    return '$_temp0';
  }

  @override
  String get previewShareAgain => 'Partager à nouveau';

  @override
  String get previewMarkPaid => 'Marquer comme payée';

  @override
  String get previewToInvoice => 'Transformer en facture';

  @override
  String get previewMarkAccepted => 'Marquer comme accepté';

  @override
  String get previewVoid => 'Annuler le document';

  @override
  String previewVoidTitle(String number) {
    return 'Annuler $number ?';
  }

  @override
  String get previewVoidMessage =>
      'Le document reste dans vos archives, marqué comme annulé, pour que votre numérotation ne présente aucun trou. Cette action est irréversible.';

  @override
  String get settingsBusiness => 'Entreprise';

  @override
  String get settingsBusinessHint =>
      'Nom, adresse, TVA et coordonnées de paiement';

  @override
  String get homeSearchHint => 'Rechercher par client ou numéro';

  @override
  String get previewRemind => 'Envoyer une relance';

  @override
  String get previewDuplicate => 'Dupliquer';

  @override
  String shareSubject(String kind, String number, String business) {
    return '$kind $number – $business';
  }

  @override
  String shareMessage(
    String client,
    String kind,
    String number,
    String amount,
    String business,
  ) {
    return 'Bonjour $client,\n\nVous trouverez ci-joint : $kind n° $number, d’un montant de $amount.\n\nBien cordialement,\n$business';
  }

  @override
  String shareReminderSubject(String number) {
    return 'Relance de paiement : facture $number';
  }

  @override
  String shareReminderMessage(
    String client,
    String number,
    String amount,
    String due,
    String business,
  ) {
    return 'Bonjour $client,\n\nNous nous permettons de vous rappeler que la facture $number d’un montant de $amount était à régler le $due. Vous trouverez les coordonnées de paiement sur la facture ci-jointe.\n\nSi vous avez déjà effectué le règlement, nous vous en remercions et vous prions de ne pas tenir compte de ce message.\n\nBien cordialement,\n$business';
  }

  @override
  String get itemsTitle => 'Tarifs';

  @override
  String get itemsHint => 'Vos prestations et fournitures, prêtes à ajouter';

  @override
  String get itemsNew => 'Nouvel article';

  @override
  String get itemsEdit => 'Modifier l’article';

  @override
  String get itemsEmptyTitle => 'Aucun tarif pour le moment';

  @override
  String get itemsEmptyMessage =>
      'Ajoutez les prestations et fournitures que vous facturez le plus souvent. Elles s’affichent quand vous ajoutez une ligne.';

  @override
  String get itemsMine => 'Vos tarifs';

  @override
  String get itemsSuggested => 'Suggestions';

  @override
  String get lineSaveToItems => 'Enregistrer dans mes tarifs';

  @override
  String get editorDiscount => 'Remise';

  @override
  String get editorDiscountInvalid => '0–100';

  @override
  String totalsDiscount(String rate) {
    return 'Remise $rate';
  }

  @override
  String get pdfDiscount => 'Remise';

  @override
  String get pdfSigned => 'Signature';

  @override
  String get brandingTitle => 'Logo et signature';

  @override
  String get brandingLogo => 'Logo';

  @override
  String get brandingLogoHint => 'Affiché en haut de vos documents';

  @override
  String get brandingLogoUnreadable =>
      'Impossible de lire cette image. Essayez un PNG ou un JPG.';

  @override
  String get brandingSignature => 'Signature';

  @override
  String get brandingSignatureHint => 'Imprimée à la fin de vos documents';

  @override
  String get brandingSignatureTitle => 'Signez ici';

  @override
  String get brandingSignatureDrawHint =>
      'Tracez votre signature avec le doigt.';

  @override
  String get brandingSignatureClear => 'Effacer';

  @override
  String get navReports => 'Rapports';

  @override
  String reportsYear(String year) {
    return '$year';
  }

  @override
  String get reportsPaid => 'Encaissé';

  @override
  String get reportsInvoiced => 'Facturé';

  @override
  String get reportsVat => 'TVA collectée';

  @override
  String get reportsByMonth => 'Encaissements par mois';

  @override
  String reportsWinRate(int percent) {
    return '$percent % des devis acceptés';
  }

  @override
  String reportsWinRateDetail(int won, int sent) {
    return '$won sur $sent envoyés';
  }

  @override
  String get reportsTopClients => 'Meilleurs clients';

  @override
  String get reportsNothingYet => 'Rien de facturé cette année pour le moment.';

  @override
  String reportsExport(String year) {
    return 'Exporter les factures $year (CSV)';
  }

  @override
  String reportsExportSubject(String year, String business) {
    return 'Factures $year, $business';
  }

  @override
  String get reportsExportHint =>
      'Pour votre comptable ou un tableur. Compatible avec Excel, Google Sheets et Numbers.';

  @override
  String get playUpdateReady => 'Une nouvelle version de TradeBill est prête.';

  @override
  String get playUpdateRestart => 'Redémarrer';

  @override
  String get playUpdateLater => 'Plus tard';

  @override
  String get privacyLocalOnly => 'Vos données restent sur ce téléphone';

  @override
  String get privacyLocalOnlyHint =>
      'Pas de compte, pas de publicité, pas de pistage. TradeBill ne nous envoie rien. Faites une sauvegarde dans les réglages pour en garder une copie.';

  @override
  String get setupTradeHint =>
      'Nous chargerons une liste de prestations et fournitures adaptée à votre métier. Vous pourrez modifier chaque prix ensuite.';

  @override
  String get setupBusinessTitle => 'Votre entreprise';

  @override
  String get setupBusinessHint =>
      'Ces informations sont imprimées sur chaque devis et chaque facture.';

  @override
  String get setupContactTitle =>
      'Comment vos clients vous contactent et vous paient';

  @override
  String get setupContactHint =>
      'Tout est facultatif. Vous pouvez compléter à tout moment dans les réglages.';

  @override
  String get setupContinue => 'Continuer';

  @override
  String setupStepOf(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get setupBusinessGroup => 'Entreprise';

  @override
  String get setupVatGroup => 'TVA';

  @override
  String get setupContactGroup => 'Contact';

  @override
  String get setupNameHint => 'par ex. Martin Plomberie';

  @override
  String setupVatNumberHint(String country) {
    return 'par ex. ${country}1234567X';
  }

  @override
  String setupCountryVat(String rate) {
    return 'TVA $rate';
  }

  @override
  String get setupPaymentFieldLabel =>
      'Coordonnées bancaires ou lien de paiement';

  @override
  String get setupPaymentFieldHint =>
      'IBAN, titulaire du compte ou lien de paiement';

  @override
  String get lineUnitHint => 'h, m², pce';

  @override
  String get paymentRecordTitle => 'Enregistrer un paiement';

  @override
  String paymentBalance(String amount) {
    return 'Reste à payer : $amount';
  }

  @override
  String get paymentAmount => 'Montant reçu';

  @override
  String get paymentAmountRequired => 'Saisissez le montant reçu';

  @override
  String get paymentDate => 'Reçu le';

  @override
  String get paymentNote => 'Référence';

  @override
  String get paymentNoteHint => 'Facultatif, par ex. référence du virement';

  @override
  String get paymentBank => 'Virement';

  @override
  String get paymentCard => 'Carte';

  @override
  String get paymentCash => 'Espèces';

  @override
  String get paymentOther => 'Autre';

  @override
  String get paymentMoreThanBalance => 'Ce montant dépasse la somme due.';

  @override
  String get paymentRecordFull => 'Marquer comme payée en totalité';

  @override
  String get paymentRecordPart => 'Enregistrer un paiement partiel';

  @override
  String paymentPaidOf(String paid, String total) {
    return '$paid payés sur $total';
  }

  @override
  String paymentLeft(String amount) {
    return 'Reste $amount';
  }

  @override
  String get paymentHistory => 'Paiements';

  @override
  String get paymentRemove => 'Supprimer le paiement';

  @override
  String get pdfAmountPaid => 'Déjà réglé';

  @override
  String get pdfBalanceDue => 'Reste à payer';

  @override
  String get statusPartlyPaid => 'Payée en partie';

  @override
  String get defaultsTitle => 'Factures et devis';

  @override
  String get defaultsPaymentTerms => 'Délai de paiement des factures';

  @override
  String get defaultsEstimateValid => 'Durée de validité des devis';

  @override
  String get defaultsOnReceipt => 'À réception';

  @override
  String defaultsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get defaultsInvoiceNotes => 'Mention sur chaque facture';

  @override
  String get defaultsInvoiceNotesHint => 'par ex. Merci de votre confiance !';

  @override
  String get defaultsEstimateNotes => 'Mention sur chaque devis';

  @override
  String get defaultsEstimateNotesHint =>
      'par ex. Prix fournitures et main-d’œuvre compris.';

  @override
  String get styleTitle => 'Apparence des documents';

  @override
  String get styleClassic => 'Classique';

  @override
  String get styleBold => 'Affirmé';

  @override
  String get styleMinimal => 'Minimaliste';

  @override
  String get styleAccent => 'Couleur d’accent';

  @override
  String styleAccentNumber(int number) {
    return 'Couleur $number';
  }

  @override
  String get clientStatement => 'Relevé de compte';

  @override
  String get clientNewInvoice => 'Nouvelle facture';

  @override
  String get clientDocuments => 'Devis et factures';

  @override
  String get clientNoDocuments => 'Rien pour ce client pour le moment.';

  @override
  String get clientOwes => 'Vous doit';

  @override
  String clientInvoicedTotal(String amount) {
    return '$amount facturés au total';
  }

  @override
  String get statementTitle => 'Relevé de compte';

  @override
  String get statementDate => 'Date';

  @override
  String get statementTo => 'Relevé établi pour';

  @override
  String get statementInvoice => 'Facture';

  @override
  String get statementTotalOwed => 'Total dû';

  @override
  String statementOverdue(String amount) {
    return '$amount en retard';
  }

  @override
  String get statementNothingOwed => 'Aucune facture pour le moment.';

  @override
  String statementSubject(String business) {
    return 'Relevé de compte de $business';
  }

  @override
  String statementMessage(String client, String amount, String business) {
    return 'Bonjour $client,\n\nVous trouverez ci-joint votre relevé de compte. Le solde restant dû s’élève à $amount.\n\nMerci,\n$business';
  }

  @override
  String get repeatMenu => 'Facture récurrente';

  @override
  String get repeatTitle => 'Répéter cette facture';

  @override
  String get repeatHint =>
      'Une copie en brouillon apparaît à la date prévue, prête à être vérifiée et envoyée.';

  @override
  String get repeatOff => 'Ne pas répéter';

  @override
  String get repeatMonthly => 'Tous les mois';

  @override
  String get repeatQuarterly => 'Tous les 3 mois';

  @override
  String get repeatYearly => 'Tous les ans';

  @override
  String repeatEveryMonths(int count) {
    return 'Tous les $count mois';
  }

  @override
  String repeatNext(String schedule, String date) {
    return '$schedule · prochaine copie le $date';
  }

  @override
  String repeatMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures récurrentes sont prêtes à être envoyées',
      one: '1 facture récurrente est prête à être envoyée',
    );
    return '$_temp0';
  }

  @override
  String get docCreditNote => 'Avoir';

  @override
  String get statusIssued => 'Émis';

  @override
  String get statusCredited => 'Avoir émis';

  @override
  String get creditNoteCreate => 'Avoir';

  @override
  String get pdfCreditFor => 'Facture concernée';

  @override
  String get pdfReference => 'Votre réf.';

  @override
  String get pdfCredited => 'Avoir';

  @override
  String get lineDiscount => 'Remise';

  @override
  String get editorReference => 'Référence du client';

  @override
  String get editorReferenceHint =>
      'N° de commande ou de chantier (facultatif)';

  @override
  String get numberingTitle => 'Numérotation';

  @override
  String numberingPrefix(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Préfixe des factures',
      'creditNote': 'Préfixe des avoirs',
      'other': 'Préfixe des devis',
    });
    return '$_temp0';
  }

  @override
  String get numberingPrefixInvalid => 'Lettres et chiffres, 10 max.';

  @override
  String get numberingNext => 'Prochain numéro';

  @override
  String get numberingUsed => 'Déjà utilisé';

  @override
  String numberingExample(String example) {
    return 'Prochaine facture : $example';
  }

  @override
  String get paperTitle => 'Format du papier';

  @override
  String get paperLetter => 'US Letter';

  @override
  String get receiptShare => 'Envoyer le reçu';

  @override
  String get receiptTitle => 'Reçu';

  @override
  String get receiptFrom => 'Reçu de';

  @override
  String get receiptMethod => 'Mode de paiement';

  @override
  String get receiptForInvoice => 'Facture';

  @override
  String get receiptPaidToDate => 'Payé à ce jour';

  @override
  String get receiptThanks => 'Merci pour votre paiement.';

  @override
  String receiptSubject(String number, String business) {
    return 'Reçu $number de $business';
  }

  @override
  String receiptMessage(
    String client,
    String amount,
    String invoice,
    String business,
  ) {
    return 'Bonjour $client,\n\nMerci pour votre paiement de $amount pour la facture $invoice. Vous trouverez le reçu en pièce jointe.\n\nBien cordialement,\n$business';
  }

  @override
  String reminderOverdueTitle(String number) {
    return 'Facture $number en retard';
  }

  @override
  String reminderOverdueBody(String client, String amount) {
    return '$client doit encore $amount. Touchez pour relancer.';
  }

  @override
  String reminderRepeatTitle(String client) {
    return 'Facture pour $client à émettre';
  }

  @override
  String get reminderRepeatBody =>
      'Votre facture récurrente est prête à vérifier et envoyer.';

  @override
  String get remindersTitle => 'Rappels de paiement';

  @override
  String get remindersHint => 'Une notification le matin suivant l’échéance';

  @override
  String get remindersDenied =>
      'Les notifications de TradeBill sont désactivées dans les réglages du téléphone.';

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Bonjour',
      'afternoon': 'Bonjour',
      'other': 'Bonsoir',
    });
    return '$_temp0';
  }

  @override
  String get homeNewInvoice => 'Nouvelle facture';

  @override
  String homeOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en retard',
      one: '1 en retard',
    );
    return '$_temp0';
  }

  @override
  String get homeShortcutPayment => 'Paiement';

  @override
  String get homeShortcutClient => 'Client';

  @override
  String get homeNothingOwed => 'Aucune facture impayée pour le moment.';

  @override
  String get homePickInvoice => 'Quelle facture a été payée ?';

  @override
  String get homePaymentSaved => 'Paiement enregistré';

  @override
  String get editorTabEdit => 'Modifier';

  @override
  String get editorTabPreview => 'Aperçu';

  @override
  String get editorSave => 'Enregistrer';

  @override
  String get editorItems => 'Lignes';

  @override
  String get editorNumberLater => 'Numéro attribué à l’enregistrement';

  @override
  String get editorReferenceShort => 'N° de commande';

  @override
  String detailDueOn(String date) {
    return 'échéance $date';
  }

  @override
  String detailStillOwes(String client) {
    return '$client doit encore';
  }

  @override
  String detailOfTotal(String total, String paid) {
    return 'sur $total · $paid reçus';
  }

  @override
  String get detailOpenPdf => 'Ouvrir';

  @override
  String get activityTitle => 'Historique';

  @override
  String get activityCreated => 'Création';

  @override
  String get activityFromEstimate => 'Créée à partir d’un devis';

  @override
  String get activitySent => 'Envoi';

  @override
  String activityReceived(String amount, String method) {
    return '$amount reçus · $method';
  }

  @override
  String activityCredited(String amount, String note) {
    return '$amount crédités · $note';
  }

  @override
  String get activityDue => 'Échéance';

  @override
  String get setupLookTitle => 'Choisissez votre style';

  @override
  String get setupLookHint =>
      'Il s’applique à toutes vos factures et devis. Modifiable à tout moment.';

  @override
  String get playUpdateRequiredTitle => 'Mise à jour requise';

  @override
  String get playUpdateRequiredBody =>
      'Cette version contient un problème corrigé dans la nouvelle. Vos factures et clients restent en sécurité sur ce téléphone. Mettez à jour pour continuer.';

  @override
  String get playUpdateRequiredButton => 'Mettre à jour';

  @override
  String get signAction => 'Faire signer le client';

  @override
  String get signTitle => 'Signature du client';

  @override
  String signStatement(String number, String total) {
    return 'Bon pour accord : j’accepte le devis $number d’un montant de $total, tel que rédigé.';
  }

  @override
  String get signName => 'Nom et prénom';

  @override
  String get signHere => 'Signez ici avec le doigt';

  @override
  String get signAccept => 'Accepter et signer';

  @override
  String activitySigned(String name) {
    return 'Signé par $name';
  }

  @override
  String get pdfLabourIncluded => 'Dont main-d’œuvre';

  @override
  String get pdfLabourIncluded35a => 'Dont main-d’œuvre (§ 35a EStG)';

  @override
  String get pdfScanToPay => 'Scanner pour payer';

  @override
  String get pdfAcceptedBy => 'Accepté et signé par';

  @override
  String get lineLabour => 'Main-d’œuvre (temps de travail)';

  @override
  String get lineLabourHint => 'Affichée à part sur la facture.';

  @override
  String get setupVatExemptLabel => 'Mention si pas de TVA';

  @override
  String get setupVatExemptHint =>
      'par ex. TVA non applicable, art. 293 B du CGI';

  @override
  String get setupIbanLabel => 'IBAN';

  @override
  String get setupIbanInvalid =>
      'Cet IBAN semble incorrect. Vérifiez la saisie.';

  @override
  String get setupBicLabel => 'BIC (facultatif)';

  @override
  String get setupBicHint => 'Utile seulement hors de l’UE';

  @override
  String get setupBicInvalid => 'Un BIC compte 8 ou 11 lettres et chiffres.';

  @override
  String get setupIbanQrHint =>
      'Avec votre IBAN, les factures en euros portent un QR code que le client scanne dans son appli bancaire pour payer le montant exact.';

  @override
  String get taxGeneric => 'Taxe';

  @override
  String get clientsStatCount => 'Clients';

  @override
  String get clientsFilterOwing => 'Vous doivent';

  @override
  String get clientsSort => 'Trier';

  @override
  String get clientsSortName => 'Nom';

  @override
  String get clientsSortOwed => 'Plus gros montant dû';

  @override
  String get clientsSortRecent => 'Activité récente';

  @override
  String clientWorkSummary(int invoices, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      invoices,
      locale: localeName,
      other: '$invoices factures',
      one: '1 facture',
      zero: 'Aucune facture',
    );
    return '$_temp0 · dernière le $date';
  }

  @override
  String get clientPaidUp => 'À jour';

  @override
  String get clientCall => 'Appeler';

  @override
  String get clientMail => 'E-mail';

  @override
  String get clientMap => 'Carte';

  @override
  String get clientCopied => 'Copié';

  @override
  String get clientDetailsTitle => 'Coordonnées';

  @override
  String clientPaidAmount(String amount) {
    return '$amount payés';
  }

  @override
  String get clientOpenEstimates => 'Devis en cours';

  @override
  String clientEstimateSummary(int estimates, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      estimates,
      locale: localeName,
      other: '$estimates devis',
      one: '1 devis',
    );
    return '$_temp0 · dernier le $date';
  }

  @override
  String get withholdingTax => 'Retenue à la source';

  @override
  String get editorWithholdingInvalid => '0–50';

  @override
  String get setupWithholdingLabel => 'Retenue à la source habituelle (%)';

  @override
  String get setupWithholdingHint =>
      'Impôt sur le revenu que vos clients professionnels retiennent sur vos factures et versent pour vous. Appliqué par défaut aux nouvelles factures ; 0 = aucune.';

  @override
  String pricesIncludeTax(String tax) {
    return 'Prix TTC ($tax incluse)';
  }

  @override
  String pricesIncludeTaxHint(String tax) {
    return 'Pour les particuliers : la $tax est extraite des prix saisis au lieu d’être ajoutée.';
  }

  @override
  String get pdfIncluded => 'dont';

  @override
  String get navExpenses => 'Dépenses';

  @override
  String get expensesEmptyTitle => 'Aucune dépense';

  @override
  String get expensesEmptyMessage =>
      'Ajoutez vos tickets au moment de l’achat : matériaux, carburant, outils. Le bénéfice et la TVA récupérable sont calculés pour vous.';

  @override
  String get expenseNew => 'Nouvelle dépense';

  @override
  String get expenseEdit => 'Dépense';

  @override
  String get expenseDate => 'Date';

  @override
  String get expenseSupplier => 'Payé à';

  @override
  String get expenseSupplierHint => 'Magasin ou société';

  @override
  String get expenseDescription => 'Pour quoi';

  @override
  String get expenseDescriptionHint => 'par ex. tube cuivre, 15 mm';

  @override
  String get expenseCategory => 'Type';

  @override
  String get expenseAmount => 'Montant payé';

  @override
  String expenseVat(String tax) {
    return '$tax sur le ticket';
  }

  @override
  String get expenseVatHint =>
      'Touchez un taux pour la calculer à partir du montant';

  @override
  String get expenseReceipt => 'Justificatif';

  @override
  String get expenseTakePhoto => 'Prendre une photo';

  @override
  String get expenseChoosePhoto => 'Depuis la galerie';

  @override
  String get expenseRemovePhoto => 'Retirer la photo';

  @override
  String get expensePhotoFailed => 'Impossible de récupérer la photo';

  @override
  String get expenseAmountRequired => 'Saisissez le montant payé';

  @override
  String get expenseVatTooHigh => 'Doit être inférieur au montant';

  @override
  String get expenseNameRequired => 'Indiquez à qui ou pour quoi';

  @override
  String get expenseDeleteTitle => 'Supprimer cette dépense ?';

  @override
  String get expenseDeleteMessage =>
      'La dépense et la photo du justificatif sont supprimées de ce téléphone.';

  @override
  String expensesYearTotal(String year) {
    return 'Dépensé en $year';
  }

  @override
  String get expenseCatMaterials => 'Matériaux';

  @override
  String get expenseCatTools => 'Outillage';

  @override
  String get expenseCatFuel => 'Carburant';

  @override
  String get expenseCatVehicle => 'Véhicule';

  @override
  String get expenseCatPhone => 'Téléphone & internet';

  @override
  String get expenseCatOffice => 'Bureau';

  @override
  String get expenseCatInsurance => 'Assurance';

  @override
  String get expenseCatTravel => 'Déplacements';

  @override
  String get expenseCatOther => 'Autre';

  @override
  String get reportsExpenses => 'Dépenses';

  @override
  String get reportsProfit => 'Bénéfice';

  @override
  String get reportsVatDue => 'TVA à payer';

  @override
  String get reportsProfitHint =>
      'Facturé hors TVA, moins les dépenses. Avant impôt sur le revenu.';

  @override
  String reportsExportExpenses(String year) {
    return 'Exporter les dépenses $year (CSV)';
  }

  @override
  String get distanceKm => 'km';

  @override
  String get distanceMiles => 'mi';

  @override
  String get expenseCatMileage => 'Indemnités km';

  @override
  String get expenseDistance => 'Distance';

  @override
  String get expenseDistanceRequired => 'Saisissez la distance';

  @override
  String expenseTripRate(String unit) {
    return 'Taux par $unit';
  }

  @override
  String expenseTripTotal(String amount) {
    return 'Montant : $amount';
  }

  @override
  String get expenseTripPurpose => 'Trajet';

  @override
  String get expenseTripHint => 'par ex. chantier rue Principale, aller-retour';

  @override
  String setupMileageLabel(String unit) {
    return 'Indemnité kilométrique par $unit';
  }

  @override
  String get setupMileageHint =>
      'Pour les trajets avec votre propre véhicule. Valeur de départ : vérifiez le barème officiel de l’année.';

  @override
  String get timeTitle => 'Temps';

  @override
  String get timeStart => 'Lancer le chrono';

  @override
  String get timeStop => 'Arrêter';

  @override
  String get timeWorkingOn => 'Sur quoi travaillez-vous ?';

  @override
  String get timeClient => 'Client';

  @override
  String get timeNoClient => 'Sans client';

  @override
  String get timeAdd => 'Ajouter du temps';

  @override
  String get timeAddTitle => 'Temps travaillé';

  @override
  String get timeHours => 'Heures';

  @override
  String get timeHoursInvalid => 'Saisissez les heures travaillées';

  @override
  String get timeToBill => 'Pas encore facturé';

  @override
  String get timeBilled => 'Facturé';

  @override
  String get timeBillButton => 'Créer la facture';

  @override
  String get timeHourlyRate => 'Taux horaire';

  @override
  String get timeEmptyTitle => 'Aucun temps enregistré';

  @override
  String get timeEmptyMessage =>
      'Lancez le chrono au début du chantier et arrêtez-le en partant. Les heures deviennent une facture en un geste.';

  @override
  String timeLine(String date) {
    return 'Travail du $date';
  }

  @override
  String get timeDeleteTitle => 'Supprimer ce temps ?';

  @override
  String get timeUnit => 'h';

  @override
  String timeTotalHours(String hours) {
    return '$hours h';
  }
}
