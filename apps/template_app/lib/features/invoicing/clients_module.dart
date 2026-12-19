import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kit_app/kit_app.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import 'invoicing_routes.dart';
import 'presentation/clients/client_detail_page.dart';
import 'presentation/clients/clients_page.dart';

/// The Clients tab. Its repository is registered by `InvoicingModule`, so
/// this module must come after it in `appModules`.
class ClientsModule extends FeatureModule {
  const new();

  @override
  String get name => 'clients';

  @override
  void register(GetIt di, AppConfig config) {}

  @override
  ShellDestination get destination => ShellDestination(
    path: InvoicingRoutes.clients,
    icon: Icons.people_outline,
    selectedIcon: Icons.people,
    label: (context) => context.l10n.navClients,
  );

  @override
  List<RouteBase> shellRoutes(GetIt di) => [
    GoRoute(
      path: InvoicingRoutes.clients,
      builder: (context, state) =>
          ClientsPage(clients: di(), documents: di(), profiles: di()),
      routes: [
        GoRoute(
          path: ':id',
          builder: (context, state) => ClientDetailPage(
            clientId: state.pathParameters['id']!,
            clients: di(),
            documents: di(),
            profiles: di(),
          ),
        ),
      ],
    ),
  ];
}
