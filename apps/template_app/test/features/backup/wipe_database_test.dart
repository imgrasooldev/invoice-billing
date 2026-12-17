import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:kit_data/kit_data.dart';
import 'package:template_app/app/database/app_database.dart';
import 'package:template_app/features/invoicing/data/local/invoicing_local_source.dart';
import 'package:template_app/features/invoicing/data/repositories/local_invoicing_repositories.dart';
import 'package:template_app/features/invoicing/domain/entities/client.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('wipeDatabase empties feature tables and the outbox', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final clock = FixedClock(DateTime.utc(2026, 12, 4));
    final clients = LocalClientRepository(
      local: InvoicingLocalSource(db),
      ids: SequentialIdGenerator(prefix: 'client'),
      clock: clock,
    );
    await clients.saveClient(const ClientDraft(name: 'Private'));

    await wipeDatabase(db);

    expect(await db.select(db.clients).get(), isEmpty);
    expect(await DriftOutboxStore(db).due(now: DateTime.utc(2100)), isEmpty);
  });
}
