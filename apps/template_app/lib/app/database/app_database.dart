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
  tables: [BusinessProfiles, Clients, Documents, SavedItems, DocumentCounters],
)
class AppDatabase extends _$AppDatabase {
  new(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      // 2: invoices can be paid in parts.
      // Checked first: early test builds already had the column.
      if (from < 2 && !await _hasColumn('documents', 'payments_json')) {
        await migrator.addColumn(documents, documents.paymentsJson);
      }
    },
    beforeOpen: (details) async {
      await createSyncTables(this);
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<bool> _hasColumn(String table, String column) async {
    final rows = await customSelect('PRAGMA table_info($table)').get();
    return rows.any((row) => row.read<String>('name') == column);
  }
}
