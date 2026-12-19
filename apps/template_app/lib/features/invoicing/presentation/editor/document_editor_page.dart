import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/saved_item.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../../invoicing_routes.dart';
import '../clients/client_sheets.dart';
import '../format/amounts.dart';
import '../widgets/document_labels.dart';
import 'document_editor_cubit.dart';
import 'line_item_sheet.dart';

/// Create or edit a draft. Saving opens the preview, where it is sent.
class DocumentEditorPage extends StatelessWidget {
  const new({required this.clients, required this.items, super.key});

  /// For the client picker sheet.
  final ClientRepository clients;

  /// The business's own price list, for the "add a line" sheet.
  final SavedItemRepository items;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<DocumentEditorCubit, DocumentEditorState>(
      listenWhen: (a, b) =>
          (b.failure != null && a.failure != b.failure) ||
          (b.status == EditorStatus.saved && a.status != b.status),
      listener: (context, state) {
        if (state.status == EditorStatus.saved) {
          context.pushReplacement(InvoicingRoutes.view(state.savedId!));
        } else if (state.failure != null) {
          context.showMessage(state.failure!.localized(l10n), isError: true);
        }
      },
      builder: (context, state) {
        final kind = context.kindName(state.draft.kind);
        return Scaffold(
          appBar: AppBar(
            title: Text(kind),
            bottom: state.number == null
                ? null
                : PreferredSize(
                    preferredSize: const Size.fromHeight(20),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: Space.md + Space.xxl,
                        bottom: Space.xs,
                      ),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          state.number!,
                          style: context.text.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
          body: switch (state.status) {
            EditorStatus.loading => const LoadingView(),
            EditorStatus.failure => ErrorView(title: l10n.errorNotFound),
            _ => Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxContentWidth),
                child: _EditorBody(
                  state: state,
                  clients: clients,
                  items: items,
                ),
              ),
            ),
          },
          bottomNavigationBar: state.status == EditorStatus.failure
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.md,
                      Space.sm,
                      Space.md,
                      Space.md,
                    ),
                    child: AppButton(
                      label: l10n.editorSaveAndPreview,
                      icon: Icons.visibility_outlined,
                      expand: true,
                      isLoading: state.status == EditorStatus.saving,
                      onPressed: state.isBusy
                          ? null
                          : context.read<DocumentEditorCubit>().save,
                    ),
                  ),
                ),
        );
      },
    );
  }
}

class _EditorBody extends StatelessWidget {
  const new({required this.state, required this.clients, required this.items});

  final DocumentEditorState state;
  final ClientRepository clients;
  final SavedItemRepository items;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<DocumentEditorCubit>();
    final draft = state.draft;
    final totals = draft.totals;
    final currency = state.currencyCode;
    final showTax = state.profile?.vatRegistered ?? false;
    final dates = DateFormat.yMMMd();
    String money(int minor) => Amounts.money(minor, currency);

    String? linesError() => switch (state.fieldErrors['lines']) {
      DocumentDraft.linesRequired => l10n.editorLinesRequired,
      DocumentDraft.lineDescriptionRequired => l10n.lineDescriptionRequired,
      _ => null,
    };

    Future<void> addLine() async {
      final picked = await showCatalogPicker(
        context,
        items: state.catalog,
        savedItems: items.watchItems(),
        currencyCode: currency,
      );
      if (picked == null || !context.mounted) return;
      final start = cubit.newLine(picked);
      if (picked.description.isNotEmpty) {
        cubit.addLine(start);
        return;
      }
      final result = await showLineItemSheet(
        context,
        line: start,
        currencyCode: currency,
        showTax: showTax,
        offerSave: true,
      );
      if (result == null) return;
      cubit.addLine(result.line);
      if (result.saveToItems) {
        await items.saveItem(
          SavedItemDraft(
            description: result.line.description,
            unitPriceMinor: result.line.unitPriceMinor,
            unit: result.line.unit,
          ),
        );
      }
    }

