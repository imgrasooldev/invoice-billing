// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'TradeBill';

  @override
  String get navNotes => 'Notas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get notesTitle => 'Notas';

  @override
  String get notesSearchHint => 'Buscar notas';

  @override
  String get notesEmptyTitle => 'Aún no hay notas';

  @override
  String get notesEmptyMessage =>
      'Tus notas se guardan en este dispositivo y funcionan sin internet.';

  @override
  String get notesNoResults => 'No hay resultados para tu búsqueda';

  @override
  String get noteNew => 'Nueva nota';

  @override
  String get noteEdit => 'Editar nota';

  @override
  String get noteUntitled => 'Sin título';

  @override
  String get noteTitleLabel => 'Título';

  @override
  String get noteBodyLabel => 'Escribe algo…';

  @override
  String get noteSaved => 'Nota guardada';

  @override
  String get noteDeleted => 'Nota eliminada';

  @override
  String get noteDeleteTitle => '¿Eliminar esta nota?';

  @override
  String get noteDeleteMessage => 'Esta acción no se puede deshacer.';

  @override
  String get noteTitleRequired => 'Ponle un título a la nota';

  @override
  String noteTitleTooLong(int max) {
    return 'El título debe tener menos de $max caracteres';
  }

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionRefresh => 'Actualizar';

  @override
  String get errorGeneric => 'Algo ha salido mal. Inténtalo de nuevo.';

  @override
  String get errorOffline =>
      'No tienes conexión. Revisa tu conexión a internet.';

  @override
  String get errorTimeout =>
      'El servidor está tardando demasiado. Inténtalo de nuevo en un momento.';

  @override
  String get errorServer =>
      'El servidor ha tenido un problema. Inténtalo de nuevo en un momento.';

  @override
  String get errorSession => 'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get errorNotFound => 'Este elemento ya no existe.';

  @override
  String get errorConflict =>
      'Se ha modificado en otro dispositivo. Actualiza e inténtalo de nuevo.';

  @override
  String get errorStorage =>
      'No se ha podido guardar en este dispositivo. ¿Está lleno el almacenamiento?';

  @override
  String get errorValidation => 'Revisa los campos marcados.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get settingsData => 'Datos';

  @override
  String get dataModeOffline =>
      'Sin conexión — los datos se quedan en este dispositivo';

  @override
  String get dataModeOnline => 'En línea — los datos se guardan en el servidor';

  @override
  String get dataModeHybrid =>
      'Híbrido — funciona sin conexión y sincroniza al conectarse';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get syncNever => 'Aún no sincronizado';

  @override
  String get syncInProgress => 'Sincronizando…';

  @override
  String syncLastAt(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'yMMMd Hm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'Última sincronización: $timeString';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios pendientes',
      one: '1 cambio pendiente',
      zero: 'Todos los cambios sincronizados',
    );
    return '$_temp0';
  }

  @override
  String get offlineBannerOnline =>
      'Estás sin conexión. Algunas acciones necesitan conexión.';

  @override
  String get offlineBannerHybrid =>
      'Estás sin conexión. Los cambios se guardan y se sincronizarán más tarde.';

  @override
  String get settingsAccount => 'Cuenta';

  @override
  String get settingsBackup => 'Copia de seguridad';

  @override
  String get loginTitle => 'Iniciar sesión';

  @override
  String get loginEmail => 'Correo electrónico';

  @override
  String get loginEmailInvalid => 'Introduce un correo electrónico válido';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginPasswordRequired => 'Introduce tu contraseña';

  @override
  String get loginSubmit => 'Iniciar sesión';

  @override
  String get loginWrongCredentials =>
      'El correo electrónico o la contraseña no son correctos.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutTitle => '¿Cerrar sesión?';

  @override
  String get signOutMessage =>
      'Tendrás que volver a iniciar sesión para usar la app.';

  @override
  String get onboarding1Title => 'Rápido y sencillo';

  @override
  String get onboarding1Body => 'Todo lo que necesitas, a un toque.';

  @override
  String get onboarding2Title => 'Funciona sin internet';

  @override
  String get onboarding2Body =>
      'Sigue trabajando sin conexión. Tus datos se guardan en el dispositivo.';

  @override
  String get onboarding3Title => 'Tuyo y privado';

  @override
  String get onboarding3Body => 'Tus datos están seguros y bajo tu control.';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get backupExport => 'Copia de seguridad en un archivo';

  @override
  String get backupExportHint =>
      'Guarda todos tus datos y conserva el archivo en un lugar seguro.';

  @override
  String get backupRestore => 'Restaurar desde un archivo';

  @override
  String get backupRestoreHint =>
      'Sustituye los datos de este dispositivo por una copia de seguridad.';

  @override
  String get backupRestoreTitle => '¿Sustituir todos los datos?';

  @override
  String get backupRestoreMessage =>
      'Todo lo que hay en este dispositivo se sustituirá por la copia de seguridad. Esta acción no se puede deshacer.';

  @override
  String backupRestored(int rows) {
    return '$rows registros restaurados';
  }

  @override
  String get updateRequiredTitle => 'Actualización necesaria';

  @override
  String get updateRequiredMessage =>
      'Esta versión ya no es compatible. Actualiza la app para continuar.';

  @override
  String get updateNow => 'Actualizar';

  @override
  String get updateAvailable => 'Hay una nueva versión disponible';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get settingsSecurity => 'Seguridad';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get appLockSwitch => 'Bloquear con huella o cara';

  @override
  String get appLockHint =>
      'Pedir desbloqueo al abrir la app o al volver tras 30 segundos.';

  @override
  String get appLockUnavailable =>
      'Este dispositivo no tiene bloqueo por huella, cara ni PIN.';

  @override
  String get appLockTitle => 'App bloqueada';

  @override
  String get appLockUnlock => 'Desbloquear';

  @override
  String get appLockReason => 'Desbloquea para continuar';

  @override
  String get notificationsAllow => 'Permitir notificaciones';

  @override
  String get notificationsAllowed => 'Las notificaciones están activadas';

  @override
  String get notificationsDenied =>
      'Las notificaciones están desactivadas. Puedes activarlas en los ajustes del sistema.';

  @override
  String get notificationsTest => 'Enviar un recordatorio de prueba';

  @override
  String get notificationsTestHint =>
      'Llega en 5 segundos, aunque cierres la app.';

  @override
  String get notificationsTestScheduled =>
      'Recordatorio programado para dentro de 5 segundos';

  @override
  String get notificationsTestTitle => '¡Funciona!';

  @override
  String get notificationsTestBody => 'Toca para abrir Ajustes.';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountMessage =>
      'Tu cuenta y sus datos se eliminarán del servidor y de este dispositivo. Esta acción no se puede deshacer.';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get privacyAnalytics => 'Compartir estadísticas de uso';

  @override
  String get privacyAnalyticsHint =>
      'Pantallas y acciones anónimas, para mejorar la app.';

  @override
  String get privacyCrashReports => 'Enviar informes de errores';

  @override
  String get privacyCrashReportsHint =>
      'Detalles técnicos cuando algo falla. Sin datos personales.';

  @override
  String get aboutPrivacyPolicy => 'Política de privacidad';

  @override
  String get aboutTerms => 'Condiciones de uso';

  @override
  String get aboutLicenses => 'Licencias de código abierto';

  @override
  String get aboutVersion => 'Versión';

  @override
  String get reviewSection => 'Opinión';

  @override
  String get reviewRateApp => 'Valora esta app';

  @override
  String get reviewRateAppHint => 'Tu reseña ayuda a otros a encontrar la app';

  @override
  String get notificationsWhy =>
      'Solo usamos las notificaciones para los recordatorios que tú configuras. Puedes desactivarlas cuando quieras.';

  @override
  String get permissionContinue => 'Continuar';

  @override
  String get permissionNotNow => 'Ahora no';

  @override
  String get permissionBlocked =>
      'Este permiso está desactivado. Puedes permitirlo en los ajustes del sistema para esta app.';

  @override
  String get permissionOpenSettings => 'Abrir ajustes';

  @override
  String get debugMenu => 'Menú de desarrollador';

  @override
  String get debugMenuHint =>
      'Servidor, registro de red, sincronización y herramientas de prueba. No disponible en versiones de producción.';

  @override
  String get debugBuild => 'Compilación';

  @override
  String get debugEnvironment => 'Entorno';

  @override
  String get debugDataMode => 'Modo de datos';

  @override
  String get debugServer => 'Servidor';

  @override
  String get debugBaseUrl => 'URL base de la API';

  @override
  String get debugBaseUrlHint => 'Vacío = valor del archivo env';

  @override
  String get debugMockServer => 'Servidor simulado';

  @override
  String get debugMockServerHint =>
      'Responde a todas las peticiones desde memoria, sin backend';

  @override
  String get debugSave => 'Guardar';

  @override
  String get debugReset => 'Restablecer';

  @override
  String get debugRestartToApply => 'Guardado. Reinicia la app para aplicarlo.';

  @override
  String get debugSlowNetwork => 'Red lenta (2 s)';

  @override
  String get debugFlakyNetwork => 'Red inestable (30 % de fallos)';

  @override
  String get debugClearMockData => 'Borrar datos del servidor simulado';

  @override
  String get debugCleared => 'Borrado';

  @override
  String get debugNetworkLog => 'Registro de red';

  @override
  String debugRequestCount(int count) {
    return '$count peticiones';
  }

  @override
  String get debugNoRequests => 'Aún no hay peticiones';

  @override
  String get debugClear => 'Borrar';

  @override
  String get debugSync => 'Sincronización';

  @override
  String get debugPending => 'Pendiente de sincronizar';

  @override
  String get debugLastSynced => 'Última sincronización';

  @override
  String get debugNever => 'Nunca';

  @override
  String get debugSyncNow => 'Sincronizar ahora';

  @override
  String get debugFlags => 'Configuración remota';

  @override
  String get debugNoFlags => 'Sin flags';

  @override
  String get debugRefresh => 'Actualizar';

  @override
  String get debugTools => 'Herramientas';

  @override
  String get debugTestNotification => 'Mostrar una notificación de prueba';

  @override
  String get debugTestCrash => 'Enviar un informe de error de prueba';

  @override
  String get debugTestCrashSent =>
      'Informe de error de prueba enviado (si los informes de errores están activados)';

  @override
  String get navDocuments => 'Documentos';

  @override
  String get navClients => 'Clientes';

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionMore => 'Más opciones';

  @override
  String get actionDone => 'Listo';

  @override
  String get homeTitle => 'Resumen';

  @override
  String get homeOutstanding => 'Te deben';

  @override
  String homePaidIn(String month) {
    return 'Cobrado en $month';
  }

  @override
  String get homeEmptyTitle => 'Aún no hay presupuestos ni facturas';

  @override
  String get homeEmptyMessage =>
      'Toca «Nueva factura» para empezar. Solo lleva un minuto.';

  @override
  String get homeFilterEmpty => 'Aún no hay nada aquí';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterEstimates => 'Presupuestos';

  @override
  String get filterInvoices => 'Facturas';

  @override
  String get filterUnpaid => 'Sin cobrar';

  @override
  String get docEstimate => 'Presupuesto';

  @override
  String get docInvoice => 'Factura';

  @override
  String get statusDraft => 'Borrador';

  @override
  String statusSent(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Enviada',
      'creditNote': 'Emitida',
      'other': 'Enviado',
    });
    return '$_temp0';
  }

  @override
  String get statusAccepted => 'Aceptado';

  @override
  String get statusPaid => 'Pagada';

  @override
  String statusVoid(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Anulada',
      'creditNote': 'Anulada',
      'other': 'Anulado',
    });
    return '$_temp0';
  }

  @override
  String get statusOverdue => 'Vencida';

  @override
  String get tradePlumber => 'Fontanero';

  @override
  String get tradeElectrician => 'Electricista';

  @override
  String get tradePainter => 'Pintor';

  @override
  String get tradeCleaner => 'Limpieza';

  @override
  String get tradeHandyman => 'Manitas';

  @override
  String get tradeOther => 'Otro oficio';

  @override
  String get setupWelcomeTitle => 'Vamos a configurar tu negocio';

  @override
  String get setupWelcomeMessage =>
      'Aparece en cada presupuesto y factura. Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get setupEditTitle => 'Datos del negocio';

  @override
  String get setupTradeLabel => '¿A qué te dedicas?';

  @override
  String get setupNameLabel => 'Nombre del negocio';

  @override
  String get setupNameRequired => 'Introduce el nombre de tu negocio';

  @override
  String setupNameTooLong(int max) {
    return 'El nombre debe tener menos de $max caracteres';
  }

  @override
  String get setupCountryLabel => 'País y moneda';

  @override
  String get setupVatRegistered => 'Dado de alta en el IVA';

  @override
  String get setupVatRegisteredHint =>
      'Añade el IVA a tus precios y tu NIF-IVA a las facturas.';

  @override
  String get setupVatNumberLabel => 'NIF-IVA';

  @override
  String get setupVatNumberRequired => 'Introduce tu NIF-IVA';

  @override
  String get setupVatRateLabel => 'Tipo habitual';

  @override
  String get setupAddressLabel => 'Dirección del negocio';

  @override
  String get setupEmailLabel => 'Correo electrónico';

  @override
  String get setupPhoneLabel => 'Teléfono';

  @override
  String get setupPaymentLabel => 'Datos de pago';

  @override
  String get setupPaymentHint =>
      'Se imprime en las facturas, p. ej., tu IBAN o un enlace de pago.';

  @override
  String get setupPrivacyNote =>
      'Sin cuenta y sin anuncios. Tus datos se quedan en este móvil.';

  @override
  String get setupStart => 'Empezar';

  @override
  String get countryIE => 'Irlanda';

  @override
  String get countryGB => 'Reino Unido';

  @override
  String get countryDE => 'Alemania';

  @override
  String get countryAT => 'Austria';

  @override
  String get countryNL => 'Países Bajos';

  @override
  String get countryBE => 'Bélgica';

  @override
  String get countryFR => 'Francia';

  @override
  String get countryES => 'España';

  @override
  String get countryPT => 'Portugal';

  @override
  String get countryIT => 'Italia';

  @override
  String get countryPL => 'Polonia';

  @override
  String get countrySE => 'Suecia';

  @override
  String get countryDK => 'Dinamarca';

  @override
  String get countryFI => 'Finlandia';

  @override
  String get countryUS => 'Estados Unidos';

  @override
  String get countryCA => 'Canadá';

  @override
  String get countryAU => 'Australia';

  @override
  String get clientPickTitle => 'Elige un cliente';

  @override
  String get clientNew => 'Nuevo cliente';

  @override
  String get clientEdit => 'Editar cliente';

  @override
  String get clientSearchHint => 'Buscar clientes';

  @override
  String get clientsEmptyTitle => 'Aún no hay clientes';

  @override
  String get clientsEmptyMessage =>
      'Añade las personas y empresas para las que trabajas.';

  @override
  String get clientsNoResults => 'Ningún cliente coincide con tu búsqueda';

  @override
  String get clientNameLabel => 'Nombre o empresa';

  @override
  String get clientNameRequired => 'Introduce un nombre';

  @override
  String clientNameTooLong(int max) {
    return 'El nombre debe tener menos de $max caracteres';
  }

  @override
  String get clientEmailLabel => 'Correo electrónico';

  @override
  String get clientEmailInvalid => 'Este correo electrónico no parece correcto';

  @override
  String get clientPhoneLabel => 'Teléfono';

  @override
  String get clientAddressLabel => 'Dirección';

  @override
  String get clientVatLabel => 'NIF-IVA del cliente (opcional)';

  @override
  String get clientVatHint =>
      'Para clientes empresa. Necesario para facturas con inversión del sujeto pasivo.';

  @override
  String get lineAddTitle => 'Añadir una línea';

  @override
  String get lineBlank => 'Línea en blanco';

  @override
  String get lineEditTitle => 'Línea';

  @override
  String get lineDescription => 'Descripción';

  @override
  String get lineDescriptionRequired => 'Cada línea necesita una descripción';

  @override
  String get lineQuantity => 'Cantidad';

  @override
  String get lineQuantityRequired => 'Introduce una cantidad mayor que cero';

  @override
  String get lineUnit => 'Unidad';

  @override
  String get linePrice => 'Precio unitario';

  @override
  String get lineVat => 'IVA';

  @override
  String lineAmount(String amount) {
    return 'Importe $amount';
  }

  @override
  String get editorSaveAndPreview => 'Guardar y ver';

  @override
  String get editorChooseClient => 'Elige un cliente';

  @override
  String get editorClientLabel => 'Cliente';

  @override
  String get editorClientRequired => 'Elige para quién es';

  @override
  String get editorLinesRequired => 'Añade al menos una línea';

  @override
  String get editorAddLine => 'Añadir una línea';

  @override
  String get editorAddFromList => 'Añadir de tarifas';

  @override
  String get editorSwipeHint =>
      'Toca una línea para cambiarla; desliza a la izquierda para quitarla.';

  @override
  String get editorDueDate => 'Vencimiento del pago';

  @override
  String get editorValidUntil => 'Válido hasta';

  @override
  String get editorDeposit => 'Anticipo';

  @override
  String get editorNone => 'Ninguno';

  @override
  String get editorNotes => 'Notas';

  @override
  String get editorNotesHint =>
      'Condiciones, qué incluye, una nota de agradecimiento…';

  @override
  String get totalsSubtotal => 'Subtotal';

  @override
  String totalsVat(String rate) {
    return 'IVA $rate';
  }

  @override
  String totalsDeposit(int percent) {
    return 'Anticipo solicitado ($percent %)';
  }

  @override
  String get totalsTotal => 'Total';

  @override
  String get pdfNumber => 'N.º';

  @override
  String get pdfIssued => 'Fecha de emisión';

  @override
  String get pdfDue => 'Vencimiento';

  @override
  String get pdfValidUntil => 'Válido hasta';

  @override
  String get pdfBillTo => 'Facturar a';

  @override
  String get pdfPreparedFor => 'A la atención de';

  @override
  String get pdfDescription => 'Descripción';

  @override
  String get pdfQuantity => 'Cant.';

  @override
  String get pdfUnitPrice => 'Precio unitario';

  @override
  String get pdfAmount => 'Importe';

  @override
  String get pdfVat => 'IVA';

  @override
  String get pdfDeposit => 'Anticipo';

  @override
  String get pdfVatNumber => 'NIF-IVA';

  @override
  String get pdfPaymentDetails => 'Datos de pago';

  @override
  String get pdfReverseCharge =>
      'Inversión del sujeto pasivo (art. 196 Directiva 2006/112/CE).';

  @override
  String get pdfFooter => 'Hecho con TradeBill';

  @override
  String previewSend(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Enviar factura',
      'creditNote': 'Emitir rectificativa',
      'other': 'Enviar presupuesto',
    });
    return '$_temp0';
  }

  @override
  String get previewShareAgain => 'Volver a compartir';

  @override
  String get previewMarkPaid => 'Marcar como pagada';

  @override
  String get previewToInvoice => 'Convertir en factura';

  @override
  String get previewMarkAccepted => 'Marcar como aceptado';

  @override
  String get previewVoid => 'Anular';

  @override
  String previewVoidTitle(String number) {
    return '¿Anular $number?';
  }

  @override
  String get previewVoidMessage =>
      'Se queda en tus registros, marcada como anulada, para que tu numeración no tenga huecos. Esta acción no se puede deshacer.';

  @override
  String get settingsBusiness => 'Negocio';

  @override
  String get settingsBusinessHint => 'Nombre, dirección, IVA y datos de pago';

  @override
  String get homeSearchHint => 'Buscar por cliente o número';

  @override
  String get previewRemind => 'Enviar recordatorio de pago';

  @override
  String get previewDuplicate => 'Duplicar';

  @override
  String shareSubject(String kind, String number, String business) {
    return '$kind $number de $business';
  }

  @override
  String shareMessage(
    String client,
    String kind,
    String number,
    String amount,
    String business,
  ) {
    return 'Hola, $client:\n\nTe adjunto $kind $number por $amount.\n\nUn saludo,\n$business';
  }

  @override
  String shareReminderSubject(String number) {
    return 'Recordatorio de pago: factura $number';
  }

  @override
  String shareReminderMessage(
    String client,
    String number,
    String amount,
    String due,
    String business,
  ) {
    return 'Hola, $client:\n\nTe recordamos que la factura $number por $amount vencía el $due. Encontrarás los datos de pago en la factura adjunta.\n\nSi ya la has pagado, muchas gracias, y no tengas en cuenta este mensaje.\n\nUn saludo,\n$business';
  }

  @override
  String get itemsTitle => 'Tarifas';

  @override
  String get itemsHint => 'Tus servicios y materiales, listos para añadir';

  @override
  String get itemsNew => 'Nuevo concepto';

  @override
  String get itemsEdit => 'Editar concepto';

  @override
  String get itemsEmptyTitle => 'Tus tarifas están vacías';

  @override
  String get itemsEmptyMessage =>
      'Añade los trabajos y materiales que más cobras. Aparecerán al añadir una línea.';

  @override
  String get itemsMine => 'Tus tarifas';

  @override
  String get itemsSuggested => 'Sugerencias';

  @override
  String get lineSaveToItems => 'Guardar en mis tarifas';

  @override
  String get editorDiscount => 'Descuento';

  @override
  String get editorDiscountInvalid => '0–100';

  @override
  String totalsDiscount(String rate) {
    return 'Descuento $rate';
  }

  @override
  String get pdfDiscount => 'Descuento';

  @override
  String get pdfSigned => 'Firmado';

  @override
  String get brandingTitle => 'Logotipo y firma';

  @override
  String get brandingLogo => 'Logotipo';

  @override
  String get brandingLogoHint =>
      'Aparece en la parte superior de tus documentos';

  @override
  String get brandingLogoUnreadable =>
      'No se ha podido leer la imagen. Prueba con un PNG o JPG.';

  @override
  String get brandingSignature => 'Firma';

  @override
  String get brandingSignatureHint => 'Se imprime al final de tus documentos';

  @override
  String get brandingSignatureTitle => 'Firma aquí';

  @override
  String get brandingSignatureDrawHint => 'Dibuja tu firma con el dedo.';

  @override
  String get brandingSignatureClear => 'Borrar';

  @override
  String get navReports => 'Informes';

  @override
  String reportsYear(String year) {
    return '$year';
  }

  @override
  String get reportsPaid => 'Cobrado';

  @override
  String get reportsInvoiced => 'Facturado';

  @override
  String get reportsVat => 'IVA repercutido';

  @override
  String get reportsByMonth => 'Ingresos por mes';

  @override
  String reportsWinRate(int percent) {
    return '$percent % de presupuestos aceptados';
  }

  @override
  String reportsWinRateDetail(int won, int sent) {
    return '$won de $sent enviados';
  }

  @override
  String get reportsTopClients => 'Mejores clientes';

  @override
  String get reportsNothingYet => 'Aún no hay nada facturado este año.';

  @override
  String reportsExport(String year) {
    return 'Exportar facturas de $year (CSV)';
  }

  @override
  String reportsExportSubject(String year, String business) {
    return 'Facturas $year, $business';
  }

  @override
  String get reportsExportHint =>
      'Para tu gestor o una hoja de cálculo. Funciona con Excel, Google Sheets y Numbers.';

  @override
  String get playUpdateReady => 'Hay una nueva versión de TradeBill lista.';

  @override
  String get playUpdateRestart => 'Reiniciar';

  @override
  String get playUpdateLater => 'Más tarde';

  @override
  String get privacyLocalOnly => 'Tus datos se quedan en este móvil';

  @override
  String get privacyLocalOnlyHint =>
      'Sin cuenta, sin anuncios, sin rastreo. TradeBill no nos envía nada. Haz una copia de seguridad en Ajustes para conservar tus datos.';

  @override
  String get setupTradeHint =>
      'Cargaremos una lista de trabajos y materiales para tu oficio. Podrás cambiar todos los precios más tarde.';

  @override
  String get setupBusinessTitle => 'Tu negocio';

  @override
  String get setupBusinessHint => 'Se imprime en cada presupuesto y factura.';

  @override
  String get setupContactTitle => 'Cómo te contactan y te pagan tus clientes';

  @override
  String get setupContactHint =>
      'Todo es opcional. Puedes añadirlo cuando quieras en Ajustes.';

  @override
  String get setupContinue => 'Continuar';

  @override
  String setupStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get setupBusinessGroup => 'Negocio';

  @override
  String get setupVatGroup => 'IVA';

  @override
  String get setupContactGroup => 'Contacto';

  @override
  String get setupNameHint => 'p. ej., Fontanería García';

  @override
  String setupVatNumberHint(String country) {
    return 'p. ej., ${country}1234567X';
  }

  @override
  String setupCountryVat(String rate) {
    return 'IVA $rate';
  }

  @override
  String get setupPaymentFieldLabel => 'Datos bancarios o enlace de pago';

  @override
  String get setupPaymentFieldHint =>
      'IBAN, titular de la cuenta o enlace de pago';

  @override
  String get lineUnitHint => 'h, m², ud.';

  @override
  String get paymentRecordTitle => 'Registrar pago';

  @override
  String paymentBalance(String amount) {
    return 'Pendiente de pago: $amount';
  }

  @override
  String get paymentAmount => 'Importe recibido';

  @override
  String get paymentAmountRequired => 'Introduce el importe que has recibido';

  @override
  String get paymentDate => 'Recibido el';

  @override
  String get paymentNote => 'Referencia';

  @override
  String get paymentNoteHint => 'Opcional, p. ej., referencia bancaria';

  @override
  String get paymentBank => 'Transferencia bancaria';

  @override
  String get paymentCard => 'Tarjeta';

  @override
  String get paymentCash => 'Efectivo';

  @override
  String get paymentOther => 'Otro';

  @override
  String get paymentMoreThanBalance => 'Es más de lo que se debe.';

  @override
  String get paymentRecordFull => 'Marcar como pagada por completo';

  @override
  String get paymentRecordPart => 'Registrar pago parcial';

  @override
  String paymentPaidOf(String paid, String total) {
    return '$paid de $total pagado';
  }

  @override
  String paymentLeft(String amount) {
    return 'Faltan $amount';
  }

  @override
  String get paymentHistory => 'Pagos';

  @override
  String get paymentRemove => 'Eliminar pago';

  @override
  String get pdfAmountPaid => 'Pagado';

  @override
  String get pdfBalanceDue => 'Pendiente de pago';

  @override
  String get statusPartlyPaid => 'Pagada en parte';

  @override
  String get defaultsTitle => 'Facturas y presupuestos';

  @override
  String get defaultsPaymentTerms => 'Vencimiento de facturas';

  @override
  String get defaultsEstimateValid => 'Validez de presupuestos';

  @override
  String get defaultsOnReceipt => 'A la recepción';

  @override
  String defaultsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get defaultsInvoiceNotes => 'Nota en todas las facturas';

  @override
  String get defaultsInvoiceNotesHint => 'p. ej., ¡Gracias por tu confianza!';

  @override
  String get defaultsEstimateNotes => 'Nota en todos los presupuestos';

  @override
  String get defaultsEstimateNotesHint =>
      'p. ej., El precio incluye materiales y mano de obra.';

  @override
  String get styleTitle => 'Aspecto del documento';

  @override
  String get styleClassic => 'Clásico';

  @override
  String get styleBold => 'Llamativo';

  @override
  String get styleMinimal => 'Minimalista';

  @override
  String get styleAccent => 'Color de acento';

  @override
  String styleAccentNumber(int number) {
    return 'Color $number';
  }

  @override
  String get clientStatement => 'Extracto de cuenta';

  @override
  String get clientNewInvoice => 'Nueva factura';

  @override
  String get clientDocuments => 'Presupuestos y facturas';

  @override
  String get clientNoDocuments => 'Aún no hay nada para este cliente.';

  @override
  String get clientOwes => 'Te debe';

  @override
  String clientInvoicedTotal(String amount) {
    return '$amount facturado en total';
  }

  @override
  String get statementTitle => 'Extracto de cuenta';

  @override
  String get statementDate => 'Fecha';

  @override
  String get statementTo => 'Extracto para';

  @override
  String get statementInvoice => 'Factura';

  @override
  String get statementTotalOwed => 'Total pendiente';

  @override
  String statementOverdue(String amount) {
    return '$amount vencido';
  }

  @override
  String get statementNothingOwed => 'Aún no hay facturas.';

  @override
  String statementSubject(String business) {
    return 'Extracto de cuenta de $business';
  }

  @override
  String statementMessage(String client, String amount, String business) {
    return 'Hola, $client:\n\nTe adjunto tu extracto de cuenta. El saldo pendiente actual es de $amount.\n\nGracias,\n$business';
  }

  @override
  String get repeatMenu => 'Repetir factura';

  @override
  String get repeatTitle => 'Repetir esta factura';

  @override
  String get repeatHint =>
      'En la fecha aparecerá una copia en borrador, lista para que la revises y la envíes.';

  @override
  String get repeatOff => 'No repetir';

  @override
  String get repeatMonthly => 'Cada mes';

  @override
  String get repeatQuarterly => 'Cada 3 meses';

  @override
  String get repeatYearly => 'Cada año';

  @override
  String repeatEveryMonths(int count) {
    return 'Cada $count meses';
  }

  @override
  String repeatNext(String schedule, String date) {
    return '$schedule · próxima copia: $date';
  }

  @override
  String repeatMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas periódicas listas para enviar',
      one: '1 factura periódica lista para enviar',
    );
    return '$_temp0';
  }

  @override
  String get docCreditNote => 'Factura rectificativa';

  @override
  String get statusIssued => 'Emitida';

  @override
  String get statusCredited => 'Rectificada';

  @override
  String get creditNoteCreate => 'Factura rectificativa';

  @override
  String get pdfCreditFor => 'Rectifica la factura';

  @override
  String get pdfReference => 'Su ref.';

  @override
  String get pdfCredited => 'Rectificado';

  @override
  String get lineDiscount => 'Descuento';

  @override
  String get editorReference => 'Referencia del cliente';

  @override
  String get editorReferenceHint => 'N.º de pedido u obra (opcional)';

  @override
  String get numberingTitle => 'Numeración';

  @override
  String numberingPrefix(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'invoice': 'Prefijo de facturas',
      'creditNote': 'Prefijo de rectificativas',
      'other': 'Prefijo de presupuestos',
    });
    return '$_temp0';
  }

  @override
  String get numberingPrefixInvalid => 'Letras y números, hasta 10';

  @override
  String get numberingNext => 'Siguiente número';

  @override
  String get numberingUsed => 'Ya usado';

  @override
  String numberingExample(String example) {
    return 'Próxima factura: $example';
  }

  @override
  String get paperTitle => 'Tamaño del papel';

  @override
  String get paperLetter => 'Carta (EE. UU.)';

  @override
  String get receiptShare => 'Enviar recibo';

  @override
  String get receiptTitle => 'Recibo';

  @override
  String get receiptFrom => 'Recibido de';

  @override
  String get receiptMethod => 'Pagado con';

  @override
  String get receiptForInvoice => 'Factura';

  @override
  String get receiptPaidToDate => 'Pagado hasta hoy';

  @override
  String get receiptThanks => 'Gracias por tu pago.';

  @override
  String receiptSubject(String number, String business) {
    return 'Recibo $number de $business';
  }

  @override
  String receiptMessage(
    String client,
    String amount,
    String invoice,
    String business,
  ) {
    return 'Hola, $client:\n\nGracias por tu pago de $amount de la factura $invoice. Te adjunto el recibo.\n\nUn saludo,\n$business';
  }

  @override
  String reminderOverdueTitle(String number) {
    return '$number está vencida';
  }

  @override
  String reminderOverdueBody(String client, String amount) {
    return '$client aún debe $amount. Toca para enviar un recordatorio.';
  }

  @override
  String reminderRepeatTitle(String client) {
    return 'Es hora de facturar a $client';
  }

  @override
  String get reminderRepeatBody =>
      'Tu factura periódica está lista para revisar y enviar.';

  @override
  String get remindersTitle => 'Recordatorios de pago';

  @override
  String get remindersHint => 'Un aviso la mañana siguiente al vencimiento';

  @override
  String get remindersDenied =>
      'Las notificaciones de TradeBill están desactivadas en los ajustes del teléfono.';

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Buenos días',
      'afternoon': 'Buenas tardes',
      'other': 'Buenas noches',
    });
    return '$_temp0';
  }

  @override
  String get homeNewInvoice => 'Nueva factura';

  @override
  String homeOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vencidas',
      one: '1 vencida',
    );
    return '$_temp0';
  }

  @override
  String get homeShortcutPayment => 'Cobro';

  @override
  String get homeShortcutClient => 'Cliente';

  @override
  String get homeNothingOwed => 'Ahora mismo no hay facturas pendientes.';

  @override
  String get homePickInvoice => '¿Qué factura te han pagado?';

  @override
  String get homePaymentSaved => 'Cobro guardado';

  @override
  String get editorTabEdit => 'Editar';

  @override
  String get editorTabPreview => 'Vista previa';

  @override
  String get editorSave => 'Guardar';

  @override
  String get editorItems => 'Conceptos';

  @override
  String get editorNumberLater => 'El número se asigna al guardar';

  @override
  String get editorReferenceShort => 'N.º de pedido';

  @override
  String detailDueOn(String date) {
    return 'vence el $date';
  }

  @override
  String detailStillOwes(String client) {
    return '$client aún debe';
  }

  @override
  String detailOfTotal(String total, String paid) {
    return 'de $total · $paid cobrados';
  }

  @override
  String get detailOpenPdf => 'Abrir';

  @override
  String get activityTitle => 'Actividad';

  @override
  String get activityCreated => 'Creado';

  @override
  String get activityFromEstimate => 'Creada a partir de un presupuesto';

  @override
  String get activitySent => 'Enviado';

  @override
  String activityReceived(String amount, String method) {
    return '$amount cobrados · $method';
  }

  @override
  String activityCredited(String amount, String note) {
    return 'Rectificado: $amount · $note';
  }

  @override
  String get activityDue => 'Vence';

  @override
  String get setupLookTitle => 'Elige tu estilo';

  @override
  String get setupLookHint =>
      'Se usa en todas tus facturas y presupuestos. Puedes cambiarlo cuando quieras.';

  @override
  String get playUpdateRequiredTitle => 'Actualización necesaria';

  @override
  String get playUpdateRequiredBody =>
      'Esta versión tiene un fallo que la nueva corrige. Tus facturas y clientes siguen seguros en este teléfono. Actualiza para continuar.';

  @override
  String get playUpdateRequiredButton => 'Actualizar ahora';

  @override
  String get signAction => 'Firma del cliente';

  @override
  String get signTitle => 'Firma del cliente';

  @override
  String signStatement(String number, String total) {
    return 'Acepto el presupuesto $number por $total, tal como se describe.';
  }

  @override
  String get signName => 'Nombre y apellidos';

  @override
  String get signHere => 'Firma aquí con el dedo';

  @override
  String get signAccept => 'Aceptar y firmar';

  @override
  String activitySigned(String name) {
    return 'Firmado por $name';
  }

  @override
  String get pdfLabourIncluded => 'Incluye mano de obra';

  @override
  String get pdfLabourIncluded35a => 'Mano de obra incluida (§ 35a EStG)';

  @override
  String get pdfScanToPay => 'Escanea para pagar';

  @override
  String get pdfAcceptedBy => 'Aceptado y firmado por';

  @override
  String get lineLabour => 'Mano de obra (horas)';

  @override
  String get lineLabourHint => 'Se muestra aparte en la factura.';

  @override
  String get setupVatExemptLabel => 'Nota si no se cobra IVA';

  @override
  String get setupVatExemptHint => 'p. ej. exento de IVA';

  @override
  String get setupIbanLabel => 'IBAN';

  @override
  String get setupIbanInvalid =>
      'Este IBAN no parece correcto. Revisa si hay un error.';

  @override
  String get setupBicLabel => 'BIC (opcional)';

  @override
  String get setupBicHint => 'Solo hace falta fuera de la UE';

  @override
  String get setupBicInvalid => 'Un BIC tiene 8 u 11 letras y cifras.';

  @override
  String get setupIbanQrHint =>
      'Con tu IBAN, las facturas en euros llevan un código QR que el cliente escanea en su app del banco para pagar el importe exacto.';

  @override
  String get taxGeneric => 'Impuesto';

  @override
  String get clientsStatCount => 'Clientes';

  @override
  String get clientsFilterOwing => 'Te deben';

  @override
  String get clientsSort => 'Ordenar';

  @override
  String get clientsSortName => 'Nombre';

  @override
  String get clientsSortOwed => 'Mayor deuda';

  @override
  String get clientsSortRecent => 'Actividad reciente';

  @override
  String clientWorkSummary(int invoices, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      invoices,
      locale: localeName,
      other: '$invoices facturas',
      one: '1 factura',
      zero: 'Sin facturas',
    );
    return '$_temp0 · última $date';
  }

  @override
  String get clientPaidUp => 'Al día';

  @override
  String get clientCall => 'Llamar';

  @override
  String get clientMail => 'Correo';

  @override
  String get clientMap => 'Mapa';

  @override
  String get clientCopied => 'Copiado';

  @override
  String get clientDetailsTitle => 'Datos';

  @override
  String clientPaidAmount(String amount) {
    return '$amount pagado';
  }

  @override
  String get clientOpenEstimates => 'Presupuestos abiertos';

  @override
  String clientEstimateSummary(int estimates, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      estimates,
      locale: localeName,
      other: '$estimates presupuestos',
      one: '1 presupuesto',
    );
    return '$_temp0 · último $date';
  }

  @override
  String get withholdingTax => 'Retención';

  @override
  String get editorWithholdingInvalid => '0–50';

  @override
  String get setupWithholdingLabel => 'Retención IRPF habitual (%)';

  @override
  String get setupWithholdingHint =>
      'El IRPF que tus clientes empresa te retienen en las facturas e ingresan por ti. Se aplica por defecto a las facturas nuevas; 0 = sin retención.';

  @override
  String pricesIncludeTax(String tax) {
    return 'Precios con $tax incluido';
  }

  @override
  String pricesIncludeTaxHint(String tax) {
    return 'Para particulares: el $tax va incluido en los precios que escribes, en lugar de sumarse.';
  }

  @override
  String get pdfIncluded => 'incl.';

  @override
  String get navExpenses => 'Gastos';

  @override
  String get expensesEmptyTitle => 'Aún no hay gastos';

  @override
  String get expensesEmptyMessage =>
      'Añade los tickets al comprar: material, combustible, herramientas. El beneficio y el IVA que puedes deducir se calculan solos.';

  @override
  String get expenseNew => 'Nuevo gasto';

  @override
  String get expenseEdit => 'Gasto';

  @override
  String get expenseDate => 'Fecha';

  @override
  String get expenseSupplier => 'Pagado a';

  @override
  String get expenseSupplierHint => 'Tienda o empresa';

  @override
  String get expenseDescription => 'Para qué';

  @override
  String get expenseDescriptionHint => 'p. ej. tubo de cobre, 15 mm';

  @override
  String get expenseCategory => 'Tipo';

  @override
  String get expenseAmount => 'Importe pagado';

  @override
  String expenseVat(String tax) {
    return '$tax del ticket';
  }

  @override
  String get expenseVatHint => 'Toca un tipo para calcularlo desde el importe';

  @override
  String get expenseReceipt => 'Ticket';

  @override
  String get expenseTakePhoto => 'Hacer foto';

  @override
  String get expenseChoosePhoto => 'De la galería';

  @override
  String get expenseRemovePhoto => 'Quitar foto';

  @override
  String get expensePhotoFailed => 'No se pudo obtener la foto';

  @override
  String get expenseAmountRequired => 'Escribe lo que pagaste';

  @override
  String get expenseVatTooHigh => 'Debe ser menor que el importe';

  @override
  String get expenseNameRequired => 'Indica a quién o para qué';

  @override
  String get expenseDeleteTitle => '¿Eliminar este gasto?';

  @override
  String get expenseDeleteMessage =>
      'El gasto y la foto del ticket se eliminan de este teléfono.';

  @override
  String expensesYearTotal(String year) {
    return 'Gastado en $year';
  }

  @override
  String get expenseCatMaterials => 'Material';

  @override
  String get expenseCatTools => 'Herramientas';

  @override
  String get expenseCatFuel => 'Combustible';

  @override
  String get expenseCatVehicle => 'Vehículo';

  @override
  String get expenseCatPhone => 'Teléfono e internet';

  @override
  String get expenseCatOffice => 'Oficina';

  @override
  String get expenseCatInsurance => 'Seguros';

  @override
  String get expenseCatTravel => 'Viajes';

  @override
  String get expenseCatOther => 'Otros';

  @override
  String get reportsExpenses => 'Gastos';

  @override
  String get reportsProfit => 'Beneficio';

  @override
  String get reportsVatDue => 'IVA a pagar';

  @override
  String get reportsProfitHint =>
      'Facturado sin IVA, menos gastos. Antes del IRPF.';

  @override
  String reportsExportExpenses(String year) {
    return 'Exportar gastos de $year (CSV)';
  }

  @override
  String get distanceKm => 'km';

  @override
  String get distanceMiles => 'mi';

  @override
  String get expenseCatMileage => 'Kilometraje';

  @override
  String get expenseDistance => 'Distancia';

  @override
  String get expenseDistanceRequired => 'Escribe la distancia';

  @override
  String expenseTripRate(String unit) {
    return 'Tarifa por $unit';
  }

  @override
  String expenseTripTotal(String amount) {
    return 'Importe: $amount';
  }

  @override
  String get expenseTripPurpose => 'Trayecto';

  @override
  String get expenseTripHint => 'p. ej. obra calle Mayor, ida y vuelta';

  @override
  String setupMileageLabel(String unit) {
    return 'Tarifa por $unit';
  }

  @override
  String get setupMileageHint =>
      'Para trayectos con tu propio vehículo. Es un punto de partida: comprueba la tarifa oficial del año.';

  @override
  String get timeTitle => 'Tiempo';

  @override
  String get timeStart => 'Iniciar cronómetro';

  @override
  String get timeStop => 'Parar';

  @override
  String get timeWorkingOn => '¿En qué estás trabajando?';

  @override
  String get timeClient => 'Cliente';

  @override
  String get timeNoClient => 'Sin cliente';

  @override
  String get timeAdd => 'Añadir tiempo';

  @override
  String get timeAddTitle => 'Tiempo trabajado';

  @override
  String get timeHours => 'Horas';

  @override
  String get timeHoursInvalid => 'Escribe las horas trabajadas';

  @override
  String get timeToBill => 'Sin facturar';

  @override
  String get timeBilled => 'Facturado';

  @override
  String get timeBillButton => 'Crear factura';

  @override
  String get timeHourlyRate => 'Precio por hora';

  @override
  String get timeEmptyTitle => 'Aún no hay tiempo registrado';

  @override
  String get timeEmptyMessage =>
      'Inicia el cronómetro al empezar un trabajo y páralo al irte. Las horas se convierten en factura con un toque.';

  @override
  String timeLine(String date) {
    return 'Trabajo del $date';
  }

  @override
  String get timeDeleteTitle => '¿Eliminar este tiempo?';

  @override
  String get timeUnit => 'h';

  @override
  String timeTotalHours(String hours) {
    return '$hours h';
  }
}
