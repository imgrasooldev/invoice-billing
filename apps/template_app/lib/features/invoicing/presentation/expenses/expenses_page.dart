import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/expense.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../../invoicing_routes.dart';
import '../format/amounts.dart';
import 'expense_labels.dart';

/// Every expense, newest first, by month, with this year's total on top.
class ExpensesPage extends StatelessWidget {
  const new({required this.expenses, required this.profiles, super.key});

  final ExpenseRepository expenses;
  final BusinessProfileRepository profiles;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navExpenses)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(InvoicingRoutes.expenseNew)),
        icon: const Icon(Icons.add_a_photo_outlined),
        label: Text(l10n.expenseNew),
      ),
      body: StreamBuilder<BusinessProfile?>(
        stream: profiles.watchProfile(),
        builder: (context, profileSnap) => StreamBuilder<List<Expense>>(
          stream: expenses.watchExpenses(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return ErrorView(title: l10n.errorStorage);
            final all = snapshot.data;
            final profile = profileSnap.data;
            if (all == null || profile == null) return const LoadingView();
            if (all.isEmpty) {
              return EmptyView(
                icon: Icons.receipt_long_outlined,
                title: l10n.expensesEmptyTitle,
                message: l10n.expensesEmptyMessage,
              );
            }

            final currency = profile.currencyCode;
            final year = DateTime.now().year;
            final yearTotal = all
                .where(
                  (e) => e.spentOn.year == year && e.currencyCode == currency,
                )
                .fold(0, (sum, e) => sum + e.amountMinor);
            final months = DateFormat.yMMMM();
            final days = DateFormat.MMMd();
            final byMonth = <DateTime, List<Expense>>{};
            for (final e in all) {
              byMonth
                  .putIfAbsent(
                    DateTime(e.spentOn.year, e.spentOn.month),
                    () => [],
                  )
                  .add(e);
            }

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxContentWidth),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    Space.md,
                    Space.sm,
                    Space.md,
                    Space.xxl * 2,
                  ),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(Space.md),
                      decoration: BoxDecoration(
                        color: context.colors.primaryContainer,
                        borderRadius: Corners.lgBorder,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.expensesYearTotal('$year'),
                            style: context.text.labelLarge?.copyWith(
                              color: context.colors.onPrimaryContainer,
                            ),
                          ),
                          Text(
                            Amounts.money(yearTotal, currency),
                            style: context.text.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: context.colors.onPrimaryContainer,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    for (final MapEntry(key: month, value: items)
                        in byMonth.entries) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          Space.xs,
                          Space.lg,
                          Space.xs,
                          Space.sm,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                months.format(month),
                                style: context.text.titleSmall,
                              ),
                            ),
                            Text(
                              _sumText(items),
                              style: context.text.titleSmall?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Card(
                        clipBehavior: Clip.antiAlias,
                        shape: const RoundedRectangleBorder(
                          borderRadius: Corners.lgBorder,
                        ),
                        child: Column(
                          children: [
                            for (final (i, e) in items.indexed) ...[
                              if (i > 0) const Divider(height: 1),
                              ListTile(
                                leading: CircleAvatar(
                                  backgroundColor:
                                      context.colors.secondaryContainer,
                                  foregroundColor:
                                      context.colors.onSecondaryContainer,
                                  child: Icon(expenseCategoryIcon(e.category)),
                                ),
                                title: Text(
                                  e.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: Text(
                                  [
                                    days.format(e.spentOn),
                                    expenseCategoryName(l10n, e.category),
                                  ].join(' · '),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (e.hasReceipt)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: Space.xs,
                                        ),
                                        child: Icon(
                                          Icons.photo_outlined,
                                          size: 18,
                                          color:
                                              context.colors.onSurfaceVariant,
                                        ),
                                      ),
                                    Text(
                                      Amounts.money(
                                        e.amountMinor,
                                        e.currencyCode,
                                      ),
                                      style: context.text.titleSmall?.copyWith(
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                onTap: () => unawaited(
                                  context.push(InvoicingRoutes.expense(e.id)),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// A month's total; several currencies are summed apart.
  static String _sumText(List<Expense> items) {
    final byCurrency = <String, int>{};
    for (final e in items) {
      byCurrency.update(
        e.currencyCode,
        (sum) => sum + e.amountMinor,
        ifAbsent: () => e.amountMinor,
      );
    }
    return byCurrency.entries
        .map((c) => Amounts.money(c.value, c.key))
        .join(' + ');
  }
}
