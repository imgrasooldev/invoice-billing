import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/app/database/app_database.dart';
import 'package:template_app/features/invoicing/data/local/invoicing_local_source.dart';
import 'package:template_app/features/invoicing/data/repositories/local_invoicing_repositories.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/client.dart';
import 'package:template_app/features/invoicing/domain/entities/time_entry.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/presentation/time/time_billing.dart';
import 'package:template_app/features/invoicing/presentation/time/time_page.dart';

import '../../../helpers/pump_app.dart';

/// A clock the test moves forward.
class _Clock implements Clock {
  DateTime now = DateTime.utc(2027, 5, 3, 8);

  @override
  DateTime nowUtc() => now;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late LocalBusinessProfileRepository profiles;
  late LocalClientRepository clients;
  late LocalDocumentRepository documents;
  late LocalTimeEntryRepository time;
  late Client client;
  final clock = _Clock();

  setUp(() async {
    clock.now = DateTime.utc(2027, 5, 3, 8);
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
    time = LocalTimeEntryRepository(local: local, ids: ids, clock: clock);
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
    client = (await clients.saveClient(const ClientDraft(name: 'Sophie Byrne')))
        .valueOrNull!;
  });

  tearDown(() => db.close());

  test('hours: any started minute counts, kept in thousandths', () {
    final e = TimeEntry(
      id: 't',
      startedAt: DateTime.utc(2027, 1, 1, 9),
      endedAt: DateTime.utc(2027, 1, 1, 10, 29, 1),
      createdAt: DateTime.utc(2027),
      updatedAt: DateTime.utc(2027),
    );
    expect(e.minutes(DateTime.utc(2027)), 90);
    expect(e.hoursMilli(DateTime.utc(2027)), 1500);
  });

  test('one timer at a time; stop, add by hand, delete', () async {
    final first = (await time.start(
      client: client,
      note: 'Boiler',
    )).valueOrNull!;
    clock.now = clock.now.add(const Duration(minutes: 45));
    // Starting again stops the first.
    final second = (await time.start()).valueOrNull!;
    var list = await time.watchEntries().first;
    expect(list.first.id, second.id);
    expect(list.where((e) => e.isRunning), hasLength(1));
    expect(list.firstWhere((e) => e.id == first.id).minutes(clock.now), 45);
    expect(list.firstWhere((e) => e.id == first.id).clientName, 'Sophie Byrne');

    clock.now = clock.now.add(const Duration(minutes: 10));
    final stopped = (await time.stop(second.id)).valueOrNull!;
    expect(stopped.isRunning, isFalse);

    final bad = await time.addEntry(startedAt: clock.now, endedAt: clock.now);
    expect(bad.failureOrNull, isA<ValidationFailure>());
    await time.addEntry(
      startedAt: DateTime.utc(2027, 5, 1, 8),
      endedAt: DateTime.utc(2027, 5, 1, 11),
      client: client,
    );
    await time.deleteEntry(second.id);
    list = await time.watchEntries().first;
    expect(list, hasLength(2));
  });

  test('billing makes a draft invoice of labour lines, once', () async {
    final a = (await time.addEntry(
      startedAt: DateTime.utc(2027, 5, 1, 8),
      endedAt: DateTime.utc(2027, 5, 1, 10, 30),
      client: client,
      note: 'Bathroom',
    )).valueOrNull!;
    final b = (await time.addEntry(
      startedAt: DateTime.utc(2027, 5, 2, 8),
      endedAt: DateTime.utc(2027, 5, 2, 9),
      client: client,
    )).valueOrNull!;
    final billing = TimeBilling(
      documents: documents,
      time: time,
      profiles: profiles,
      clock: clock,
    );

    final result = await billing.bill(
      entries: [b, a],
      client: client,
      hourlyRateMinor: 6000,
      describe: (e) => e.note.isEmpty ? 'Work' : e.note,
      unit: 'h',
    );

    final invoice = (await documents.getDocument(result.valueOrNull!))
        .valueOrNull!;
    expect(invoice.clientName, 'Sophie Byrne');
    expect(invoice.lines.map((l) => l.description), ['Bathroom', 'Work']);
    expect(invoice.lines.map((l) => l.quantityMilli), [2500, 1000]);
    expect(invoice.lines.every((l) => l.isLabour && l.unit == 'h'), isTrue);
    expect(invoice.lines.first.taxRateBasisPoints, 1350);
    expect(invoice.totals.netMinor, 21000);

    final list = await time.watchEntries().first;
    expect(list.every((e) => e.invoiceId == invoice.id), isTrue);
    // Already billed: nothing left to bill.
    final again = await billing.bill(
      entries: list,
      client: client,
      hourlyRateMinor: 6000,
      describe: (e) => '',
      unit: 'h',
    );
    expect(again.failureOrNull, isA<ValidationFailure>());
  });

  test('the usual hourly rate comes from the trade', () {
    expect(
      TimeBilling.usualHourlyRate(
        const BusinessProfile(
          name: 'x',
          countryCode: 'IE',
          currencyCode: 'EUR',
          trade: Trade.plumber,
        ),
      ),
      greaterThan(0),
    );
  });

  testWidgets('the page starts and stops the timer', (tester) async {
    await tester.pumpApp(
      TimePage(
        time: time,
        clients: clients,
        profiles: profiles,
        billing: TimeBilling(
          documents: documents,
          time: time,
          profiles: profiles,
          clock: clock,
        ),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(Durations.short2));
    await tester.pump();
    expect(find.text('No time logged yet'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Leak');
    await tester.tap(find.text('Start timer'));
    await tester.runAsync(() => Future<void>.delayed(Durations.short2));
    await tester.pump();
    expect(find.text('Stop'), findsOneWidget);
    expect(find.text('Leak'), findsOneWidget);

    await tester.tap(find.text('Stop'));
    await tester.runAsync(() => Future<void>.delayed(Durations.short2));
    await tester.pump();
    expect(find.text('Start timer'), findsOneWidget);
    expect(find.text('Not billed yet'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    // Lets drift close its query streams.
    await tester.pump(Duration.zero);
  }, timeout: const Timeout(Duration(seconds: 40)));
}
