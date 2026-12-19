import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/payment.dart';
import '../format/amounts.dart';
import '../widgets/field_group.dart';

typedef PaymentEntry = ({
  int amountMinor,
  DateTime receivedOn,
  PaymentMethod method,
  String note,
});

extension PaymentMethodName on BuildContext {
  String paymentMethodName(PaymentMethod method) => switch (method) {
    PaymentMethod.bankTransfer => l10n.paymentBank,
    PaymentMethod.card => l10n.paymentCard,
    PaymentMethod.cash => l10n.paymentCash,
    PaymentMethod.other => l10n.paymentOther,
    PaymentMethod.creditNote => l10n.docCreditNote,
  };
}

/// Asks how much came in, when and how. The amount starts at what is
/// still owed, so "paid in full" is one tap.
Future<PaymentEntry?> showRecordPaymentSheet(
  BuildContext context,
  Document invoice,
) => showModalBottomSheet<PaymentEntry>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => _RecordPaymentSheet(invoice: invoice),
);

class _RecordPaymentSheet extends StatefulWidget {
  const new({required this.invoice});

  final Document invoice;

  @override
  State<_RecordPaymentSheet> createState() => _RecordPaymentSheetState();
}

class _RecordPaymentSheetState extends State<_RecordPaymentSheet> {
  late int _amount = widget.invoice.balanceMinor;
  late DateTime _on = _today();
  PaymentMethod _method = PaymentMethod.bankTransfer;
  String _note = '';
  bool _showError = false;

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime.utc(now.year, now.month, now.day);
  }

  void _submit() {
    if (_amount <= 0) {
      setState(() => _showError = true);
      return;
    }
    Navigator.of(context).pop<PaymentEntry>((
      amountMinor: _amount,
      receivedOn: _on,
      method: _method,
      note: _note,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final invoice = widget.invoice;
    final currency = invoice.currencyCode;
    final symbol = Amounts.money(
      0,
      currency,
    ).replaceAll(RegExp(r'[\d.,\s  ]'), '');
    final balance = invoice.balanceMinor;
    final isPartial = _amount > 0 && _amount < balance;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        Space.lg,
        0,
        Space.lg,
        Space.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.paymentRecordTitle, style: context.text.titleLarge),
            Space.gapXs,
            Text(
              l10n.paymentBalance(Amounts.money(balance, currency)),
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
            Space.gapMd,
            FieldGroup(
              children: [
                GroupTextField(
                  label: l10n.paymentAmount,
                  prefix: '$symbol ',
                  initial: Amounts.editable(_amount, 2),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  errorText: _showError && _amount <= 0
                      ? l10n.paymentAmountRequired
                      : null,
                  onChanged: (v) => setState(() {
                    _amount = Amounts.parse(v, decimals: 2) ?? 0;
                    _showError = false;
                  }),
                ),
                GroupTile(
                  label: l10n.paymentDate,
                  value: DateFormat.yMMMd().format(_on),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _on,
                      firstDate: invoice.issueDate.subtract(
                        const Duration(days: 365),
                      ),
                      lastDate: _today(),
                    );
                    if (picked != null) {
                      setState(
                        () => _on = DateTime.utc(
                          picked.year,
                          picked.month,
                          picked.day,
                        ),
                      );
                    }
                  },
                ),
                GroupTextField(
                  label: l10n.paymentNote,
                  hint: l10n.paymentNoteHint,
                  initial: _note,
                  onChanged: (v) => _note = v,
                ),
              ],
            ),
            Space.gapMd,
            Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              children: [
                for (final method in PaymentMethod.values.where(
                  (m) => m.isMoney,
                ))
                  ChoiceChip(
                    label: Text(context.paymentMethodName(method)),
                    selected: _method == method,
                    onSelected: (_) => setState(() => _method = method),
                  ),
              ],
            ),
            if (_amount > balance) ...[
              Space.gapSm,
              Text(
                l10n.paymentMoreThanBalance,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.error,
                ),
              ),
            ],
            Space.gapLg,
            AppButton(
              label: isPartial
                  ? l10n.paymentRecordPart
                  : l10n.paymentRecordFull,
              expand: true,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

/// "Paid € 50 of € 180" with a bar; tap to see or undo payments.
class PaymentProgress extends StatelessWidget {
  const new({
    required this.invoice,
    required this.onRemove,
    required this.onReceipt,
    super.key,
  });

  final Document invoice;
  final ValueChanged<String> onRemove;
  final ValueChanged<Payment> onReceipt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currency = invoice.currencyCode;
    final total = invoice.totals.totalMinor;
    final paid = invoice.paidMinor;
    final share = total == 0 ? 1.0 : (paid / total).clamp(0.0, 1.0);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showPayments(context),
        child: Padding(
          padding: const EdgeInsets.all(Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.paymentPaidOf(
                        Amounts.money(paid, currency),
                        Amounts.money(total, currency),
                      ),
                      style: context.text.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (invoice.balanceMinor > 0)
                    Text(
                      l10n.paymentLeft(
                        Amounts.money(invoice.balanceMinor, currency),
                      ),
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  Icon(
                    Icons.chevron_right,
                    color: context.colors.onSurfaceVariant,
                  ),
                ],
              ),
              Space.gapSm,
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(4)),
                child: LinearProgressIndicator(
                  value: share,
                  minHeight: 6,
                  color: context.colors.onTertiaryContainer,
                  backgroundColor: context.colors.surfaceContainerHigh,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showPayments(BuildContext context) =>
      showModalBottomSheet<void>(
        context: context,
        useSafeArea: true,
        builder: (sheetContext) {
          final l10n = sheetContext.l10n;
          final payments = invoice.receipts;
          return ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.lg),
            children: [
              Text(l10n.paymentHistory, style: sheetContext.text.titleLarge),
              Space.gapMd,
              FieldGroup(
                children: [
                  for (final p in payments)
                    ListTile(
                      title: Text(
                        Amounts.money(p.amountMinor, invoice.currencyCode),
                        style: sheetContext.text.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        [
                          DateFormat.yMMMd().format(p.receivedOn),
                          sheetContext.paymentMethodName(p.method),
                          if (p.note.isNotEmpty) p.note,
                        ].join(' · '),
                      ),
                      // Credit notes are final; only money can be undone.
                      trailing: invoice.payments.contains(p) && p.method.isMoney
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: l10n.receiptShare,
                                  icon: const Icon(Icons.receipt_outlined),
                                  onPressed: () {
                                    Navigator.of(sheetContext).pop();
                                    onReceipt(p);
                                  },
                                ),
                                IconButton(
                                  tooltip: l10n.paymentRemove,
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () {
                                    Navigator.of(sheetContext).pop();
                                    onRemove(p.id);
                                  },
                                ),
                              ],
                            )
                          : null,
                    ),
                ],
              ),
            ],
          );
        },
      );
}
