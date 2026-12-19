import 'dart:typed_data';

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
import 'package:template_app/features/invoicing/domain/entities/payment.dart';
import 'package:template_app/features/invoicing/domain/entities/saved_item.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';

/// Real in-memory SQLite: SQL, transactions and numbering are exercised.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late FixedClock clock;
  late LocalBusinessProfileRepository profiles;
  late LocalClientRepository clients;
  late LocalDocumentRepository documents;

  const profile = BusinessProfile(
    name: 'Murphy Plumbing',
    countryCode: 'IE',
    currencyCode: 'EUR',
    trade: Trade.plumber,
    vatRegistered: true,
    vatNumber: 'IE1234567T',
    defaultTaxRateBasisPoints: 1350,
  );

  const tap = LineItem(
    description: ' Replace mixer tap ',
    quantityMilli: 1000,
    unitPriceMinor: 18500,
    taxRateBasisPoints: 1350,
  );

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    clock = FixedClock(DateTime.utc(2027, 1, 10, 9));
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
  });

  tearDown(() => db.close());

  Future<Client> sophie() async => (await clients.saveClient(
    const ClientDraft(name: 'Sophie Laurent', address: 'Dublin 6'),
  )).valueOrNull!;

  DocumentDraft draft(DocumentKind kind, String clientId) => DocumentDraft(
    kind: kind,
    clientId: clientId,
    issueDate: DateTime.utc(2027, 1, 10),
    dueDate: DateTime.utc(2027, 1, 24),
    lines: const [tap],
  );

  test('profile: null before setup, then the saved one', () async {
    expect(await profiles.watchProfile().first, isNull);
    await profiles.saveProfile(profile.copyWith(name: '  Murphy Plumbing '));
    expect((await profiles.getProfile()).valueOrNull, profile);
  });

  test('profile: VAT registered needs a VAT number', () async {
    final result = await profiles.saveProfile(profile.copyWith(vatNumber: ''));
    expect(
      result.failureOrNull,
      isA<ValidationFailure>().having(
        (f) => f.fieldErrors['vatNumber'],
        'vat error',
        BusinessProfile.vatNumberRequired,
      ),
    );
  });

  test('clients: listed A–Z, deleted ones hidden', () async {
    await clients.saveClient(const ClientDraft(name: 'zoe'));
    final anna = (await clients.saveClient(const ClientDraft(name: 'Anna')))
        .valueOrNull!;
    await clients.saveClient(const ClientDraft(name: 'Liam'));
    expect((await clients.watchClients().first).map((c) => c.name), [
      'Anna',
      'Liam',
      'zoe',
    ]);

    await clients.deleteClient(anna.id);
    expect(await clients.watchClients().first, hasLength(2));
  });

  test('documents: numbered per kind and year without gaps', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();

    final first = await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    );
    final second = await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    );
    final estimate = await documents.saveDocument(
      draft(DocumentKind.estimate, client.id),
    );

    expect(first.valueOrNull!.number, 'INV-2027-001');
    expect(second.valueOrNull!.number, 'INV-2027-002');
    expect(estimate.valueOrNull!.number, 'EST-2027-001');
    expect(first.valueOrNull!.lines.single.description, 'Replace mixer tap');
    expect(first.valueOrNull!.clientName, 'Sophie Laurent');
    expect(first.valueOrNull!.currencyCode, 'EUR');
  });

  test('documents: editing keeps the number; issued ones are locked', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final created = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;

    final edited = await documents.saveDocument(
      DocumentDraft(
        id: created.id,
        kind: DocumentKind.invoice,
        clientId: client.id,
        issueDate: created.issueDate,
        dueDate: created.dueDate,
        lines: const [tap, tap],
      ),
    );
    expect(edited.valueOrNull!.number, created.number);
    expect(edited.valueOrNull!.lines, hasLength(2));

    await documents.setStatus(created.id, DocumentStatus.sent);
    final locked = await documents.saveDocument(
      draft(DocumentKind.invoice, client.id).copyWith(),
    );
    expect(locked.isOk, isTrue); // a new draft is fine…
    final relock = await documents.saveDocument(
      DocumentDraft(
        id: created.id,
        kind: DocumentKind.invoice,
        clientId: client.id,
        issueDate: created.issueDate,
        dueDate: created.dueDate,
        lines: const [tap],
      ),
    );
    expect(relock.failureOrNull, isA<ConflictFailure>()); // …but not this one
  });

  test('documents: invoices are voided, draft estimates deleted', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final invoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;
    final estimate = (await documents.saveDocument(
      draft(DocumentKind.estimate, client.id),
    )).valueOrNull!;

    await documents.deleteDocument(invoice.id);
    await documents.deleteDocument(estimate.id);

    final left = await documents.watchDocuments().first;
    expect(left.single.id, invoice.id);
    expect(left.single.status, DocumentStatus.voided);
  });

  test('documents: an estimate becomes an invoice', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final estimate = (await documents.saveDocument(
      draft(DocumentKind.estimate, client.id),
    )).valueOrNull!;

    final invoice = (await documents.convertToInvoice(estimate.id))
        .valueOrNull!;

    expect(invoice.kind, DocumentKind.invoice);
    expect(invoice.number, 'INV-2027-001');
    expect(invoice.sourceEstimateId, estimate.id);
    expect(invoice.lines, estimate.lines);
    expect(invoice.dueDate, DateTime.utc(2027, 1, 24));
    expect(
      (await documents.getDocument(estimate.id)).valueOrNull!.status,
      DocumentStatus.accepted,
    );
  });

  test('documents: the client signs an estimate on the phone', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final estimate = (await documents.saveDocument(
      draft(DocumentKind.estimate, client.id),
    )).valueOrNull!;
    final png = Uint8List.fromList([1, 2, 3]);

    final signed = (await documents.acceptWithSignature(
      estimate.id,
      signaturePng: png,
      signedBy: ' Sophie Laurent ',
    )).valueOrNull!;

    expect(signed.status, DocumentStatus.accepted);
    expect(signed.acceptedBy, 'Sophie Laurent');
    expect(signed.acceptedAt, clock.nowUtc());
    final stored = (await documents.getDocument(estimate.id)).valueOrNull!;
    expect(stored.acceptedSignaturePng, png);

    // Once accepted, it can't be signed again; invoices never.
    final again = await documents.acceptWithSignature(
      estimate.id,
      signaturePng: png,
      signedBy: 'X',
    );
    expect(again.failureOrNull, isA<ConflictFailure>());
    final invoice = (await documents.convertToInvoice(estimate.id))
        .valueOrNull!;
    expect(invoice.isSigned, isFalse);
    final onInvoice = await documents.acceptWithSignature(
      invoice.id,
      signaturePng: png,
      signedBy: 'X',
    );
    expect(onInvoice.failureOrNull, isA<ConflictFailure>());
  });

  test('profile: IBAN, BIC and no-VAT note are kept', () async {
    const own = BusinessProfile(
      name: 'Müller Sanitär',
      countryCode: 'DE',
      currencyCode: 'EUR',
      trade: Trade.plumber,
      iban: 'DE89370400440532013000',
      bic: 'COBADEFFXXX',
      vatExemptionNote: 'Kleinunternehmer',
    );
    await profiles.saveProfile(own);
    expect((await profiles.getProfile()).valueOrNull, own);
  });

  test('documents: only invoices can be paid', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final estimate = (await documents.saveDocument(
      draft(DocumentKind.estimate, client.id),
    )).valueOrNull!;

    final result = await documents.setStatus(estimate.id, DocumentStatus.paid);
    expect(result.failureOrNull, isA<ConflictFailure>());
  });

  test('documents: a client copy survives later edits', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final invoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;

    await clients.saveClient(
      ClientDraft(id: client.id, name: 'Sophie Martin', address: 'Cork'),
    );

    final stored = (await documents.getDocument(invoice.id)).valueOrNull!;
    expect(stored.clientName, 'Sophie Laurent');
    expect(stored.clientAddress, 'Dublin 6');
  });

  test('payments: part payments, then paid in full, and undo', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final invoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;
    await documents.setStatus(invoice.id, DocumentStatus.sent);
    final total = invoice.totals.totalMinor;
    final on = DateTime.utc(2027, 3, 2);

    final zero = await documents.recordPayment(
      invoice.id,
      amountMinor: 0,
      receivedOn: on,
    );
    expect(zero.failureOrNull, isA<ValidationFailure>());

    final part = (await documents.recordPayment(
      invoice.id,
      amountMinor: 1000,
      receivedOn: on,
      method: PaymentMethod.cash,
    )).valueOrNull!;
    expect(part.status, DocumentStatus.sent);
    expect(part.isPartlyPaid, isTrue);
    expect(part.balanceMinor, total - 1000);
    expect(part.paidAt, isNull);

    final rest = (await documents.recordPayment(
      invoice.id,
      amountMinor: total - 1000,
      receivedOn: on.add(const Duration(days: 3)),
    )).valueOrNull!;
    expect(rest.status, DocumentStatus.paid);
    expect(rest.balanceMinor, 0);
    expect(rest.paidAt, on.add(const Duration(days: 3)));

    // Stored and read back.
    final stored = (await documents.getDocument(invoice.id)).valueOrNull!;
    expect(stored.payments.map((p) => p.amountMinor), [1000, total - 1000]);
    expect(stored.payments.first.method, PaymentMethod.cash);

    final undone = (await documents.removePayment(
      invoice.id,
      stored.payments.last.id,
    )).valueOrNull!;
    expect(undone.status, DocumentStatus.sent);
    expect(undone.balanceMinor, total - 1000);
  });

  test('payments: "mark paid" records what is left', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final invoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;
    await documents.setStatus(invoice.id, DocumentStatus.sent);
    await documents.recordPayment(
      invoice.id,
      amountMinor: 500,
      receivedOn: DateTime.utc(2027, 3),
    );

    final paid = (await documents.setStatus(
      invoice.id,
      DocumentStatus.paid,
    )).valueOrNull!;
    expect(paid.status, DocumentStatus.paid);
    expect(paid.paidMinor, invoice.totals.totalMinor);

    // Back to unpaid clears the payments.
    final reopened = (await documents.setStatus(
      invoice.id,
      DocumentStatus.sent,
    )).valueOrNull!;
    expect(reopened.payments, isEmpty);
    expect(reopened.paidAt, isNull);
  });

  test(
    'numbers use the business prefix; the next number can move up',
    () async {
      await profiles.saveProfile(profile.copyWith(invoicePrefix: 'F'));
      final client = await sophie();
      expect((await documents.nextNumber(DocumentKind.invoice)).valueOrNull, 1);

      expect(
        (await documents.setNextNumber(DocumentKind.invoice, 120)).valueOrNull,
        120,
      );
      final invoice = (await documents.saveDocument(
        draft(DocumentKind.invoice, client.id),
      )).valueOrNull!;
      expect(invoice.number, endsWith('-120'));
      expect(invoice.number, startsWith('F-'));

      // A used number cannot be given out again.
      final back = await documents.setNextNumber(DocumentKind.invoice, 50);
      expect(back.failureOrNull, isA<ValidationFailure>());
    },
  );

  test('a credit note takes its amount off the invoice', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final invoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;

    // Drafts cannot be credited.
    expect(
      (await documents.createCreditNote(invoice.id)).failureOrNull,
      isA<ConflictFailure>(),
    );

    await documents.setStatus(invoice.id, DocumentStatus.sent);
    final note = (await documents.createCreditNote(invoice.id)).valueOrNull!;
    expect(note.kind, DocumentKind.creditNote);
    expect(note.status, DocumentStatus.draft);
    expect(note.number, startsWith('CN-'));
    expect(note.reference, invoice.number);
    expect(note.lines, invoice.lines);

    final issued = (await documents.setStatus(
      note.id,
      DocumentStatus.sent,
    )).valueOrNull!;
    expect(issued.status, DocumentStatus.sent);

    final credited = (await documents.getDocument(invoice.id)).valueOrNull!;
    expect(credited.balanceMinor, 0);
    expect(credited.isCredited, isTrue);
    expect(credited.receivedMinor, 0);

    // An issued credit note is final.
    expect(
      (await documents.setStatus(note.id, DocumentStatus.voided)).failureOrNull,
      isA<ConflictFailure>(),
    );
    expect(
      (await documents.deleteDocument(note.id)).failureOrNull,
      isA<ConflictFailure>(),
    );
  });

  test('a partial credit note leaves the rest owed', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final invoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;
    await documents.setStatus(invoice.id, DocumentStatus.sent);
    final note = (await documents.createCreditNote(invoice.id)).valueOrNull!;
    final half = note.lines.first.copyWith(
      unitPriceMinor: note.lines.first.unitPriceMinor ~/ 2,
    );
    await documents.saveDocument(
      DocumentDraft(
        id: note.id,
        kind: DocumentKind.creditNote,
        clientId: client.id,
        issueDate: note.issueDate,
        dueDate: note.dueDate,
        lines: [half, ...note.lines.skip(1)],
        sourceEstimateId: invoice.id,
        reference: invoice.number,
      ),
    );
    await documents.setStatus(note.id, DocumentStatus.sent);

    final after = (await documents.getDocument(invoice.id)).valueOrNull!;
    expect(after.status, DocumentStatus.sent);
    expect(after.creditedMinor, greaterThan(0));
    expect(after.balanceMinor, invoice.totals.totalMinor - after.creditedMinor);
  });

  test('addMonths keeps month ends', () {
    expect(addMonths(DateTime.utc(2027, 1, 31), 1), DateTime.utc(2027, 2, 28));
    expect(addMonths(DateTime.utc(2027, 1, 31), 2), DateTime.utc(2027, 3, 31));
    expect(addMonths(DateTime.utc(2027, 11, 15), 3), DateTime.utc(2028, 2, 15));
  });

  test('repeats: due copies become drafts, then the date moves on', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final invoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;
    await documents.setStatus(invoice.id, DocumentStatus.sent);
    final issued = invoice.issueDate;

    final repeating = (await documents.setRepeat(
      invoice.id,
      1,
      today: issued,
    )).valueOrNull!;
    expect(repeating.nextRepeatOn, addMonths(issued, 1));

    // Nothing due yet.
    expect((await documents.createDueRepeats(issued)).valueOrNull, 0);

    // Away for two months and a bit: two copies, dated on schedule.
    final later = addMonths(issued, 2).add(const Duration(days: 3));
    expect((await documents.createDueRepeats(later)).valueOrNull, 2);
    final all = await documents.watchDocuments().first;
    final copies = all.where((d) => d.id != invoice.id).toList();
    expect(copies.map((d) => d.status), everyElement(DocumentStatus.draft));
    expect(copies.map((d) => d.issueDate).toSet(), {
      addMonths(issued, 1),
      addMonths(issued, 2),
    });
    for (final copy in copies) {
      expect(copy.lines, invoice.lines);
    }
    final source = (await documents.getDocument(invoice.id)).valueOrNull!;
    expect(source.nextRepeatOn, addMonths(issued, 3));

    // Run again the same day: nothing new.
    expect((await documents.createDueRepeats(later)).valueOrNull, 0);

    // Stop.
    final stopped = (await documents.setRepeat(
      invoice.id,
      0,
      today: later,
    )).valueOrNull!;
    expect(stopped.repeats, isFalse);
  });

  test('repeats: drafts cannot repeat', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final draftInvoice = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id),
    )).valueOrNull!;
    final result = await documents.setRepeat(
      draftInvoice.id,
      1,
      today: draftInvoice.issueDate,
    );
    expect(result.failureOrNull, isA<ConflictFailure>());
  });

  test('duplicate: a new draft with the same lines, dated today', () async {
    await profiles.saveProfile(profile);
    final client = await sophie();
    final original = (await documents.saveDocument(
      draft(DocumentKind.invoice, client.id).copyWith(discountBasisPoints: 500),
    )).valueOrNull!;
    await documents.setStatus(original.id, DocumentStatus.sent);

    final copy = (await documents.duplicate(original.id)).valueOrNull!;

    expect(copy.id, isNot(original.id));
    expect(copy.number, 'INV-2027-002');
    expect(copy.status, DocumentStatus.draft);
    expect(copy.lines, original.lines);
    expect(copy.discountBasisPoints, 500);
    expect(copy.issueDate, DateTime.utc(2027, 1, 10));
  });

  test('saved items: add, change, search and delete', () async {
    final items = LocalSavedItemRepository(
      local: InvoicingLocalSource(db),
      ids: SequentialIdGenerator(prefix: 'item'),
      clock: clock,
    );

    final added = (await items.saveItem(
      const SavedItemDraft(
        description: ' Boiler service ',
        unitPriceMinor: 9500,
      ),
    )).valueOrNull!;
    await items.saveItem(
      SavedItemDraft(
        id: added.id,
        description: 'Boiler service',
        unitPriceMinor: 11000,
        unit: 'job',
      ),
    );
    await items.saveItem(
      const SavedItemDraft(description: 'Call-out', unitPriceMinor: 8000),
    );

    final all = await items.watchItems().first;
    expect(all.map((i) => i.description), ['Boiler service', 'Call-out']);
    expect(all.first.unitPriceMinor, 11000);
    expect(
      (await items.watchItems(query: 'call').first).single.description,
      'Call-out',
    );

    await items.deleteItem(added.id);
    expect(await items.watchItems().first, hasLength(1));
  });

  test('saved items: a description is required', () async {
    final items = LocalSavedItemRepository(
      local: InvoicingLocalSource(db),
      ids: SequentialIdGenerator(),
      clock: clock,
    );

    final result = await items.saveItem(
      const SavedItemDraft(description: ' ', unitPriceMinor: 100),
    );

    expect(result.failureOrNull, isA<ValidationFailure>());
  });

  test('logo and signature are stored with the profile', () async {
    final logo = Uint8List.fromList([1, 2, 3]);
    await profiles.saveProfile(profile.copyWith(logoPng: logo));

    final saved = (await profiles.getProfile()).valueOrNull!;
    expect(saved.logoPng, logo);
    expect(saved.signaturePng, isNull);

    await profiles.saveProfile(saved.copyWith(clearLogo: true));
    expect((await profiles.getProfile()).valueOrNull!.logoPng, isNull);
  });
}
