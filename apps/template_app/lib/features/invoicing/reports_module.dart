import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kit_app/kit_app.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import 'invoicing_routes.dart';
import 'presentation/reports/reports_page.dart';

/// The Reports tab. Uses the repositories `InvoicingModule` registers, so it
/// comes after it in `appModules`.
class ReportsModule extends FeatureModule {
  const new();

  @override
  String get name => 'reports';

  @override
  void register(GetIt di, AppConfig config) {}

  @override
  ShellDestination get destination => ShellDestination(
    path: InvoicingRoutes.reports,
    icon: Icons.insights_outlined,
    selectedIcon: Icons.insights,
    label: (context) => context.l10n.navReports,
  );

  @override
  List<RouteBase> shellRoutes(GetIt di) => [
    GoRoute(
      path: InvoicingRoutes.reports,
      builder: (context, state) =>
          ReportsPage(documents: di(), profiles: di(), expenses: di()),
    ),
  ];
}
