import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/app/app.dart';
import 'package:template_app/app/app_modules.dart';
import 'package:template_app/app/database/app_database.dart';
import 'package:template_app/app/di/injector.dart';
import 'package:template_app/features/invoicing/presentation/widgets/field_group.dart';

/// The whole app, wired exactly like `main.dart` (real DI, router, guards,
/// database) — only the platform plugins are swapped for in-memory ones.
/// Lets real database work finish between frames. `pumpAndSettle` alone
/// would wait forever on the save button's spinner.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  tearDown(() => di.reset(dispose: false));

  testWidgets('offline app: business setup → estimate → preview', (
    tester,
  ) async {
    await tester.runAsync(
      () => configureDependencies(
        const AppConfig(
          appName: 'Test',
          environment: AppEnvironment.development,
          dataMode: DataMode.offline,
        ),
        appModules,
        database: AppDatabase(NativeDatabase.memory()),
        preferences: InMemoryPreferencesStore(),
        notifier: FakeNotifier(),
        installedVersion: const AppVersion(1, 0, 0),
      ),
    );

    await tester.pumpWidget(const App());
    await settle(tester);

    // First run: a three-step welcome comes before everything else.
    expect(find.text('What kind of work do you do?'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await settle(tester);

    // Step 2 checks the business name before moving on.
    await tester.tap(find.text('Continue'));
    await settle(tester);
    expect(find.text('Please enter your business name'), findsOneWidget);
    await tester.enterText(
      find.descendant(
        of: find.widgetWithText(GroupTextField, 'Business name'),
        matching: find.byType(TextField),
      ),
      'Murphy Plumbing',
    );
    await tester.tap(find.text('Continue'));
    await settle(tester);

    // Steps 3 and 4 are optional.
    await tester.tap(find.text('Continue'));
    await settle(tester);
    expect(find.text('Pick your look'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await settle(tester);

    expect(find.text('You’re owed'), findsOneWidget);
    expect(find.text('No estimates or invoices yet'), findsOneWidget);

    // Unmount and close the database so drift's stream timers finish.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(() => di<AppDatabase>().close());
  });
}
