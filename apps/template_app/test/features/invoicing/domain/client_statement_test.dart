import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/invoicing/domain/entities/client.dart';
import 'package:template_app/features/invoicing/domain/entities/client_overview.dart';
import 'package:template_app/features/invoicing/domain/entities/client_statement.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';
import 'package:template_app/features/invoicing/domain/entities/payment.dart';

void main() {
  const sophie = Client(id: 'c1', name: 'Sophie Byrne');
  final today = DateTime.utc(2027, 4);

  Document invoice(
    String number,
    DateTime issued, {
    DocumentStatus status = DocumentStatus.sent,
    DocumentKind kind = DocumentKind.invoice,
    String clientId = 'c1',
    List<Payment> payments = const [],
  }) => Document(
    id: number,
    kind: kind,
    number: number,
    status: status,
    issueDate: issued,
    dueDate: issued.add(const Duration(days: 14)),
    currencyCode: 'EUR',
    clientId: clientId,
    clientName: 'Sophie Byrne',
    lines: const [
      LineItem(
        description: 'Work',
        quantityMilli: 1000,
        unitPriceMinor: 10000,
        taxRateBasisPoints: 0,
      ),
    ],
    payments: payments,
    paidAt: status == DocumentStatus.paid ? issued : null,
    createdAt: issued,
    updatedAt: issued,
  );

  test('owed, paid and overdue across the client’s invoices', () {
    final statement = ClientStatement.of(
      client: sophie,
      today: today,
      currencyCode: 'EUR',
      documents: [
        invoice('INV-3', DateTime.utc(2027, 3, 25)), // not due yet
        invoice(
          'INV-2',
          DateTime.utc(2027, 2),
          payments: [Payment(id: 'p', amountMinor: 4000, receivedOn: today)],
        ), // overdue, part paid
        invoice('INV-1', DateTime.utc(2027), status: DocumentStatus.paid),
        invoice('INV-0', DateTime.utc(2027), status: DocumentStatus.draft),
        invoice('INV-X', DateTime.utc(2027), status: DocumentStatus.voided),
        invoice('EST-1', DateTime.utc(2027), kind: DocumentKind.estimate),
        invoice('INV-9', DateTime.utc(2027), clientId: 'other'),
      ],
    );

    expect(statement.lines.map((l) => l.invoice.number), [
      'INV-1',
      'INV-2',
      'INV-3',
    ]);
    expect(statement.invoicedMinor, 30000);
    expect(statement.paidMinor, 14000);
    expect(statement.owedMinor, 16000);
    expect(statement.overdueMinor, 6000);
    expect(statement.lines[1].isOverdue, isTrue);
  });

  test('overview counts work, open estimates and the latest date', () {
    final overview = ClientOverview.of(
      client: sophie,
      today: today,
      currencyCode: 'EUR',
      documents: [
        invoice('INV-2', DateTime.utc(2027, 2)), // overdue
        invoice('INV-1', DateTime.utc(2027), status: DocumentStatus.paid),
        invoice('INV-X', DateTime.utc(2027, 3), status: DocumentStatus.voided),
        invoice('EST-1', DateTime.utc(2027, 3, 2), kind: DocumentKind.estimate),
        invoice(
          'EST-2',
          DateTime.utc(2027),
          kind: DocumentKind.estimate,
          status: DocumentStatus.accepted,
        ),
        invoice('INV-9', DateTime.utc(2027, 3, 30), clientId: 'other'),
      ],
    );

    expect(overview.invoiceCount, 2);
    expect(overview.estimateCount, 2);
    expect(overview.openEstimateCount, 1);
    expect(overview.owedMinor, 10000);
    expect(overview.isOverdue, isTrue);
    expect(overview.lastActivity, DateTime.utc(2027, 3, 2));
  });

  test('a client without work owes nothing and has no date', () {
    final overview = ClientOverview.of(
      client: sophie,
      today: today,
      currencyCode: 'EUR',
      documents: const [],
    );

    expect(overview.hasWork, isFalse);
    expect(overview.owes, isFalse);
    expect(overview.lastActivity, isNull);
  });
}
