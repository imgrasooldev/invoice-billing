import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/app/database/app_database.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test(
    'v1 → latest opens even when the payments column already exists',
    () async {
      final dir = await Directory.systemTemp.createTemp('tb_migration');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/app.sqlite');

      // An early test build: today's tables, but stamped as version 1.
      final early = AppDatabase(NativeDatabase(file));
      await early.customSelect('SELECT 1').get();
      await early.customStatement('PRAGMA user_version = 1');
      await early.close();

      final upgraded = AppDatabase(NativeDatabase(file));
      addTearDown(upgraded.close);
      final rows = await upgraded.select(upgraded.documents).get();
      expect(rows, isEmpty);
      final version = await upgraded
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(version.read<int>('user_version'), upgraded.schemaVersion);
    },
  );

  test('v1 → latest adds the columns a real v1 database lacks', () async {
    final dir = await Directory.systemTemp.createTemp('tb_migration');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/app.sqlite');

    final v1 = AppDatabase(NativeDatabase(file));
    await v1.customSelect('SELECT 1').get();
    for (final (table, column) in [
      ('documents', 'payments_json'),
      ('documents', 'repeat_months'),
      ('documents', 'next_repeat_on'),
      ('business_profiles', 'invoice_notes'),
      ('business_profiles', 'estimate_notes'),
      ('business_profiles', 'layout'),
      ('business_profiles', 'accent_argb'),
      ('business_profiles', 'invoice_prefix'),
      ('business_profiles', 'estimate_prefix'),
      ('business_profiles', 'credit_note_prefix'),
      ('business_profiles', 'paper_size'),
      ('documents', 'reference'),
      ('business_profiles', 'iban'),
      ('business_profiles', 'bic'),
      ('business_profiles', 'vat_exemption_note'),
      ('documents', 'accepted_signature_png'),
      ('documents', 'accepted_by'),
      ('documents', 'accepted_at'),
      ('business_profiles', 'withholding_basis_points'),
      ('documents', 'withholding_basis_points'),
      ('business_profiles', 'prices_include_tax'),
      ('documents', 'prices_include_tax'),
      ('business_profiles', 'mileage_rate_minor'),
    ]) {
      await v1.customStatement('ALTER TABLE $table DROP COLUMN $column');
    }
    await v1.customStatement('DROP TABLE expenses');
    await v1.customStatement('DROP TABLE time_entries');
    await v1.customStatement('PRAGMA user_version = 1');
    await v1.close();

    final upgraded = AppDatabase(NativeDatabase(file));
    addTearDown(upgraded.close);
    expect(await upgraded.select(upgraded.documents).get(), isEmpty);
    expect(await upgraded.select(upgraded.businessProfiles).get(), isEmpty);
    expect(await upgraded.select(upgraded.expenses).get(), isEmpty);
  });
}
