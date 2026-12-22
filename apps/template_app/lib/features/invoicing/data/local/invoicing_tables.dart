import 'package:drift/drift.dart';
import 'package:kit_data/kit_data.dart';

/// The single business profile row (`id` is always [BusinessProfiles.rowId]).
@DataClassName('BusinessProfileRow')
class BusinessProfiles extends Table with SyncColumns {
  static const rowId = 'me';

  TextColumn get name => text().withLength(max: 120)();
  TextColumn get countryCode => text().withLength(min: 2, max: 2)();
  TextColumn get currencyCode => text().withLength(min: 3, max: 3)();
  TextColumn get trade => text()();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  BoolColumn get vatRegistered =>
      boolean().withDefault(const Constant(false))();
  TextColumn get vatNumber => text().withDefault(const Constant(''))();
  IntColumn get defaultTaxRate => integer().withDefault(const Constant(0))();
  IntColumn get paymentTermsDays => integer().withDefault(const Constant(14))();
  IntColumn get estimateValidDays =>
      integer().withDefault(const Constant(30))();
  TextColumn get paymentDetails => text().withDefault(const Constant(''))();
  BlobColumn get logoPng => blob().nullable()();
  BlobColumn get signaturePng => blob().nullable()();
  TextColumn get invoiceNotes => text().withDefault(const Constant(''))();
  TextColumn get estimateNotes => text().withDefault(const Constant(''))();
  TextColumn get layout => text().withDefault(const Constant('classic'))();
  IntColumn get accentArgb =>
      integer().withDefault(const Constant(0xFF2347D6))();
  TextColumn get invoicePrefix => text().withDefault(const Constant('INV'))();
  TextColumn get estimatePrefix => text().withDefault(const Constant('EST'))();
  TextColumn get creditNotePrefix => text().withDefault(const Constant('CN'))();
  TextColumn get paperSize => text().withDefault(const Constant('a4'))();
  TextColumn get iban => text().withDefault(const Constant(''))();
  TextColumn get bic => text().withDefault(const Constant(''))();
  TextColumn get vatExemptionNote => text().withDefault(const Constant(''))();
  IntColumn get withholdingBasisPoints =>
      integer().withDefault(const Constant(0))();
  BoolColumn get pricesIncludeTax =>
      boolean().withDefault(const Constant(false))();
  IntColumn get mileageRateMinor => integer().withDefault(const Constant(0))();
}

@DataClassName('ClientRow')
@TableIndex(name: 'clients_name', columns: {#name})
class Clients extends Table with SyncColumns {
  TextColumn get name => text().withLength(max: 120)();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get vatNumber => text().withDefault(const Constant(''))();
}

/// Estimates and invoices. Lines are stored as JSON on the row: they only
/// ever belong to their document and are read and written together.
@DataClassName('DocumentRow')
@TableIndex(name: 'documents_issue_date', columns: {#issueDate})
class Documents extends Table with SyncColumns {
  TextColumn get kind => text()();
  TextColumn get number => text()();
  TextColumn get status => text()();
  DateTimeColumn get issueDate => dateTime()();
  DateTimeColumn get dueDate => dateTime()();
  TextColumn get currencyCode => text().withLength(min: 3, max: 3)();
  TextColumn get linesJson => text()();
  TextColumn get clientId => text().nullable()();
  TextColumn get clientName => text().withDefault(const Constant(''))();
  TextColumn get clientAddress => text().withDefault(const Constant(''))();
  TextColumn get clientVatNumber => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get depositPercent => integer().withDefault(const Constant(0))();
  IntColumn get discountBasisPoints =>
      integer().withDefault(const Constant(0))();
  IntColumn get withholdingBasisPoints =>
      integer().withDefault(const Constant(0))();
  BoolColumn get pricesIncludeTax =>
      boolean().withDefault(const Constant(false))();
  TextColumn get sourceEstimateId => text().nullable()();
  DateTimeColumn get paidAt => dateTime().nullable()();
  TextColumn get paymentsJson => text().withDefault(const Constant(''))();
  IntColumn get repeatMonths => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextRepeatOn => dateTime().nullable()();
  TextColumn get reference => text().withDefault(const Constant(''))();
  BlobColumn get acceptedSignaturePng => blob().nullable()();
  TextColumn get acceptedBy => text().withDefault(const Constant(''))();
  DateTimeColumn get acceptedAt => dateTime().nullable()();
}

/// Money spent. The receipt photo is stored on the row (already made
/// small), so a backup of the database carries it too.
@DataClassName('ExpenseRow')
@TableIndex(name: 'expenses_spent_on', columns: {#spentOn})
class Expenses extends Table with SyncColumns {
  DateTimeColumn get spentOn => dateTime()();
  TextColumn get category => text()();
  IntColumn get amountMinor => integer()();
  IntColumn get vatMinor => integer().withDefault(const Constant(0))();
  TextColumn get currencyCode => text().withLength(min: 3, max: 3)();
  TextColumn get supplier => text().withDefault(const Constant(''))();
  TextColumn get description => text().withDefault(const Constant(''))();
  BlobColumn get receiptJpg => blob().nullable()();
  IntColumn get distanceMilli => integer().withDefault(const Constant(0))();
}

/// Time worked. A row with no `endedAt` is the running timer.
@DataClassName('TimeEntryRow')
@TableIndex(name: 'time_entries_started_at', columns: {#startedAt})
class TimeEntries extends Table with SyncColumns {
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get clientId => text().nullable()();
  TextColumn get clientName => text().withDefault(const Constant(''))();
  TextColumn get note => text().withDefault(const Constant(''))();
  TextColumn get invoiceId => text().nullable()();
}

/// The business's own price list.
@DataClassName('SavedItemRow')
@TableIndex(name: 'saved_items_description', columns: {#description})
class SavedItems extends Table with SyncColumns {
  TextColumn get description => text().withLength(max: 200)();
  IntColumn get unitPriceMinor => integer()();
  TextColumn get unit => text().withDefault(const Constant(''))();
}

/// Last number used per kind and year: `(invoice, 2027) → 14`.
@DataClassName('DocumentCounterRow')
class DocumentCounters extends Table {
  TextColumn get kind => text()();
  IntColumn get year => integer()();
  IntColumn get lastSequence => integer()();

  @override
  Set<Column<Object>> get primaryKey => {kind, year};
}
