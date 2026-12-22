import 'package:intl/intl.dart';

import '../../domain/entities/expense.dart';
import 'invoices_csv.dart';

/// The year's expenses as CSV, beside the invoices export: same plain
/// decimals and ISO dates, so an accountant can read both the same way.
abstract final class ExpensesCsv {
  static const header = [
    'Date',
    'Paid to',
    'Description',
    'Category',
    'Net',
    'VAT',
    'Total',
    'Currency',
    'Distance',
    'Receipt photo',
  ];

  static String build(List<Expense> expenses, {required int year}) {
    final iso = DateFormat('yyyy-MM-dd');
    final rows = [
      header,
      for (final e
          in expenses.where((e) => e.spentOn.year == year).toList()
            ..sort((a, b) => a.spentOn.compareTo(b.spentOn)))
        [
          iso.format(e.spentOn),
          e.supplier,
          e.description,
          e.category.name,
          InvoicesCsv.decimal(e.netMinor),
          InvoicesCsv.decimal(e.vatMinor),
          InvoicesCsv.decimal(e.amountMinor),
          e.currencyCode,
          if (e.distanceMilli > 0) (e.distanceMilli / 1000).toString() else '',
          if (e.hasReceipt) 'yes' else 'no',
        ],
    ];
    return '${rows.map((r) => r.map(InvoicesCsv.cell).join(',')).join('\r\n')}'
        '\r\n';
  }
}
