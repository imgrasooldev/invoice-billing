import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kit_app/kit_app.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import 'data/local/invoicing_local_source.dart';
import 'data/repositories/local_invoicing_repositories.dart';
import 'domain/entities/business_profile.dart';
import 'domain/repositories/invoicing_repositories.dart';
import 'invoicing_routes.dart';
import 'presentation/editor/document_editor_cubit.dart';
import 'presentation/editor/document_editor_page.dart';
import 'presentation/home/documents_cubit.dart';
import 'presentation/home/documents_page.dart';
import 'presentation/items/items_page.dart';
import 'presentation/preview/document_preview_cubit.dart';
import 'presentation/preview/document_preview_page.dart';
import 'presentation/setup/setup_cubit.dart';
import 'presentation/setup/setup_page.dart';

/// Estimates, invoices, clients and the business profile.
///
/// Offline-first: everything lives in the device database. The tables carry
/// sync columns, so a hybrid (cloud backup) mode can come later without a
/// migration.
class InvoicingModule extends FeatureModule {
  const new();

  @override
  String get name => 'invoicing';

  @override
  void register(GetIt di, AppConfig config) {
    di
      ..registerLazySingleton(() => InvoicingLocalSource(di()))
      ..registerLazySingleton<BusinessProfileRepository>(
        () => LocalBusinessProfileRepository(local: di(), clock: di()),
      )
      ..registerLazySingleton<ClientRepository>(
        () => LocalClientRepository(local: di(), ids: di(), clock: di()),
      )
      ..registerLazySingleton<SavedItemRepository>(
        () => LocalSavedItemRepository(local: di(), ids: di(), clock: di()),
      )
      ..registerLazySingleton<DocumentRepository>(
        () => LocalDocumentRepository(
          local: di(),
          profiles: di(),
          ids: di(),
          clock: di(),
        ),
      )
      ..registerLazySingleton(() => _SetupGate(di()))
      ..registerFactory(() => SetupCubit(di()))
      ..registerFactory(() => DocumentsCubit(di(), di(), di()))
      ..registerFactory(() => DocumentEditorCubit(di(), di(), di(), di()))
      ..registerFactory(() => DocumentPreviewCubit(di(), di()));
  }

  @override
  Future<void> initialize(GetIt di) => di<_SetupGate>().start();

  @override
  ShellDestination get destination => ShellDestination(
    path: InvoicingRoutes.home,
    icon: Icons.receipt_long_outlined,
    selectedIcon: Icons.receipt_long,
    label: (context) => context.l10n.navDocuments,
  );

  @override
  List<RouteBase> shellRoutes(GetIt di) => [
    GoRoute(
      path: InvoicingRoutes.home,
      builder: (context, state) => BlocProvider(
        create: (_) => di<DocumentsCubit>()..start(),
        child: const DocumentsPage(),
      ),
    ),
  ];

  @override
  List<RouteBase> routes(GetIt di) => [
    GoRoute(
      path: InvoicingRoutes.items,
      builder: (context, state) =>
          ItemsPage(items: di(), currencyCode: di<_SetupGate>().currencyCode),
    ),
    GoRoute(
      path: InvoicingRoutes.setup,
      builder: (context, state) => BlocProvider(
        create: (_) => _started(di<SetupCubit>(), (c) => c.start()),
        child: const SetupPage(),
      ),
    ),
    GoRoute(
      path: InvoicingRoutes.newPattern,
      builder: (context, state) => BlocProvider(
        create: (_) => _started(
          di<DocumentEditorCubit>(),
          (c) => c.start(
            kind: InvoicingRoutes.kindFromPath(state.pathParameters['kind']),
            clientId: state.uri.queryParameters['client'],
          ),
        ),
        child: DocumentEditorPage(clients: di(), items: di()),
      ),
    ),
    GoRoute(
      path: InvoicingRoutes.editPattern,
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return BlocProvider(
          create: (_) => _started(
            di<DocumentEditorCubit>(),
            (c) => c.start(
              kind: InvoicingRoutes.kindFromPath(null),
              documentId: id,
            ),
          ),
          child: DocumentEditorPage(clients: di(), items: di()),
        );
      },
    ),
    GoRoute(
      path: InvoicingRoutes.viewPattern,
      builder: (context, state) => BlocProvider(
        create: (_) => _started(
          di<DocumentPreviewCubit>(),
          (c) => c.start(state.pathParameters['id']!),
        ),
        child: const DocumentPreviewPage(),
      ),
    ),
  ];

  /// No business profile yet: everything leads to setup first.
  @override
  ModuleRedirect redirect(GetIt di) => (context, state) {
    final gate = di<_SetupGate>();
    final atSetup = state.matchedLocation == InvoicingRoutes.setup;
    // Only this feature's own pages wait for setup, so guards of other
    // features (sign-in…) keep working.
    if (!gate.hasProfile &&
        !atSetup &&
        InvoicingRoutes.owns(state.matchedLocation)) {
      return InvoicingRoutes.setup;
    }
    if (atSetup && gate.justFinished) {
      gate.justFinished = false;
      return InvoicingRoutes.home;
    }
    return null;
  };

  @override
  Stream<Object?> routerRefresh(GetIt di) => di<_SetupGate>().changes;

  @override
  List<SettingsSection> settingsSections(GetIt di) => [
    SettingsSection(
      title: (context) => context.l10n.settingsBusiness,
      order: 0,
      builder: (context) => Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.storefront_outlined),
              title: Text(context.l10n.setupEditTitle),
              subtitle: Text(context.l10n.settingsBusinessHint),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(InvoicingRoutes.setup),
            ),
            ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(context.l10n.itemsTitle),
              subtitle: Text(context.l10n.itemsHint),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(InvoicingRoutes.items),
            ),
          ],
        ),
      ),
    ),
  ];
}

/// Kicks off a cubit's async start without blocking the build.
T _started<T>(T cubit, Future<void> Function(T cubit) start) {
  unawaited(start(cubit));
  return cubit;
}

/// Remembers whether a business profile exists, for the router guard.
class _SetupGate {
  new(this._profiles);

  final BusinessProfileRepository _profiles;
  final _changes = StreamController<void>.broadcast();
  StreamSubscription<BusinessProfile?>? _subscription;

  bool hasProfile = false;

  /// The business currency, for pages that show prices outside a document.
  String currencyCode = 'EUR';

  /// True right after first setup, so the guard leaves the setup page once.
  bool justFinished = false;

  Stream<void> get changes => _changes.stream;

  Future<void> start() async {
    final first = (await _profiles.getProfile()).valueOrNull;
    hasProfile = first != null;
    currencyCode = first?.currencyCode ?? currencyCode;
    _subscription = _profiles.watchProfile().listen((profile) {
      final had = hasProfile;
      hasProfile = profile != null;
      currencyCode = profile?.currencyCode ?? currencyCode;
      if (!had && hasProfile) {
        justFinished = true;
        _changes.add(null);
      }
    });
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    await _changes.close();
  }
}
