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

  late AppDatabase db;
  late LocalClientRepository clients;
  final now = DateTime.utc(2026, 12, 4);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    clients = LocalClientRepository(
      local: InvoicingLocalSource(db),
      ids: SequentialIdGenerator(prefix: 'client'),
      clock: FixedClock(now),
    );
  });

  tearDown(() => db.close());

  test('a backup restores the exact data on a fresh device', () async {
    await clients.saveClient(const ClientDraft(name: 'Keep me'));
    final file = await DatabaseBackup(db).exportJson(now: now);

    final newPhone = AppDatabase(NativeDatabase.memory());
    addTearDown(newPhone.close);
    final result = await DatabaseBackup(newPhone).restoreJson(file);

    expect(result.valueOrNull?.rows, 1);
    final restored = await newPhone.select(newPhone.clients).get();
    expect(restored.single.name, 'Keep me');
  });

  test('restore replaces what was there', () async {
    final file = await DatabaseBackup(db).exportJson(now: now); // empty
    await clients.saveClient(const ClientDraft(name: 'Newer'));

    await DatabaseBackup(db).restoreJson(file);

    expect(await db.select(db.clients).get(), isEmpty);
  });

  test('rejects files that are not backups', () async {
    final result = await DatabaseBackup(db).restoreJson('{"hello": 1}');
    expect(result.failureOrNull, isA<ValidationFailure>());
  });
}