    return ListView(
      padding: const EdgeInsets.all(Space.md),
      children: [
        _Card(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: Space.md,
              vertical: Space.xs,
            ),
            // A credit note belongs to its invoice's client.
            onTap: state.draft.kind == DocumentKind.creditNote
                ? null
                : () async {
                    final client = await showClientPicker(context, clients);
                    if (client != null) cubit.selectClient(client);
                  },
            leading: CircleAvatar(
              backgroundColor: context.colors.primaryContainer,
              foregroundColor: context.colors.onPrimaryContainer,
              child: state.client == null
                  ? const Icon(Icons.person_add_alt_1_outlined)
                  : Text(state.client!.initials, semanticsLabel: ''),
            ),
            title: Text(state.client?.name ?? l10n.editorChooseClient),
            subtitle: Text(
              state.client == null
                  ? l10n.editorClientLabel
                  : state.client!.address.isEmpty
                  ? l10n.editorClientLabel
                  : state.client!.address.split('\n').first,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: state.fieldErrors.containsKey('client')
                  ? TextStyle(color: context.colors.error)
                  : null,
            ),
            trailing: state.draft.kind == DocumentKind.creditNote
                ? null
                : const Icon(Icons.chevron_right),
          ),
        ),
        if (state.fieldErrors.containsKey('client'))
          _ErrorText(l10n.editorClientRequired),
        Space.gapMd,
        _Card(
          child: Column(
            children: [
              for (final (i, line) in draft.lines.indexed)
                Dismissible(
                  key: ObjectKey(line),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: context.colors.errorContainer,
                    alignment: AlignmentDirectional.centerEnd,
                    padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                    child: Icon(
                      Icons.delete_outline,
                      color: context.colors.onErrorContainer,
                    ),
                  ),
                  onDismissed: (_) => cubit.removeLine(i),
                  child: ListTile(
                    title: Text(line.description),
                    subtitle: Text(
                      [
                        Amounts.quantity(line.quantityMilli),
                        if (line.unit.isNotEmpty) line.unit,
                        '× ${money(line.unitPriceMinor)}',
                        if (showTax)
                          '· ${Amounts.rate(line.taxRateBasisPoints)}',
                      ].join(' '),
                    ),
                    trailing: Text(
                      money(line.netMinor),
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    onTap: () async {
                      final edited = await showLineItemSheet(
                        context,
                        line: line,
                        currencyCode: currency,
                        showTax: showTax,
                      );
                      if (edited != null) cubit.replaceLine(i, edited.line);
                    },
                  ),
                ),
              ListTile(
                leading: Icon(Icons.add, color: context.colors.primary),
                title: Text(
                  state.profile == null
                      ? l10n.editorAddLine
                      : l10n.editorAddFromList,
                  style: TextStyle(
                    color: context.colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: addLine,
              ),
            ],
          ),
        ),
        if (linesError() case final error?) _ErrorText(error),
        if (draft.lines.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: Space.xs, left: Space.md),
            child: Text(
              l10n.editorSwipeHint,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        Space.gapMd,
        _Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.event_outlined),
                title: Text(
                  draft.kind == DocumentKind.estimate
                      ? l10n.editorValidUntil
                      : l10n.editorDueDate,
                ),
                trailing: Text(dates.format(draft.dueDate)),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: draft.dueDate,
                    firstDate: draft.issueDate,
                    lastDate: draft.issueDate.add(const Duration(days: 365)),
                  );
                  if (picked != null) cubit.setDueDate(picked);
                },
              ),
              _DiscountTile(
                basisPoints: draft.discountBasisPoints,
                error: state.fieldErrors.containsKey('discount')
                    ? l10n.editorDiscountInvalid
                    : null,
                onChanged: cubit.setDiscount,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.xs,
                  Space.md,
                  Space.md,
                ),
                child: Row(
                  children: [
                    Expanded(child: Text(l10n.editorDeposit)),
                    SegmentedButton<int>(
                      showSelectedIcon: false,
                      segments: [
                        for (final p in const [0, 25, 50])
                          ButtonSegment(
                            value: p,
                            label: Text(p == 0 ? l10n.editorNone : '$p %'),
                          ),
                      ],
                      selected: {draft.depositPercent},
                      onSelectionChanged: (s) => cubit.setDeposit(s.first),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Space.gapMd,
        // A credit note's reference is the invoice it corrects: fixed.
        if (draft.kind != DocumentKind.creditNote) ...[
          _NotesField(
            initial: draft.reference,
            onChanged: cubit.setReference,
            label: l10n.editorReference,
            hint: l10n.editorReferenceHint,
            lines: 1,
          ),
          Space.gapMd,
        ],
        _NotesField(
          initial: draft.notes,
          onChanged: cubit.setNotes,
          label: l10n.editorNotes,
          hint: l10n.editorNotesHint,
        ),
        Space.gapMd,
        _Card(
          child: Padding(
            padding: const EdgeInsets.all(Space.md),
            child: Column(
              children: [
                _TotalRow(l10n.totalsSubtotal, money(totals.subtotalMinor)),
                if (totals.discountMinor > 0)
                  _TotalRow(
                    l10n.totalsDiscount(
                      Amounts.rate(draft.discountBasisPoints),
                    ),
                    '− ${money(totals.discountMinor)}',
                  ),
                for (final tax in totals.chargedTax)
                  _TotalRow(
                    l10n.totalsVat(Amounts.rate(tax.rateBasisPoints)),
                    money(tax.taxMinor),
                  ),
                if (totals.depositMinor > 0)
                  _TotalRow(
                    l10n.totalsDeposit(draft.depositPercent),
                    money(totals.depositMinor),
                  ),
                const Divider(height: Space.lg),
                _TotalRow(
                  l10n.totalsTotal,
                  money(totals.totalMinor),
                  strong: true,
                ),
              ],
            ),
          ),
        ),
        Space.gapXl,
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    shape: const RoundedRectangleBorder(borderRadius: Corners.lgBorder),
    child: child,
  );
}

class _ErrorText extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Space.xs, left: Space.md),
    child: Text(
      text,
      style: context.text.bodySmall?.copyWith(color: context.colors.error),
    ),
  );
}

