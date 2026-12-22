import 'package:drift/drift.dart';

import '../../../../app/database/app_database.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/document_style.dart';
import '../../domain/entities/expense.dart';
import '../../domain/entities/saved_item.dart';
import '../../domain/entities/time_entry.dart';
import '../../domain/entities/trade.dart';
import 'invoicing_tables.dart';
import 'line_items_codec.dart';
import 'payments_codec.dart';

/// All SQL for the invoicing feature, in one place.
class InvoicingLocalSource {
  new(this._db);

  final AppDatabase _db;

  // ---------------------------------------------------------------- profile

  Stream<BusinessProfile?> watchProfile() =>
      (_db.select(_db.businessProfiles)
            ..where((t) => t.id.equals(BusinessProfiles.rowId)))
          .watchSingleOrNull()
          .map((row) => row == null ? null : _profile(row));

  Future<BusinessProfile?> findProfile() async {
    final row = await (_db.select(
      _db.businessProfiles,
    )..where((t) => t.id.equals(BusinessProfiles.rowId))).getSingleOrNull();
    return row == null ? null : _profile(row);
  }

  Future<void> upsertProfile(BusinessProfile p, DateTime now) => _db
      .into(_db.businessProfiles)
      .insert(
        BusinessProfilesCompanion.insert(
          id: BusinessProfiles.rowId,
          createdAt: now,
          updatedAt: now,
          name: p.name,
          countryCode: p.countryCode,
          currencyCode: p.currencyCode,
          trade: p.trade.name,
          address: Value(p.address),
          email: Value(p.email),
          phone: Value(p.phone),
          vatRegistered: Value(p.vatRegistered),
          vatNumber: Value(p.vatNumber),
          defaultTaxRate: Value(p.defaultTaxRateBasisPoints),
          paymentTermsDays: Value(p.paymentTermsDays),
          estimateValidDays: Value(p.estimateValidDays),
          paymentDetails: Value(p.paymentDetails),
          logoPng: Value(p.logoPng),
          signaturePng: Value(p.signaturePng),
          invoiceNotes: Value(p.invoiceNotes),
          estimateNotes: Value(p.estimateNotes),
          layout: Value(p.layout.name),
          accentArgb: Value(p.accentArgb),
          invoicePrefix: Value(p.invoicePrefix),
          estimatePrefix: Value(p.estimatePrefix),
          creditNotePrefix: Value(p.creditNotePrefix),
          paperSize: Value(p.paperSize.name),
          iban: Value(p.iban),
          bic: Value(p.bic),
          vatExemptionNote: Value(p.vatExemptionNote),
          withholdingBasisPoints: Value(p.withholdingBasisPoints),
          pricesIncludeTax: Value(p.pricesIncludeTax),
          mileageRateMinor: Value(p.mileageRateMinor),
        ),
        onConflict: DoUpdate(
          (_) => BusinessProfilesCompanion(
            updatedAt: Value(now),
            name: Value(p.name),
            countryCode: Value(p.countryCode),
            currencyCode: Value(p.currencyCode),
            trade: Value(p.trade.name),
            address: Value(p.address),
            email: Value(p.email),
            phone: Value(p.phone),
            vatRegistered: Value(p.vatRegistered),
            vatNumber: Value(p.vatNumber),
            defaultTaxRate: Value(p.defaultTaxRateBasisPoints),
            paymentTermsDays: Value(p.paymentTermsDays),
            estimateValidDays: Value(p.estimateValidDays),
            paymentDetails: Value(p.paymentDetails),
            logoPng: Value(p.logoPng),
            signaturePng: Value(p.signaturePng),
            invoiceNotes: Value(p.invoiceNotes),
            estimateNotes: Value(p.estimateNotes),
            layout: Value(p.layout.name),
            accentArgb: Value(p.accentArgb),
            invoicePrefix: Value(p.invoicePrefix),
            estimatePrefix: Value(p.estimatePrefix),
            creditNotePrefix: Value(p.creditNotePrefix),
            paperSize: Value(p.paperSize.name),
            iban: Value(p.iban),
            bic: Value(p.bic),
            vatExemptionNote: Value(p.vatExemptionNote),
            withholdingBasisPoints: Value(p.withholdingBasisPoints),
            pricesIncludeTax: Value(p.pricesIncludeTax),
            mileageRateMinor: Value(p.mileageRateMinor),
          ),
        ),
      );

  // ---------------------------------------------------------------- clients

