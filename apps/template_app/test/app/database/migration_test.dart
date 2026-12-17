import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/app/database/app_database.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('v1 → v2 opens even when the payments column already exists', () async {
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
    expect(version.read<int>('user_version'), 2);
  });
}
