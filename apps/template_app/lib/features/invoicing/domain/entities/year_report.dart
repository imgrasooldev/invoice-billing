import 'package:equatable/equatable.dart';

import 'document.dart';
import 'expense.dart';

/// What one client brought in during the year.
class ClientTotal extends Equatable {
  const new({required this.name, required this.totalMinor});

  final String name;
  final int totalMinor;

  @override
  List<Object?> get props => [name, totalMinor];
}

/// One calendar year of business, in the business currency. Voided
/// documents never count; documents in another currency are left out.
class YearReport extends Equatable {
  const new({
    required this.year,
    required this.invoicedMinor,
    required this.paidMinor,
    required this.outstandingMinor,
    required this.vatMinor,
    required this.paidByMonth,
    required this.topClients,
    required this.estimatesSent,
    required this.estimatesWon,
    this.expensesMinor = 0,
    this.expenseVatMinor = 0,
  });

  factory of(
    List<Document> documents, {
    required int year,
    required String currency,
    List<Expense> expenses = const [],
    bool reclaimsVat = true,
  }) {
    var invoiced = 0;
    var paid = 0;
    var outstanding = 0;
    var vat = 0;
    var sent = 0;
    var won = 0;
    final byMonth = List.filled(12, 0);
    final byClient = <String, int>{};

    for (final d in documents) {
      if (d.currencyCode != currency || d.status == DocumentStatus.voided) {
        continue;
      }
      // Billed amount: withheld income tax is still the business's income.
      final total = d.totals.grossMinor;
      if (d.isCreditNote) {
        // An issued credit note takes its amount off what was invoiced.
        if (d.issueDate.year == year && d.status == DocumentStatus.sent) {
          invoiced -= total;
          vat -= d.totals.taxMinor;
          byClient.update(
            d.clientName,
            (sum) => sum - total,
            ifAbsent: () => -total,
          );
        }
        continue;
      }
      if (d.isEstimate) {
        if (d.issueDate.year == year && d.status != DocumentStatus.draft) {
          sent++;
          if (d.status == DocumentStatus.accepted) won++;
        }
        continue;
      }
      if (d.isOutstanding) outstanding += d.balanceMinor;
      if (d.issueDate.year == year && d.status != DocumentStatus.draft) {
        invoiced += total;
        vat += d.totals.taxMinor;
        byClient.update(
          d.clientName,
          (sum) => sum + total,
          ifAbsent: () => total,
        );
      }
      if (d.status == DocumentStatus.voided) continue;
      for (final p in d.receipts.where((p) => p.method.isMoney)) {
        if (p.receivedOn.year == year) {
          paid += p.amountMinor;
          byMonth[p.receivedOn.month - 1] += p.amountMinor;
        }
      }
    }

    final clients = [
      for (final e in byClient.entries)
        ClientTotal(name: e.key, totalMinor: e.value),
    ]..sort((a, b) => b.totalMinor.compareTo(a.totalMinor));

    var spent = 0;
    var spentVat = 0;
    for (final e in expenses) {
      if (e.currencyCode != currency || e.spentOn.year != year) continue;
      // A business that charges VAT gets the VAT on its costs back.
      spent += reclaimsVat ? e.netMinor : e.amountMinor;
      if (reclaimsVat) spentVat += e.vatMinor;
    }

    return YearReport(
      expensesMinor: spent,
      expenseVatMinor: spentVat,
      year: year,
      invoicedMinor: invoiced,
      paidMinor: paid,
      outstandingMinor: outstanding,
      vatMinor: vat,
      paidByMonth: byMonth,
      topClients: clients.take(topClientCount).toList(),
      estimatesSent: sent,
      estimatesWon: won,
    );
  }

  static const topClientCount = 5;

  final int year;

  /// Invoices issued this year (sent, paid), VAT included.
  final int invoicedMinor;

  /// Money received this year, by payment date.
  final int paidMinor;

  /// Everything still owed, whatever year it was issued.
  final int outstandingMinor;

  /// VAT on this year's invoices: what the VAT return will ask about.
  final int vatMinor;

  /// This year's costs: before VAT when the VAT is reclaimed, else as paid.
  final int expensesMinor;

  /// VAT paid on this year's costs that the VAT return gets back.
  final int expenseVatMinor;

  /// Invoiced without VAT, less costs: profit before income tax.
  int get profitMinor => invoicedMinor - vatMinor - expensesMinor;

  /// VAT charged less VAT paid on costs: what the VAT return comes to.
  int get vatDueMinor => vatMinor - expenseVatMinor;

  /// Twelve entries, January first.
  final List<int> paidByMonth;
  final List<ClientTotal> topClients;
  final int estimatesSent;
  final int estimatesWon;

  /// Share of sent estimates that were accepted, 0–100; null with none sent.
  int? get winRatePercent =>
      estimatesSent == 0 ? null : (estimatesWon * 100 / estimatesSent).round();

  @override
  List<Object?> get props => [
    year,
    invoicedMinor,
    paidMinor,
    outstandingMinor,
    vatMinor,
    paidByMonth,
    topClients,
    estimatesSent,
    estimatesWon,
    expensesMinor,
    expenseVatMinor,
  ];
}
