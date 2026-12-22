import 'dart:async';
import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/expense.dart';
import '../../domain/entities/year_report.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../format/amounts.dart';
import '../share/document_share.dart';
import 'expenses_csv.dart';
import 'invoices_csv.dart';

/// The year at a glance: money in, money owed, VAT, best clients.
class ReportsPage extends StatefulWidget {
  const new({
    required this.documents,
    required this.profiles,
    required this.expenses,
    super.key,
  });

  final DocumentRepository documents;
  final BusinessProfileRepository profiles;
  final ExpenseRepository expenses;

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  int? _year;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navReports)),
      body: StreamBuilder<BusinessProfile?>(
        stream: widget.profiles.watchProfile(),
        builder: (context, profileSnap) => StreamBuilder<List<Expense>>(
          stream: widget.expenses.watchExpenses(),
          builder: (context, expenseSnap) => StreamBuilder<List<Document>>(
            stream: widget.documents.watchDocuments(),
            builder: (context, snapshot) {
              if (snapshot.hasError) return ErrorView(title: l10n.errorStorage);
              final docs = snapshot.data;
              final profile = profileSnap.data;
              final spent = expenseSnap.data;
              if (docs == null || profile == null || spent == null) {
                return const LoadingView();
              }

              final thisYear = DateTime.now().year;
              final years = {
                thisYear,
                for (final d in docs) d.issueDate.year,
                for (final e in spent) e.spentOn.year,
              }.toList()..sort((a, b) => b.compareTo(a));
              final year = _year ?? thisYear;
              final currency = profile.currencyCode;
              final report = YearReport.of(
                docs,
                year: year,
                currency: currency,
                expenses: spent,
                reclaimsVat: profile.vatRegistered,
              );
              String money(int minor) => Amounts.money(minor, currency);

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: maxContentWidth),
                  child: ListView(
                    padding: const EdgeInsets.all(Space.md),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.reportsYear('$year'),
                              style: context.text.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          if (years.length > 1)
                            DropdownButton<int>(
                              value: year,
                              underline: const SizedBox.shrink(),
                              items: [
                                for (final y in years)
                                  DropdownMenuItem(value: y, child: Text('$y')),
                              ],
                              onChanged: (y) => setState(() => _year = y),
                            ),
                        ],
                      ),
                      Space.gapMd,
                      GridView.count(
                        crossAxisCount: context.windowSize.isCompact ? 2 : 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: Space.sm,
                        crossAxisSpacing: Space.sm,
                        childAspectRatio: 1.9,
                        children: [
                          _Stat(l10n.reportsPaid, money(report.paidMinor)),
                          _Stat(
                            l10n.homeOutstanding,
                            money(report.outstandingMinor),
                          ),
                          _Stat(
                            l10n.reportsInvoiced,
                            money(report.invoicedMinor),
                          ),
                          _Stat(l10n.reportsVat, money(report.vatMinor)),
                          _Stat(
                            l10n.reportsExpenses,
                            money(report.expensesMinor),
                          ),
                          _Stat(l10n.reportsProfit, money(report.profitMinor)),
                          if (profile.vatRegistered &&
                              report.expenseVatMinor > 0)
                            _Stat(
                              l10n.reportsVatDue,
                              money(report.vatDueMinor),
                            ),
                        ],
                      ),
                      Space.gapSm,
                      Text(
                        l10n.reportsProfitHint,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                      Space.gapLg,
                      Text(
                        l10n.reportsByMonth,
                        style: context.text.titleMedium,
                      ),
                      Space.gapSm,
                      _MonthBars(values: report.paidByMonth, money: money),
                      Space.gapLg,
                      if (report.winRatePercent case final rate?) ...[
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.handshake_outlined),
                          title: Text(l10n.reportsWinRate(rate)),
                          subtitle: Text(
                            l10n.reportsWinRateDetail(
                              report.estimatesWon,
                              report.estimatesSent,
                            ),
                          ),
                        ),
                        Space.gapSm,
                      ],
                      Text(
                        l10n.reportsTopClients,
                        style: context.text.titleMedium,
                      ),
                      if (report.topClients.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: Space.md,
                          ),
                          child: Text(
                            l10n.reportsNothingYet,
                            style: context.text.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        for (final c in report.topClients)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(c.name),
                            trailing: Text(
                              money(c.totalMinor),
                              style: const TextStyle(
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ),
                      Space.gapLg,
                      AppButton.secondary(
                        label: l10n.reportsExport('$year'),
                        icon: Icons.table_view_outlined,
                        expand: true,
                        onPressed: () => unawaited(
                          DocumentShare.csv(
                            contents: InvoicesCsv.build(docs, year: year),
                            fileName: 'invoices-$year.csv',
                            subject: l10n.reportsExportSubject(
                              '$year',
                              profile.name,
                            ),
                          ),
                        ),
                      ),
                      if (spent.any((e) => e.spentOn.year == year)) ...[
                        Space.gapSm,
                        AppButton.secondary(
                          label: l10n.reportsExportExpenses('$year'),
                          icon: Icons.receipt_long_outlined,
                          expand: true,
                          onPressed: () => unawaited(
                            DocumentShare.csv(
                              contents: ExpensesCsv.build(spent, year: year),
                              fileName: 'expenses-$year.csv',
                              subject: l10n.reportsExportExpenses('$year'),
                            ),
                          ),
                        ),
                      ],
                      Space.gapSm,
                      Text(
                        l10n.reportsExportHint,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                      Space.gapXl,
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const new(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(Space.md),
    decoration: BoxDecoration(
      color: context.colors.surfaceContainerLow,
      borderRadius: Corners.lgBorder,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text.labelMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        Space.gapXs,
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            value,
            style: context.text.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    ),
  );
}

/// Twelve bars, one per month; each has its amount as its spoken label.
class _MonthBars extends StatelessWidget {
  const new({required this.values, required this.money});

  final List<int> values;
  final String Function(int minor) money;

  static const _height = 120.0;

  @override
  Widget build(BuildContext context) {
    final top = values.fold(0, math.max);
    final months = DateFormat.MMM();
    final now = DateTime.now();
    return SizedBox(
      height: _height + Space.lg,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var m = 0; m < 12; m++)
            Expanded(
              child: Semantics(
                label:
                    '${months.format(DateTime(now.year, m + 1))}: ${money(values[m])}',
                excludeSemantics: true,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: top == 0
                          ? 2
                          : math.max(2, _height * values[m] / top),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: values[m] == 0
                            ? context.colors.surfaceContainerHighest
                            : context.colors.primary,
                        borderRadius: Corners.smBorder,
                      ),
                    ),
                    Space.gapXs,
                    Text(
                      months.format(DateTime(now.year, m + 1)).substring(0, 1),
                      style: context.text.labelSmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
