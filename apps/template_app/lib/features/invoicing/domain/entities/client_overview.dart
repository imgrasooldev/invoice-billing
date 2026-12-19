import 'client.dart';
import 'client_statement.dart';
import 'document.dart';

/// One client at a glance: how much work, what they owe, when last seen.
class ClientOverview {
  const new({
    required this.client,
    required this.currencyCode,
    required this.invoiceCount,
    required this.estimateCount,
    required this.openEstimateCount,
    required this.invoicedMinor,
    required this.paidMinor,
    required this.owedMinor,
    required this.overdueMinor,
    required this.lastActivity,
  });

  /// Money counts issued invoices in [currencyCode] only, as the statement
  /// does; counts take every document that is not voided.
  factory of({
    required Client client,
    required List<Document> documents,
    required DateTime today,
    required String currencyCode,
  }) {
    final statement = ClientStatement.of(
      client: client,
      documents: documents,
      today: today,
      currencyCode: currencyCode,
    );
    var invoices = 0;
    var estimates = 0;
    var openEstimates = 0;
    DateTime? last;
    for (final d in documents) {
      if (d.clientId != client.id || d.status == DocumentStatus.voided) {
        continue;
      }
      if (d.isInvoice) invoices++;
      if (d.isEstimate) {
        estimates++;
        if (d.status == DocumentStatus.draft ||
            d.status == DocumentStatus.sent) {
          openEstimates++;
        }
      }
      if (last == null || d.issueDate.isAfter(last)) last = d.issueDate;
    }
    return ClientOverview(
      client: client,
      currencyCode: currencyCode,
      invoiceCount: invoices,
      estimateCount: estimates,
      openEstimateCount: openEstimates,
      invoicedMinor: statement.invoicedMinor,
      paidMinor: statement.paidMinor,
      owedMinor: statement.owedMinor,
      overdueMinor: statement.overdueMinor,
      lastActivity: last,
    );
  }

  final Client client;
  final String currencyCode;
  final int invoiceCount;
  final int estimateCount;
  final int openEstimateCount;
  final int invoicedMinor;
  final int paidMinor;
  final int owedMinor;
  final int overdueMinor;

  /// Issue date of the client's latest estimate or invoice.
  final DateTime? lastActivity;

  bool get owes => owedMinor > 0;
  bool get isOverdue => overdueMinor > 0;
  bool get hasWork => invoiceCount + estimateCount > 0;
}
