import 'package:flutter_test/flutter_test.dart';
import 'package:kit_app/kit_app.dart';
import 'package:kit_core/kit_core.dart';
import 'package:template_app/app/app_modules.dart';

void main() {
  List<String> active(DataMode mode) => [
    for (final module in resolveModules(appModules, mode)) module.name,
  ];

  // Tests run without APP_ENV, like a development build, so the developer
  // menu is in; `APP_ENV=production` builds leave it out.
  test('offline: no sign-in, backup instead', () {
    expect(active(DataMode.offline), [
      'invoicing',
      'clients',
      'expenses',
      'reports',
      'settings',
      'backup',
      'app_lock',
      'review',
      'play_update',
      'about',
      'debug',
    ]);
  });

  test('online and hybrid: no file backup', () {
    for (final mode in [DataMode.online, DataMode.hybrid]) {
      expect(active(mode), [
        'invoicing',
        'clients',
        'expenses',
        'reports',
        'settings',
        'app_lock',
        'review',
        'play_update',
        'about',
        'debug',
      ]);
    }
  });
}
