import 'client.dart';
import 'document.dart';

/// One invoice on a statement.
class StatementLine {
  const new({required this.invoice, required this.isOverdue});

  final Document invoice;
  final bool isOverdue;
}

/// Everything a client has been invoiced, what they paid and what they
/// still owe: the page a business sends at month end.
class ClientStatement {
  const new({
    required this.client,
    required this.date,
    required this.currencyCode,
    required this.lines,
    required this.invoicedMinor,
    required this.paidMinor,
    required this.owedMinor,
    required this.overdueMinor,
  });

  /// Issued invoices to [client] in [currencyCode], oldest first. Drafts
  /// and voided invoices are left out. With [onlyOpen], paid ones too.
  factory of({
    required Client client,
    required List<Document> documents,
    required DateTime today,
    required String currencyCode,
    bool onlyOpen = false,
  }) {
    final lines = <StatementLine>[];
    var invoiced = 0;
    var paid = 0;
    var owed = 0;
    var overdue = 0;
    final invoices =
        documents
            .where(
              (d) =>
                  d.isInvoice &&
                  d.clientId == client.id &&
                  d.currencyCode == currencyCode &&
                  (d.status == DocumentStatus.sent ||
                      d.status == DocumentStatus.paid) &&
                  (!onlyOpen || d.status == DocumentStatus.sent),
            )
            .toList()
          ..sort((a, b) => a.issueDate.compareTo(b.issueDate));
    for (final d in invoices) {
      final late = d.isOverdue(today);
      lines.add(StatementLine(invoice: d, isOverdue: late));
      invoiced += d.totals.totalMinor;
      paid += d.paidMinor;
      if (d.isOutstanding) owed += d.balanceMinor;
      if (late) overdue += d.balanceMinor;
    }
    return ClientStatement(
      client: client,
      date: today,
      currencyCode: currencyCode,
      lines: lines,
      invoicedMinor: invoiced,
      paidMinor: paid,
      owedMinor: owed,
      overdueMinor: overdue,
    );
  }

  final Client client;
  final DateTime date;
  final String currencyCode;
  final List<StatementLine> lines;
  final int invoicedMinor;
  final int paidMinor;
  final int owedMinor;
  final int overdueMinor;

  bool get isEmpty => lines.isEmpty;
}