class _TotalRow extends StatelessWidget {
  const new(this.label, this.value, {this.strong = false});

  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final style = strong
        ? context.text.titleLarge?.copyWith(fontWeight: FontWeight.w700)
        : context.text.bodyMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(label, style: style)),
          Text(
            value,
            style: style?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotesField extends StatefulWidget {
  const new({
    required this.initial,
    required this.onChanged,
    required this.label,
    required this.hint,
    this.lines = 5,
  });

  final String initial;
  final ValueChanged<String> onChanged;
  final String label;
  final String hint;

  /// 1 for a one-line field; otherwise it grows from 2 to 5 lines.
  final int lines;

  @override
  State<_NotesField> createState() => _NotesFieldState();
}

class _NotesFieldState extends State<_NotesField> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    onChanged: widget.onChanged,
    minLines: widget.lines == 1 ? 1 : 2,
    maxLines: widget.lines == 1 ? 1 : 5,
    textCapitalization: TextCapitalization.sentences,
    decoration: InputDecoration(labelText: widget.label, hintText: widget.hint),
  );
}

/// Discount in percent, typed (e.g. 10 or 7,5).
class _DiscountTile extends StatefulWidget {
  const new({required this.basisPoints, required this.onChanged, this.error});

  final int basisPoints;
  final ValueChanged<int> onChanged;
  final String? error;

  @override
  State<_DiscountTile> createState() => _DiscountTileState();
}

class _DiscountTileState extends State<_DiscountTile> {
  late final _controller = TextEditingController(
    text: widget.basisPoints == 0
        ? ''
        : Amounts.editable(widget.basisPoints, 2),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListTile(
    leading: const Icon(Icons.sell_outlined),
    title: Text(context.l10n.editorDiscount),
    trailing: SizedBox(
      width: 96,
      child: TextField(
        controller: _controller,
        textAlign: TextAlign.end,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          hintText: '0',
          suffixText: '%',
          isDense: true,
          errorText: widget.error,
        ),
        onChanged: (v) => widget.onChanged(Amounts.parse(v, decimals: 2) ?? 0),
      ),
    ),
  );
}
