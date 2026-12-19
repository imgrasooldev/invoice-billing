import 'package:intl/intl.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart' show Locale;

import '../../../l10n/l10n.dart';
import '../domain/entities/document.dart';
import '../invoicing_routes.dart';
import '../presentation/format/amounts.dart';

/// Device notifications, no server: the morning after an invoice falls
/// due, and the day a repeating invoice's next copy is made.
///
/// Off until the user turns it on in Settings (that asks for permission).
/// [sync] is called whenever the documents change and replaces what was
/// scheduled before.
class InvoiceReminders {
  new(this._notifier, this._prefs);

  final Notifier _notifier;
  final PreferencesStore _prefs;

  static const _enabledKey = 'reminders.enabled';
  static const _idsKey = 'reminders.ids';

  /// iOS keeps at most 64 pending notifications per app.
  static const maxScheduled = 60;

  /// Reminders show at this local hour.
  static const hour = 9;

  Future<bool> isEnabled() async => await _prefs.getBool(_enabledKey) ?? false;

  /// Turning on asks for permission; returns whether reminders are on.
  Future<bool> setEnabled({required bool enabled}) async {
    final on = enabled && await _notifier.requestPermission();
    await _prefs.setBool(_enabledKey, value: on);
    return on;
  }

  Future<void> sync(List<Document> documents, {required DateTime now}) async {
    final wanted = <_Reminder>[];
    if (await isEnabled() && await _notifier.hasPermission()) {
      final l10n = lookupAppLocalizations(_locale());
      for (final d in documents) {
        if (d.isOutstanding) {
          final at = _morningAfter(d.dueDate);
          if (at.isAfter(now)) {
            wanted.add(
              _Reminder(
                id: _id(d.id, 0),
                at: at,
                title: l10n.reminderOverdueTitle(d.number),
                body: l10n.reminderOverdueBody(
                  d.clientName,
                  Amounts.money(d.balanceMinor, d.currencyCode),
                ),
                payload: InvoicingRoutes.view(d.id),
              ),
            );
          }
        }
        if (d.repeats && d.status != DocumentStatus.voided) {
          final at = _morningOf(d.nextRepeatOn!);
          if (at.isAfter(now)) {
            wanted.add(
              _Reminder(
                id: _id(d.id, 1),
                at: at,
                title: l10n.reminderRepeatTitle(d.clientName),
                body: l10n.reminderRepeatBody,
                payload: InvoicingRoutes.home,
              ),
            );
          }
        }
      }
      wanted.sort((a, b) => a.at.compareTo(b.at));
    }
    final keep = wanted.take(maxScheduled).toList();

    final before = (await _prefs.getString(_idsKey) ?? '')
        .split(',')
        .where((s) => s.isNotEmpty)
        .map(int.parse)
        .toSet();
    final ids = {for (final r in keep) r.id};
    for (final id in before.difference(ids)) {
      await _notifier.cancel(id);
    }
    for (final r in keep) {
      await _notifier.schedule(
        id: r.id,
        at: r.at,
        title: r.title,
        body: r.body,
        payload: r.payload,
      );
    }
    await _prefs.setString(_idsKey, ids.join(','));
  }

  /// Dates are stored as UTC midnight of the user's calendar day.
  static DateTime _morningOf(DateTime day) =>
      DateTime(day.year, day.month, day.day, hour);

  static DateTime _morningAfter(DateTime day) =>
      DateTime(day.year, day.month, day.day + 1, hour);

  static Locale _locale() {
    final tag = Intl.defaultLocale ?? 'en';
    final code = tag.split(RegExp('[-_]')).first;
    final supported = AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == code,
    );
    return Locale(supported ? code : 'en');
  }

  /// A stable notification id from a document id (FNV-1a, 30 bits), with
  /// the reminder type in the lowest bit.
  static int _id(String documentId, int type) {
    var hash = 0x811c9dc5;
    for (final unit in documentId.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0x3fffffff;
    }
    return (hash << 1 | type) & 0x7fffffff;
  }
}

class _Reminder {
  const new({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
    required this.payload,
  });

  final int id;
  final DateTime at;
  final String title;
  final String body;
  final String payload;
}