  Stream<List<Client>> watchClients({String query = ''}) {
    final search = query.trim();
    final select = _db.select(_db.clients)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.name.collate(Collate.noCase))]);
    if (search.isNotEmpty) {
      select.where(
        (t) =>
            t.name.contains(search) |
            t.email.contains(search) |
            t.phone.contains(search),
      );
    }
    return select.watch().map((rows) => rows.map(_client).toList());
  }

  Future<Client?> findClient(String id) async {
    final row = await (_db.select(
      _db.clients,
    )..where((t) => t.id.equals(id) & t.deletedAt.isNull())).getSingleOrNull();
    return row == null ? null : _client(row);
  }

  Future<void> upsertClient(
    Client c, {
    required DateTime createdAt,
    required DateTime updatedAt,
  }) => _db
      .into(_db.clients)
      .insertOnConflictUpdate(
        ClientsCompanion.insert(
          id: c.id,
          createdAt: createdAt,
          updatedAt: updatedAt,
          name: c.name,
          email: Value(c.email),
          phone: Value(c.phone),
          address: Value(c.address),
          vatNumber: Value(c.vatNumber),
        ),
      );

  Future<DateTime?> clientCreatedAt(String id) async {
    final row = await (_db.select(
      _db.clients,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.createdAt;
  }

  Future<void> markClientDeleted(String id, DateTime at) =>
      (_db.update(_db.clients)..where((t) => t.id.equals(id))).write(
        ClientsCompanion(deletedAt: Value(at), updatedAt: Value(at)),
      );

  // ------------------------------------------------------------ saved items

  Stream<List<SavedItem>> watchItems({String query = ''}) {
    final search = query.trim();
    final select = _db.select(_db.savedItems)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([
        (t) => OrderingTerm.asc(t.description.collate(Collate.noCase)),
      ]);
    if (search.isNotEmpty) {
      select.where((t) => t.description.contains(search));
    }
    return select.watch().map((rows) => rows.map(_item).toList());
  }

  Future<DateTime?> itemCreatedAt(String id) async {
    final row = await (_db.select(
      _db.savedItems,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.createdAt;
  }

  Future<void> upsertItem(
    SavedItem item, {
    required DateTime createdAt,
    required DateTime updatedAt,
  }) => _db
      .into(_db.savedItems)
      .insertOnConflictUpdate(
        SavedItemsCompanion.insert(
          id: item.id,
          createdAt: createdAt,
          updatedAt: updatedAt,
          description: item.description,
          unitPriceMinor: item.unitPriceMinor,
          unit: Value(item.unit),
        ),
      );

  Future<void> markItemDeleted(String id, DateTime at) =>
      (_db.update(_db.savedItems)..where((t) => t.id.equals(id))).write(
        SavedItemsCompanion(deletedAt: Value(at), updatedAt: Value(at)),
      );

  // --------------------------------------------------------------- expenses

  Stream<List<Expense>> watchExpenses() =>
      (_db.select(_db.expenses)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([
              (t) => OrderingTerm.desc(t.spentOn),
              (t) => OrderingTerm.desc(t.createdAt),
            ]))
          .watch()
          .map((rows) => rows.map(_expense).toList());

  Future<Expense?> findExpense(String id) async {
    final row = await (_db.select(
      _db.expenses,
    )..where((t) => t.id.equals(id) & t.deletedAt.isNull())).getSingleOrNull();
    return row == null ? null : _expense(row);
  }

  Future<void> upsertExpense(Expense e) => _db
      .into(_db.expenses)
      .insertOnConflictUpdate(
        ExpensesCompanion.insert(
          id: e.id,
          createdAt: e.createdAt,
          updatedAt: e.updatedAt,
          spentOn: e.spentOn,
          category: e.category.name,
          amountMinor: e.amountMinor,
          vatMinor: Value(e.vatMinor),
          currencyCode: e.currencyCode,
          supplier: Value(e.supplier),
          description: Value(e.description),
          receiptJpg: Value(e.receiptJpg),
          distanceMilli: Value(e.distanceMilli),
        ),
      );

  /// Soft delete; the photo is dropped at once, it can be large.
  Future<void> markExpenseDeleted(String id, DateTime at) =>
      (_db.update(_db.expenses)..where((t) => t.id.equals(id))).write(
        ExpensesCompanion(
          deletedAt: Value(at),
          updatedAt: Value(at),
          receiptJpg: const Value(null),
        ),
      );

  // ------------------------------------------------------------------- time

  Stream<List<TimeEntry>> watchTimeEntries() =>
      (_db.select(_db.timeEntries)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([
              (t) => OrderingTerm(
                expression: t.endedAt.isNull(),
                mode: OrderingMode.desc,
              ),
              (t) => OrderingTerm.desc(t.startedAt),
            ]))
          .watch()
          .map((rows) => rows.map(_timeEntry).toList());

  Future<TimeEntry?> findTimeEntry(String id) async {
    final row = await (_db.select(
      _db.timeEntries,
    )..where((t) => t.id.equals(id) & t.deletedAt.isNull())).getSingleOrNull();
    return row == null ? null : _timeEntry(row);
  }

  Future<List<TimeEntry>> runningTimeEntries() async {
    final rows = await (_db.select(
      _db.timeEntries,
    )..where((t) => t.deletedAt.isNull() & t.endedAt.isNull())).get();
    return rows.map(_timeEntry).toList();
  }

  Future<void> upsertTimeEntry(TimeEntry e) => _db
      .into(_db.timeEntries)
      .insertOnConflictUpdate(
        TimeEntriesCompanion.insert(
          id: e.id,
          createdAt: e.createdAt,
          updatedAt: e.updatedAt,
          startedAt: e.startedAt,
          endedAt: Value(e.endedAt),
          clientId: Value(e.clientId),
          clientName: Value(e.clientName),
          note: Value(e.note),
          invoiceId: Value(e.invoiceId),
        ),
      );

  Future<void> markTimeEntryDeleted(String id, DateTime at) =>
      (_db.update(_db.timeEntries)..where((t) => t.id.equals(id))).write(
        TimeEntriesCompanion(deletedAt: Value(at), updatedAt: Value(at)),
      );

  Future<void> markTimeEntriesBilled(
    List<String> ids,
    String invoiceId,
    DateTime at,
  ) => (_db.update(_db.timeEntries)..where((t) => t.id.isIn(ids))).write(
    TimeEntriesCompanion(invoiceId: Value(invoiceId), updatedAt: Value(at)),
  );

  // -------------------------------------------------------------- documents

  Stream<List<Document>> watchDocuments({DocumentKind? kind}) {
    final select = _db.select(_db.documents)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([
        (t) => OrderingTerm.desc(t.issueDate),
        (t) => OrderingTerm.desc(t.number),
      ]);
    if (kind != null) select.where((t) => t.kind.equals(kind.name));
    return select.watch().map((rows) => rows.map(_document).toList());
  }

  Future<Document?> findDocument(String id) async {
    final row = await (_db.select(
      _db.documents,
    )..where((t) => t.id.equals(id) & t.deletedAt.isNull())).getSingleOrNull();
    return row == null ? null : _document(row);
  }

  Future<void> upsertDocument(Document d) => _db
      .into(_db.documents)
      .insertOnConflictUpdate(
        DocumentsCompanion.insert(
          id: d.id,
          createdAt: d.createdAt,
          updatedAt: d.updatedAt,
          kind: d.kind.name,
          number: d.number,
          status: d.status.name,
          issueDate: d.issueDate,
          dueDate: d.dueDate,
          currencyCode: d.currencyCode,
          linesJson: LineItemsCodec.encode(d.lines),
          clientId: Value(d.clientId),
          clientName: Value(d.clientName),
          clientAddress: Value(d.clientAddress),
          clientVatNumber: Value(d.clientVatNumber),
          notes: Value(d.notes),
          depositPercent: Value(d.depositPercent),
          discountBasisPoints: Value(d.discountBasisPoints),
          withholdingBasisPoints: Value(d.withholdingBasisPoints),
          pricesIncludeTax: Value(d.pricesIncludeTax),
          sourceEstimateId: Value(d.sourceEstimateId),
          paidAt: Value(d.paidAt),
          paymentsJson: Value(PaymentsCodec.encode(d.payments)),
          repeatMonths: Value(d.repeatMonths),
          nextRepeatOn: Value(d.nextRepeatOn),
          reference: Value(d.reference),
          acceptedSignaturePng: Value(d.acceptedSignaturePng),
          acceptedBy: Value(d.acceptedBy),
          acceptedAt: Value(d.acceptedAt),
        ),
      );

  Future<void> markDocumentDeleted(String id, DateTime at) =>
      (_db.update(_db.documents)..where((t) => t.id.equals(id))).write(
        DocumentsCompanion(deletedAt: Value(at), updatedAt: Value(at)),
      );

  /// Reserves and returns the next sequence for [kind] in [year]. Call
  /// inside [transaction] together with the insert that uses it.
  Future<int> nextSequence(DocumentKind kind, int year) async {
    final counters = _db.documentCounters;
    final row =
        await (_db.select(counters)
              ..where((t) => t.kind.equals(kind.name) & t.year.equals(year)))
            .getSingleOrNull();
    final next = (row?.lastSequence ?? 0) + 1;
    await _db
        .into(counters)
        .insertOnConflictUpdate(
          DocumentCountersCompanion.insert(
            kind: kind.name,
            year: year,
            lastSequence: next,
          ),
        );
    return next;
  }

  /// The last sequence used for [kind] in [year] (0 = none yet).
  Future<int> lastSequence(DocumentKind kind, int year) async {
    final counters = _db.documentCounters;
    final row =
        await (_db.select(counters)
              ..where((t) => t.kind.equals(kind.name) & t.year.equals(year)))
            .getSingleOrNull();
    return row?.lastSequence ?? 0;
  }

  Future<void> setLastSequence(DocumentKind kind, int year, int value) => _db
      .into(_db.documentCounters)
      .insertOnConflictUpdate(
        DocumentCountersCompanion.insert(
          kind: kind.name,
          year: year,
          lastSequence: value,
        ),
      );

  Future<T> transaction<T>(Future<T> Function() action) =>
      _db.transaction(action);

  // ---------------------------------------------------------------- mapping

  BusinessProfile _profile(BusinessProfileRow row) => BusinessProfile(
    name: row.name,
    countryCode: row.countryCode,
    currencyCode: row.currencyCode,
    trade: Trade.values.asNameMap()[row.trade] ?? Trade.other,
    address: row.address,
    email: row.email,
    phone: row.phone,
    vatRegistered: row.vatRegistered,
    vatNumber: row.vatNumber,
    defaultTaxRateBasisPoints: row.defaultTaxRate,
    paymentTermsDays: row.paymentTermsDays,
    estimateValidDays: row.estimateValidDays,
    paymentDetails: row.paymentDetails,
    logoPng: row.logoPng,
    signaturePng: row.signaturePng,
    invoiceNotes: row.invoiceNotes,
    estimateNotes: row.estimateNotes,
    layout:
        DocumentLayout.values.asNameMap()[row.layout] ?? DocumentLayout.classic,
    accentArgb: row.accentArgb,
    invoicePrefix: row.invoicePrefix,
    estimatePrefix: row.estimatePrefix,
    creditNotePrefix: row.creditNotePrefix,
    paperSize: PaperSize.values.asNameMap()[row.paperSize] ?? PaperSize.a4,
    iban: row.iban,
    bic: row.bic,
    vatExemptionNote: row.vatExemptionNote,
    withholdingBasisPoints: row.withholdingBasisPoints,
    pricesIncludeTax: row.pricesIncludeTax,
    mileageRateMinor: row.mileageRateMinor,
  );

  Client _client(ClientRow row) => Client(
    id: row.id,
    name: row.name,
    email: row.email,
    phone: row.phone,
    address: row.address,
    vatNumber: row.vatNumber,
  );

  TimeEntry _timeEntry(TimeEntryRow row) => TimeEntry(
    id: row.id,
    startedAt: row.startedAt,
    endedAt: row.endedAt,
    clientId: row.clientId,
    clientName: row.clientName,
    note: row.note,
    invoiceId: row.invoiceId,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  Expense _expense(ExpenseRow row) => Expense(
    id: row.id,
    spentOn: row.spentOn,
    category:
        ExpenseCategory.values.asNameMap()[row.category] ??
        ExpenseCategory.other,
    amountMinor: row.amountMinor,
    vatMinor: row.vatMinor,
    currencyCode: row.currencyCode,
    supplier: row.supplier,
    description: row.description,
    receiptJpg: row.receiptJpg,
    distanceMilli: row.distanceMilli,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  SavedItem _item(SavedItemRow row) => SavedItem(
    id: row.id,
    description: row.description,
    unitPriceMinor: row.unitPriceMinor,
    unit: row.unit,
  );

  Document _document(DocumentRow row) => Document(
    id: row.id,
    kind: DocumentKind.values.asNameMap()[row.kind] ?? DocumentKind.invoice,
    number: row.number,
    status:
        DocumentStatus.values.asNameMap()[row.status] ?? DocumentStatus.draft,
    issueDate: row.issueDate,
    dueDate: row.dueDate,
    currencyCode: row.currencyCode,
    lines: LineItemsCodec.decode(row.linesJson),
    clientId: row.clientId,
    clientName: row.clientName,
    clientAddress: row.clientAddress,
    clientVatNumber: row.clientVatNumber,
    notes: row.notes,
    depositPercent: row.depositPercent,
    discountBasisPoints: row.discountBasisPoints,
    withholdingBasisPoints: row.withholdingBasisPoints,
    pricesIncludeTax: row.pricesIncludeTax,
    sourceEstimateId: row.sourceEstimateId,
    paidAt: row.paidAt,
    payments: PaymentsCodec.decode(row.paymentsJson),
    repeatMonths: row.repeatMonths,
    nextRepeatOn: row.nextRepeatOn,
    reference: row.reference,
    acceptedSignaturePng: row.acceptedSignaturePng,
    acceptedBy: row.acceptedBy,
    acceptedAt: row.acceptedAt,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
