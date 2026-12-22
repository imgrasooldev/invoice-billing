import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/app/database/app_database.dart';
import 'package:template_app/features/invoicing/data/local/invoicing_local_source.dart';
import 'package:template_app/features/invoicing/data/repositories/local_invoicing_repositories.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/expense.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/presentation/expenses/expense_editor_cubit.dart';
import 'package:template_app/features/invoicing/presentation/expenses/expense_editor_page.dart';
import 'package:template_app/features/invoicing/presentation/reports/expenses_csv.dart';

import '../../../helpers/pump_app.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late LocalBusinessProfileRepository profiles;
  late LocalExpenseRepository expenses;
  final clock = FixedClock(DateTime.utc(2027, 4, 2, 9));
  // A real 1×1 PNG, so the photo preview can decode it.
  final receipt = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
  );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    final local = InvoicingLocalSource(db);
    final ids = SequentialIdGenerator();
    profiles = LocalBusinessProfileRepository(local: local, clock: clock);
    expenses = LocalExpenseRepository(local: local, ids: ids, clock: clock);
    await profiles.saveProfile(
      const BusinessProfile(
        name: 'Becker Haustechnik',
        countryCode: 'DE',
        currencyCode: 'EUR',
        trade: Trade.plumber,
        vatRegistered: true,
        vatNumber: 'DE123456789',
        defaultTaxRateBasisPoints: 1900,
      ),
    );
  });

  tearDown(() => db.close());

  ExpenseDraft draft({
    int amount = 11900,
    int vat = 1900,
    String supplier = 'Bauhaus',
  }) => ExpenseDraft(
    spentOn: DateTime.utc(2027, 4),
    currencyCode: 'EUR',
    amountMinor: amount,
    vatMinor: vat,
    supplier: supplier,
    receiptJpg: receipt,
  );

  group('repository', () {
    test('saves, lists newest first, updates and deletes', () async {
      final first = (await expenses.saveExpense(draft())).valueOrNull!;
      await expenses.saveExpense(
        draft(supplier: 'Aral').copyWith(spentOn: DateTime.utc(2027, 4, 2)),
      );

      var list = await expenses.watchExpenses().first;
      expect(list.map((e) => e.supplier), ['Aral', 'Bauhaus']);
      expect(list.last.receiptJpg, receipt);
      expect(list.last.netMinor, 10000);

      await expenses.saveExpense(
        ExpenseDraft.fromExpense(first).copyWith(clearReceipt: true),
      );
      final updated = (await expenses.getExpense(first.id)).valueOrNull!;
      expect(updated.hasReceipt, isFalse);
      expect(updated.createdAt, first.createdAt);

      await expenses.deleteExpense(first.id);
      list = await expenses.watchExpenses().first;
      expect(list.map((e) => e.supplier), ['Aral']);
      expect(
        (await expenses.getExpense(first.id)).failureOrNull,
        isA<NotFoundFailure>(),
      );
    });

    test('refuses a missing amount, VAT above it, and no name', () async {
      final result = await expenses.saveExpense(draft(amount: 0, supplier: ''));
      expect(
        (result.failureOrNull! as ValidationFailure).fieldErrors.keys,
        containsAll(['amount', 'supplier']),
      );
      final tooMuchVat = await expenses.saveExpense(draft(vat: 11900));
      expect(
        (tooMuchVat.failureOrNull! as ValidationFailure).fieldErrors,
        containsPair('vat', ExpenseDraft.vatTooHigh),
      );
    });
  });

  group('cubit', () {
    test('starts today in the business currency, works VAT out', () async {
      final cubit = ExpenseEditorCubit(expenses, profiles, clock);
      addTearDown(cubit.close);
      await cubit.start();

      expect(cubit.state.draft.spentOn, DateTime.utc(2027, 4, 2));
      expect(cubit.state.draft.currencyCode, 'EUR');
      cubit
        ..setAmount(5950)
        ..vatFromRate(1900)
        ..setSupplier('Würth');
      expect(cubit.state.draft.vatMinor, 950);

      await cubit.save();
      expect(cubit.state.status, ExpenseEditorStatus.saved);
      expect((await expenses.watchExpenses().first).single.vatMinor, 950);
    });

    test('shows field errors and deletes an existing one', () async {
      final saved = (await expenses.saveExpense(draft())).valueOrNull!;
      final cubit = ExpenseEditorCubit(expenses, profiles, clock);
      addTearDown(cubit.close);

      await cubit.start(expenseId: saved.id);
      cubit.setAmount(0);
      await cubit.save();
      expect(cubit.state.fieldErrors, contains('amount'));

      await cubit.delete();
      expect(cubit.state.status, ExpenseEditorStatus.deleted);
      expect(await expenses.watchExpenses().first, isEmpty);
    });
  });

  group('mileage', () {
    test('distance × the country rate; no VAT; rate can change', () async {
      final cubit = ExpenseEditorCubit(expenses, profiles, clock);
      addTearDown(cubit.close);
      await cubit.start();
      // Germany's usual 0.30 € per km.
      expect(cubit.state.tripRateMinor, 30);

      cubit
        ..setVat(500)
        ..setCategory(ExpenseCategory.mileage)
        ..setDistance(42500);
      expect(cubit.state.draft.vatMinor, 0);
      expect(cubit.state.draft.amountMinor, 1275);

      cubit
        ..setTripRate(38)
        ..setSupplier('Baustelle Potsdam');
      expect(cubit.state.draft.amountMinor, 1615);
      await cubit.save();

      final saved = (await expenses.watchExpenses().first).single;
      expect(saved.distanceMilli, 42500);
      expect(saved.amountMinor, 1615);

      final again = ExpenseEditorCubit(expenses, profiles, clock);
      addTearDown(again.close);
      await again.start(expenseId: saved.id);
      expect(again.state.tripRateMinor, 38);
    });

    test('a trip needs a distance', () async {
      final result = await expenses.saveExpense(
        draft(vat: 0).copyWith(category: ExpenseCategory.mileage),
      );
      expect(
        (result.failureOrNull! as ValidationFailure).fieldErrors,
        containsPair('distance', ExpenseDraft.distanceRequired),
      );
    });
  });

  testWidgets('the form takes a receipt photo and saves', (tester) async {
    final cubit = ExpenseEditorCubit(expenses, profiles, clock);
    addTearDown(cubit.close);
    await tester.runAsync(cubit.start);

    await tester.pumpApp(
      BlocProvider.value(
        value: cubit,
        child: ExpenseEditorPage(picker: (_) async => receipt),
      ),
    );
    await tester.pump();

    expect(find.text('New expense'), findsOneWidget);
    await tester.tap(find.text('Take photo'));
    await tester.pump();
    expect(cubit.state.draft.receiptJpg, receipt);
    expect(find.text('Remove photo'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), '23.80');
    await tester.pump();
    await tester.tap(find.text('VAT 19 %'));
    await tester.pump();
    expect(cubit.state.draft.vatMinor, 380);
    await tester.scrollUntilVisible(
      find.text('Fuel'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Fuel'));
    await tester.pump();
    expect(cubit.state.draft.category, ExpenseCategory.fuel);
  });

  test('CSV lists the year by date with net, VAT and total', () {
    final e = Expense(
      id: 'e1',
      spentOn: DateTime.utc(2027, 2, 3),
      category: ExpenseCategory.tools,
      amountMinor: 11900,
      vatMinor: 1900,
      currencyCode: 'EUR',
      supplier: '=Hilti',
      receiptJpg: receipt,
      createdAt: DateTime.utc(2027),
      updatedAt: DateTime.utc(2027),
    );
    final rows = ExpensesCsv.build([e], year: 2027).split('\r\n');
    expect(rows[0], startsWith('Date,Paid to'));
    expect(rows[1], "2027-02-03,'=Hilti,,tools,100.00,19.00,119.00,EUR,,yes");
    expect(ExpensesCsv.build([e], year: 2026).split('\r\n'), hasLength(2));
  });
}
