import 'package:drift/drift.dart';
import 'package:kit_data/kit_data.dart';

import '../../features/invoicing/data/local/invoicing_tables.dart';

part 'app_database.g.dart';

/// The app's single SQLite database.
///
/// Every feature that stores data adds its table to the list below. To change
/// the schema: bump [schemaVersion], add a step in `onUpgrade`, run
/// `dart run build_runner build`, and add a migration test
/// (see `docs/database.md`).
@DriftDatabase(
  tables: [
    BusinessProfiles,
    Clients,
    Documents,
    SavedItems,
    DocumentCounters,
    Expenses,
    TimeEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  new(super.e);

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      // 2: invoices can be paid in parts.
      // Checked first: early test builds already had the column.
      if (from < 2 && !await _hasColumn('documents', 'payments_json')) {
        await migrator.addColumn(documents, documents.paymentsJson);
      }
      // 3: default notes and the document look.
      if (from < 3) {
        final p = businessProfiles;
        for (final column in [
          p.invoiceNotes,
          p.estimateNotes,
          p.layout,
          p.accentArgb,
        ]) {
          if (!await _hasColumn(p.actualTableName, column.name)) {
            await migrator.addColumn(p, column);
          }
        }
      }
      // 4: recurring invoices.
      if (from < 4) {
        final d = documents;
        for (final column in [d.repeatMonths, d.nextRepeatOn]) {
          if (!await _hasColumn(d.actualTableName, column.name)) {
            await migrator.addColumn(d, column);
          }
        }
      }
      // 5: number prefixes, paper size, client reference.
      if (from < 5) {
        final p = businessProfiles;
        final d = documents;
        for (final (table, column)
            in <(TableInfo<Table, dynamic>, GeneratedColumn<Object>)>[
              (p, p.invoicePrefix),
              (p, p.estimatePrefix),
              (p, p.creditNotePrefix),
              (p, p.paperSize),
              (d, d.reference),
            ]) {
          if (!await _hasColumn(table.actualTableName, column.name)) {
            await migrator.addColumn(table, column);
          }
        }
      }
      // 6: SEPA QR bank account, no-VAT note, client signature on estimates.
      if (from < 6) {
        final p = businessProfiles;
        final d = documents;
        for (final (table, column)
            in <(TableInfo<Table, dynamic>, GeneratedColumn<Object>)>[
              (p, p.iban),
              (p, p.bic),
              (p, p.vatExemptionNote),
              (d, d.acceptedSignaturePng),
              (d, d.acceptedBy),
              (d, d.acceptedAt),
            ]) {
          if (!await _hasColumn(table.actualTableName, column.name)) {
            await migrator.addColumn(table, column);
          }
        }
      }
      // 7: withheld income tax (IRPF), per document and the usual rate.
      if (from < 7) {
        final p = businessProfiles;
        final d = documents;
        for (final (table, column)
            in <(TableInfo<Table, dynamic>, GeneratedColumn<Object>)>[
              (p, p.withholdingBasisPoints),
              (d, d.withholdingBasisPoints),
            ]) {
          if (!await _hasColumn(table.actualTableName, column.name)) {
            await migrator.addColumn(table, column);
          }
        }
      }
      // 8: prices that include VAT, per document and as the usual way.
      if (from < 8) {
        final p = businessProfiles;
        final d = documents;
        for (final (table, column)
            in <(TableInfo<Table, dynamic>, GeneratedColumn<Object>)>[
              (p, p.pricesIncludeTax),
              (d, d.pricesIncludeTax),
            ]) {
          if (!await _hasColumn(table.actualTableName, column.name)) {
            await migrator.addColumn(table, column);
          }
        }
      }
      // 9: expenses with receipt photos.
      if (from < 9) {
        if (!await _hasTable(expenses.actualTableName)) {
          await migrator.createTable(expenses);
          await migrator.createIndex(expensesSpentOn);
        }
      }
      // 10: mileage (trip distance, the usual rate per km).
      if (from < 10) {
        for (final (table, column)
            in <(TableInfo<Table, dynamic>, GeneratedColumn<Object>)>[
              (businessProfiles, businessProfiles.mileageRateMinor),
              (expenses, expenses.distanceMilli),
            ]) {
          if (!await _hasColumn(table.actualTableName, column.name)) {
            await migrator.addColumn(table, column);
          }
        }
      }
      // 11: time tracking.
      if (from < 11) {
        if (!await _hasTable(timeEntries.actualTableName)) {
          await migrator.createTable(timeEntries);
          await migrator.createIndex(timeEntriesStartedAt);
        }
      }
    },
    beforeOpen: (details) async {
      await createSyncTables(this);
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<bool> _hasTable(String table) async {
    final rows = await customSelect(
      "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
      variables: [Variable.withString(table)],
    ).get();
    return rows.isNotEmpty;
  }

  Future<bool> _hasColumn(String table, String column) async {
    final rows = await customSelect('PRAGMA table_info($table)').get();
    return rows.any((row) => row.read<String>('name') == column);
  }
}
