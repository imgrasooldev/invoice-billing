import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:template_app/features/invoicing/data/invoice_reminders.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';

void main() {
  late FakeNotifier notifier;
  late InvoiceReminders reminders;
  final now = DateTime(2027, 3, 10, 12);

  Document invoice(
    String id, {
    required DateTime due,
    DocumentStatus status = DocumentStatus.sent,
    int repeatMonths = 0,
    DateTime? nextRepeatOn,
  }) => Document(
    id: id,
    kind: DocumentKind.invoice,
    number: 'INV-$id',
    status: status,
    issueDate: DateTime.utc(2027, 3),
    dueDate: due,
    currencyCode: 'EUR',
    clientName: 'Sophie',
    lines: const [
      LineItem(
        description: 'Work',
        quantityMilli: 1000,
        unitPriceMinor: 10000,
        taxRateBasisPoints: 0,
      ),
    ],
    repeatMonths: repeatMonths,
    nextRepeatOn: nextRepeatOn,
    createdAt: DateTime.utc(2027, 3),
    updatedAt: DateTime.utc(2027, 3),
  );

  setUp(() {
    notifier = FakeNotifier();
    reminders = InvoiceReminders(notifier, InMemoryPreferencesStore());
  });

  test('off by default: nothing is scheduled', () async {
    await reminders.sync([
      invoice('1', due: DateTime.utc(2027, 3, 20)),
    ], now: now);
    expect(notifier.scheduled, isEmpty);
  });

  test('the morning after the due date, and repeat days', () async {
    await reminders.setEnabled(enabled: true);
    await reminders.sync([
      invoice('1', due: DateTime.utc(2027, 3, 20)),
      invoice('2', due: DateTime.utc(2027, 3, 5)), // already past
      invoice('3', due: DateTime.utc(2027, 3, 25), status: DocumentStatus.paid),
      invoice(
        '4',
        due: DateTime.utc(2027, 2),
        status: DocumentStatus.paid,
        repeatMonths: 1,
        nextRepeatOn: DateTime.utc(2027, 4),
      ),
    ], now: now);

    expect(notifier.scheduled.values.toSet(), {
      DateTime(2027, 3, 21, 9),
      DateTime(2027, 4, 1, 9),
    });
  });

  test('paid invoices lose their reminder; turning off clears all', () async {
    await reminders.setEnabled(enabled: true);
    final open = invoice('1', due: DateTime.utc(2027, 3, 20));
    await reminders.sync([open], now: now);
    expect(notifier.scheduled, hasLength(1));

    await reminders.sync([
      invoice('1', due: DateTime.utc(2027, 3, 20), status: DocumentStatus.paid),
    ], now: now);
    expect(notifier.scheduled, isEmpty);

    await reminders.sync([open], now: now);
    await reminders.setEnabled(enabled: false);
    await reminders.sync([open], now: now);
    expect(notifier.scheduled, isEmpty);
  });

  test('no permission: stays off', () async {
    notifier.permission = false;
    expect(await reminders.setEnabled(enabled: true), isFalse);
    expect(await reminders.isEnabled(), isFalse);
  });
}
