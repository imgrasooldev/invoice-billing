import 'package:kit_app/kit_app.dart';

import '../features/about/about_module.dart';
import '../features/app_lock/app_lock_module.dart';
import '../features/backup/backup_module.dart';
import '../features/debug/debug_module.dart';
import '../features/invoicing/clients_module.dart';
import '../features/invoicing/expenses_module.dart';
import '../features/invoicing/invoicing_module.dart';
import '../features/invoicing/reports_module.dart';
import '../features/play_update/play_update_module.dart';
import '../features/review/review_module.dart';
import '../features/settings/settings_module.dart';

/// The whole app, feature by feature.
///
/// * Order = route-guard order (business setup first) and
///   bottom-navigation order (documents, clients, expenses, reports,
///   settings).
/// * TradeBill is offline only: no account, no server. Data stays on the
///   phone and leaves it only through the user's own backup or share.
///
/// Add a feature: generate it (`mason make feature`), then add one line here.
/// Remove a feature: delete its line and folder.
const List<FeatureModule> appModules = [
  // First run: business setup (its guard) before anything else.
  InvoicingModule(),
  ClientsModule(),
  ExpensesModule(),
  ReportsModule(),
  SettingsModule(),
  BackupModule(),
  AppLockModule(),
  // NotificationsModule() comes back with overdue-invoice reminders.
  ReviewModule(),
  PlayUpdateModule(),
  AboutModule(),
  // Developer menu: development and staging builds only, so production
  // builds do not even contain its code.
  if (!_isProduction) DebugModule(),
];

const _isProduction = String.fromEnvironment('APP_ENV') == 'production';
