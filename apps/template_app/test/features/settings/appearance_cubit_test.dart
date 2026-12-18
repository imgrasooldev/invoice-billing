import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/features/settings/data/appearance_repository.dart';
import 'package:template_app/features/settings/presentation/appearance_cubit.dart';

void main() {
  Future<AppearanceCubit> loaded(String? savedCode) async {
    final repository = AppearanceRepository(InMemoryPreferencesStore());
    if (savedCode != null) await repository.saveLocale(Locale(savedCode));
    final cubit = AppearanceCubit(
      repository,
      supportedLanguages: const {'en', 'de'},
    );
    addTearDown(cubit.close);
    await cubit.load();
    return cubit;
  }

  test('a saved language the app still has is used', () async {
    expect((await loaded('de')).state.locale, const Locale('de'));
  });

  test('a removed language falls back to the device language', () async {
    expect((await loaded('ur')).state.locale, isNull);
  });
}
