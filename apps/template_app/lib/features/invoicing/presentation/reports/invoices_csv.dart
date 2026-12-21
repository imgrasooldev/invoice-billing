import 'package:intl/intl.dart';

import '../../domain/entities/document.dart';

/// The year's invoices as CSV, for an accountant or a spreadsheet.
///
/// Amounts are plain decimals with a dot (`1234.50`), dates ISO 8601, so
/// every spreadsheet app reads them the same way whatever its language.
abstract final class InvoicesCsv {
  static const header = [
    'Number',
    'Issue date',
    'Due date',
    'Client',
    'Client VAT number',
    'Net',
    'VAT',
    'Withheld tax',
    'Total',
    'Currency',
    'Status',
    'Paid date',
  ];

  static String build(List<Document> documents, {required int year}) {
    final iso = DateFormat('yyyy-MM-dd');
    final invoices =
        documents
            .where(
              (d) =>
                  !d.isEstimate &&
                  d.issueDate.year == year &&
                  d.status != DocumentStatus.draft,
            )
            .toList()
          ..sort((a, b) => a.number.compareTo(b.number));
    final rows = [
      header,
      for (final d in invoices)
        [
          d.number,
          iso.format(d.issueDate),
          iso.format(d.dueDate),
          d.clientName,
          d.clientVatNumber,
          // Credit notes as negative amounts, so columns sum correctly.
          decimal(d.totals.netMinor * (d.isCreditNote ? -1 : 1)),
          decimal(d.totals.taxMinor * (d.isCreditNote ? -1 : 1)),
          decimal(d.totals.withholdingMinor * (d.isCreditNote ? -1 : 1)),
          decimal(d.totals.totalMinor * (d.isCreditNote ? -1 : 1)),
          d.currencyCode,
          d.status.name,
          if (d.paidAt case final paid?) iso.format(paid.toLocal()) else '',
        ],
    ];
    // CRLF line ends, as RFC 4180 asks.
    return '${rows.map((r) => r.map(cell).join(',')).join('\r\n')}\r\n';
  }

  /// `123456` → `1234.56`.
  static String decimal(int minor) {
    final sign = minor < 0 ? '-' : '';
    final abs = minor.abs();
    return '$sign${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
  }

  /// Quotes a cell when needed. A leading `=`, `+`, `-` or `@` is escaped
  /// so a client name can never run as a spreadsheet formula.
  static String cell(String value) {
    var v = value;
    if (v.isNotEmpty && '=+-@'.contains(v[0]) && double.tryParse(v) == null) {
      v = "'$v";
    }
    final needsQuotes =
        v.contains(',') ||
        v.contains('"') ||
        v.contains('\n') ||
        v.contains('\r');
    return needsQuotes ? '"${v.replaceAll('"', '""')}"' : v;
  }
}
