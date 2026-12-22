import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/expense.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';
import 'package:template_app/features/invoicing/domain/entities/year_report.dart';
import 'package:template_app/features/invoicing/presentation/reports/invoices_csv.dart';

Document doc(
  String number, {
  DocumentKind kind = DocumentKind.invoice,
  DocumentStatus status = DocumentStatus.sent,
  int priceMinor = 10000,
  String client = 'Sophie Laurent',
  String currency = 'EUR',
  DateTime? issued,
  DateTime? paidAt,
}) => Document(
  id: number,
  kind: kind,
  number: number,
  status: status,
  issueDate: issued ?? DateTime.utc(2027, 3),
  dueDate: DateTime.utc(2027, 3, 15),
  currencyCode: currency,
  lines: [
    LineItem(
      description: 'Work',
      quantityMilli: 1000,
      unitPriceMinor: priceMinor,
      taxRateBasisPoints: 2300,
    ),
  ],
  clientName: client,
  paidAt: paidAt,
  createdAt: DateTime.utc(2027),
  updatedAt: DateTime.utc(2027),
);

void main() {
  test('year report: money in, owed, VAT and best clients', () {
    final report = YearReport.of(
      [
        doc(
          'INV-1',
          status: DocumentStatus.paid,
          paidAt: DateTime(2027, 3, 20),
        ),
        doc('INV-2', client: 'Café Lumière', priceMinor: 20000),
        doc('INV-3', status: DocumentStatus.voided),
        doc('INV-4', status: DocumentStatus.draft),
        doc('INV-5', currency: 'GBP'),
        doc('INV-6', issued: DateTime.utc(2026, 12)),
        doc(
          'EST-1',
          kind: DocumentKind.estimate,
          status: DocumentStatus.accepted,
        ),
        doc('EST-2', kind: DocumentKind.estimate),
      ],
      year: 2027,
      currency: 'EUR',
    );

    expect(report.invoicedMinor, 12300 + 24600);
    expect(report.vatMinor, 2300 + 4600);
    expect(report.paidMinor, 12300);
    expect(report.paidByMonth[2], 12300);
    // INV-2 and last year's INV-6 are both still owed.
    expect(report.outstandingMinor, 24600 + 12300);
    expect(report.topClients.first.name, 'Café Lumière');
    expect(report.winRatePercent, 50);
  });

  test('CSV: one row per issued invoice, safe cells', () {
    final csv = InvoicesCsv.build([
      doc('INV-2027-002', client: '=HYPERLINK("x")'),
      doc('INV-2027-001', client: 'Murphy, Sons'),
      doc('INV-2027-003', status: DocumentStatus.draft),
    ], year: 2027);

    final rows = csv.trimRight().split('\r\n');
    expect(rows, hasLength(3));
    expect(
      rows[1],
      startsWith('INV-2027-001,2027-03-01,2027-03-15,"Murphy, Sons"'),
    );
    expect(rows[1], contains(',100.00,23.00,0.00,123.00,EUR,sent,'));
    expect(rows[2], contains('''"'=HYPERLINK(""x"")"'''));
  });

  test('CSV decimals', () {
    expect(InvoicesCsv.decimal(123456), '1234.56');
    expect(InvoicesCsv.decimal(5), '0.05');
    expect(InvoicesCsv.decimal(-250), '-2.50');
  });

  test('an issued credit note comes off invoiced, VAT and the client', () {
    final report = YearReport.of(
      [
        doc('INV-1', priceMinor: 20000),
        doc('CN-1', kind: DocumentKind.creditNote, priceMinor: 5000),
        doc(
          'CN-2',
          kind: DocumentKind.creditNote,
          status: DocumentStatus.draft,
          priceMinor: 5000,
        ),
      ],
      year: 2027,
      currency: 'EUR',
    );
    expect(report.invoicedMinor, 24600 - 6150);
    expect(report.vatMinor, 4600 - 1150);
    expect(report.topClients.single.totalMinor, 24600 - 6150);

    final csv = InvoicesCsv.build([
      doc('INV-1', priceMinor: 20000),
      doc('CN-1', kind: DocumentKind.creditNote, priceMinor: 5000),
    ], year: 2027);
    expect(csv, contains('-61.50'));
  });

  group('expenses', () {
    Expense spent(int amount, int vat, {int year = 2027, String cur = 'EUR'}) =>
        Expense(
          id: '$amount-$year',
          spentOn: DateTime.utc(year, 5),
          category: ExpenseCategory.materials,
          amountMinor: amount,
          vatMinor: vat,
          currencyCode: cur,
          createdAt: DateTime.utc(2027),
          updatedAt: DateTime.utc(2027),
        );
    final costs = [
      spent(12300, 2300),
      spent(5000, 0),
      spent(9999, 0, year: 2026),
      spent(7000, 0, cur: 'GBP'),
    ];

    test('come off profit before VAT; their VAT comes off the VAT due', () {
      final report = YearReport.of(
        [doc('INV-1', priceMinor: 100000)],
        year: 2027,
        currency: 'EUR',
        expenses: costs,
      );

      expect(report.invoicedMinor, 123000);
      expect(report.expensesMinor, 15000);
      expect(report.expenseVatMinor, 2300);
      expect(report.profitMinor, 100000 - 15000);
      expect(report.vatDueMinor, 23000 - 2300);
    });

    test('without VAT registration they count as paid', () {
      final report = YearReport.of(
        const [],
        year: 2027,
        currency: 'EUR',
        expenses: costs,
        reclaimsVat: false,
      );

      expect(report.expensesMinor, 17300);
      expect(report.expenseVatMinor, 0);
      expect(report.profitMinor, -17300);
    });
  });
}
