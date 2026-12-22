import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:template_app/app/database/app_database.dart';
import 'package:template_app/features/invoicing/data/local/invoicing_local_source.dart';
import 'package:template_app/features/invoicing/data/repositories/local_invoicing_repositories.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/client.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/presentation/editor/document_editor_cubit.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late LocalBusinessProfileRepository profiles;
  late LocalClientRepository clients;
  late LocalDocumentRepository documents;
  late DocumentEditorCubit cubit;
  final clock = FixedClock(DateTime.utc(2027, 1, 10, 9));

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    final local = InvoicingLocalSource(db);
    final ids = SequentialIdGenerator();
    profiles = LocalBusinessProfileRepository(local: local, clock: clock);
    clients = LocalClientRepository(local: local, ids: ids, clock: clock);
    documents = LocalDocumentRepository(
      local: local,
      profiles: profiles,
      ids: ids,
      clock: clock,
    );
    await profiles.saveProfile(
      const BusinessProfile(
        name: 'Murphy Plumbing',
        countryCode: 'IE',
        currencyCode: 'EUR',
        trade: Trade.plumber,
        vatRegistered: true,
        vatNumber: 'IE1234567T',
        defaultTaxRateBasisPoints: 1350,
      ),
    );
    cubit = DocumentEditorCubit(documents, clients, profiles, clock);
  });

  tearDown(() async {
    await cubit.close();
    await db.close();
  });

  test('a new invoice is due after the payment terms', () async {
    await cubit.start(kind: DocumentKind.invoice);

    final draft = cubit.state.draft;
    expect(cubit.state.status, EditorStatus.editing);
    expect(draft.dueDate.difference(draft.issueDate).inDays, 14);
    expect(cubit.state.catalog, isNotEmpty);
  });

  test('new documents start with the default notes for their kind', () async {
    final profile = (await profiles.getProfile()).valueOrNull!;
    await profiles.saveProfile(
      profile.copyWith(
        invoiceNotes: 'Thank you!',
        estimateNotes: 'Valid for 30 days.',
      ),
    );

    await cubit.start(kind: DocumentKind.invoice);
    expect(cubit.state.draft.notes, 'Thank you!');

    final estimate = DocumentEditorCubit(documents, clients, profiles, clock);
    addTearDown(estimate.close);
    await estimate.start(kind: DocumentKind.estimate);
    expect(estimate.state.draft.notes, 'Valid for 30 days.');
  });

  test(
    'new invoices start with the usual withholding; credit notes not',
    () async {
      final profile = (await profiles.getProfile()).valueOrNull!;
      await profiles.saveProfile(
        profile.copyWith(withholdingBasisPoints: 1500),
      );

      await cubit.start(kind: DocumentKind.invoice);
      expect(cubit.state.draft.withholdingBasisPoints, 1500);
      cubit.setWithholding(700);
      expect(cubit.state.draft.totals.withholdingBasisPoints, 700);

      final credit = DocumentEditorCubit(documents, clients, profiles, clock);
      addTearDown(credit.close);
      await credit.start(kind: DocumentKind.creditNote);
      expect(credit.state.draft.withholdingBasisPoints, 0);
    },
  );

  test('with prices including VAT, list prices get VAT added', () async {
    final profile = (await profiles.getProfile()).valueOrNull!;
    await profiles.saveProfile(profile.copyWith(pricesIncludeTax: true));

    await cubit.start(kind: DocumentKind.invoice);
    expect(cubit.state.draft.pricesIncludeTax, isTrue);
    final item = cubit.state.catalog.first;
    final line = cubit.newLine(item);
    expect(line.unitPriceMinor, roundDiv(item.unitPriceMinor * 11350, 10000));

    cubit.setPricesIncludeTax(false);
    expect(cubit.newLine(item).unitPriceMinor, item.unitPriceMinor);
  });

  test('lines from the price list use the business VAT rate', () async {
    await cubit.start(kind: DocumentKind.estimate);
    final item = cubit.state.catalog.first;

    final line = cubit.newLine(item);

    expect(line.description, item.description);
    expect(line.unitPriceMinor, item.unitPriceMinor);
    expect(line.taxRateBasisPoints, 1350);
  });

  test('saving without client or lines shows field errors', () async {
    await cubit.start(kind: DocumentKind.estimate);

    await cubit.save();

    expect(cubit.state.status, EditorStatus.editing);
    expect(cubit.state.fieldErrors.keys, containsAll(['client', 'lines']));
  });

  test('a valid estimate saves with the next number', () async {
    final client = (await clients.saveClient(
      const ClientDraft(name: 'Sophie Laurent'),
    )).valueOrNull!;
    await cubit.start(kind: DocumentKind.estimate);
    cubit
      ..selectClient(client)
      ..addLine(cubit.newLine(cubit.state.catalog.first))
      ..setDeposit(25);

    await cubit.save();

    expect(cubit.state.status, EditorStatus.saved);
    expect(cubit.state.number, 'EST-2027-001');
    final saved = (await documents.getDocument(cubit.state.savedId!))
        .valueOrNull!;
    expect(saved.clientName, 'Sophie Laurent');
    expect(saved.depositPercent, 25);
  });

  test('removing a line updates the totals', () async {
    await cubit.start(kind: DocumentKind.invoice);
    cubit
      ..addLine(cubit.newLine(cubit.state.catalog[0]))
      ..addLine(cubit.newLine(cubit.state.catalog[1]));
    final both = cubit.state.draft.totals.totalMinor;

    cubit.removeLine(0);

    expect(cubit.state.draft.lines, hasLength(1));
    expect(cubit.state.draft.totals.totalMinor, lessThan(both));
  });
}
