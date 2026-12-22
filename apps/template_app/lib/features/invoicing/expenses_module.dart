import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kit_app/kit_app.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import 'invoicing_routes.dart';
import 'presentation/expenses/expense_editor_cubit.dart';
import 'presentation/expenses/expense_editor_page.dart';
import 'presentation/expenses/expenses_page.dart';

/// The Expenses tab: receipts with photos, all on the phone. Its
/// repository is registered by `InvoicingModule`, so this module comes
/// after it in `appModules`.
class ExpensesModule extends FeatureModule {
  const new();

  @override
  String get name => 'expenses';

  @override
  void register(GetIt di, AppConfig config) {
    di.registerFactory(() => ExpenseEditorCubit(di(), di(), di()));
  }

  @override
  ShellDestination get destination => ShellDestination(
    path: InvoicingRoutes.expenses,
    icon: Icons.receipt_long_outlined,
    selectedIcon: Icons.receipt_long,
    label: (context) => context.l10n.navExpenses,
  );

  @override
  List<RouteBase> shellRoutes(GetIt di) => [
    GoRoute(
      path: InvoicingRoutes.expenses,
      builder: (context, state) => ExpensesPage(expenses: di(), profiles: di()),
    ),
  ];

  @override
  List<RouteBase> routes(GetIt di) => [
    GoRoute(
      path: InvoicingRoutes.expenseNew,
      builder: (context, state) => BlocProvider(
        create: (_) => _started(di(), (c) => c.start()),
        child: const ExpenseEditorPage(),
      ),
    ),
    GoRoute(
      path: InvoicingRoutes.expensePattern,
      builder: (context, state) => BlocProvider(
        create: (_) => _started(
          di(),
          (c) => c.start(expenseId: state.pathParameters['id']),
        ),
        child: const ExpenseEditorPage(),
      ),
    ),
  ];
}

ExpenseEditorCubit _started(
  ExpenseEditorCubit cubit,
  Future<void> Function(ExpenseEditorCubit) start,
) {
  unawaited(start(cubit));
  return cubit;
}
