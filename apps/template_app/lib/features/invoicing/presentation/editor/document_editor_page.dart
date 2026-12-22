import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/country_preset.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/line_item.dart';
import '../../domain/entities/saved_item.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../../invoicing_routes.dart';
import '../clients/client_sheets.dart';
import '../format/amounts.dart';
import '../widgets/document_labels.dart';
import '../widgets/tax_label.dart';
import 'document_editor_cubit.dart';
import 'draft_preview.dart';
import 'line_item_sheet.dart';

/// Create or edit a draft. Saving opens the document, where it is sent.
class DocumentEditorPage extends StatefulWidget {
  const new({required this.clients, required this.items, super.key});

  /// For the client picker sheet.
  final ClientRepository clients;

  /// The business's own price list, for the "add a line" sheet.
  final SavedItemRepository items;

  @override
  State<DocumentEditorPage> createState() => _DocumentEditorPageState();
}

class _DocumentEditorPageState extends State<DocumentEditorPage> {
  /// Showing the PDF as it will look instead of the form.
  bool _preview = false;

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
        final ready =
            state.status != EditorStatus.loading &&
            state.status != EditorStatus.failure;
        // Tablets and desktop: the form and the PDF side by side.
        final sideBySide = context.windowSize == WindowSize.expanded;
        return Scaffold(
          appBar: AppBar(
            title: Text(context.kindName(state.draft.kind)),
            bottom: !ready || sideBySide
                ? null
                : PreferredSize(
                    preferredSize: const Size.fromHeight(56),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        Space.md,
                        0,
                        Space.md,
                        Space.sm,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<bool>(
                          showSelectedIcon: false,
                          segments: [
                            ButtonSegment(
                              value: false,
                              label: Text(l10n.editorTabEdit),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            ButtonSegment(
                              value: true,
                              label: Text(l10n.editorTabPreview),
                              icon: const Icon(Icons.visibility_outlined),
                            ),
                          ],
                          selected: {_preview},
                          onSelectionChanged: (s) {
                            FocusScope.of(context).unfocus();
                            setState(() => _preview = s.first);
                          },
                        ),
                      ),
                    ),
                  ),
          ),
          body: switch (state.status) {
            EditorStatus.loading => const LoadingView(),
            EditorStatus.failure => ErrorView(title: l10n.errorNotFound),
            _ when sideBySide => Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: maxContentWidth,
                      ),
                      child: _EditorBody(
                        state: state,
                        clients: widget.clients,
                        items: widget.items,
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _SettledPreview(state: state)),
              ],
            ),
            _ when _preview => DraftPreview(state: state),
            _ => Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxContentWidth),
                child: _EditorBody(
                  state: state,
                  clients: widget.clients,
                  items: widget.items,
                ),
              ),
            ),
          },
          bottomNavigationBar: ready ? _TotalBar(state: state) : null,
        );
      },
    );
  }
}

/// The live preview beside the form: rebuilt once typing pauses, not on
/// every key, as making the PDF takes a moment.
class _SettledPreview extends StatefulWidget {
  const new({required this.state});

  final DocumentEditorState state;

  @override
  State<_SettledPreview> createState() => _SettledPreviewState();
}

class _SettledPreviewState extends State<_SettledPreview> {
  late DocumentEditorState _shown = widget.state;
  Timer? _wait;

  @override
  void didUpdateWidget(_SettledPreview old) {
    super.didUpdateWidget(old);
    if (widget.state.draft == _shown.draft &&
        widget.state.client == _shown.client) {
      return;
    }
    _wait?.cancel();
    _wait = Timer(
      const Duration(milliseconds: 700),
      () => setState(() => _shown = widget.state),
    );
  }

  @override
  void dispose() {
    _wait?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DraftPreview(state: _shown);
}

/// Always visible: the money summary and the save button.
class _TotalBar extends StatelessWidget {
  const new({required this.state});

  final DocumentEditorState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final draft = state.draft;
    final totals = draft.totals;
    String money(int minor) => Amounts.money(minor, state.currencyCode);
    final small = context.text.bodySmall?.copyWith(
      color: context.colors.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.only(bottom: Space.xxs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: small)),
          Text(value, style: small),
        ],
      ),
    );

    return Material(
      color: context.colors.surfaceContainerLowest,
      elevation: 8,
      shadowColor: context.colors.shadow.withValues(alpha: 0.3),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Corners.xl)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.lg,
            Space.md,
            Space.lg,
            Space.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (draft.lines.isNotEmpty) ...[
                row(l10n.totalsSubtotal, money(totals.subtotalMinor)),
                if (totals.discountMinor > 0)
                  row(
                    l10n.totalsDiscount(
                      Amounts.rate(draft.discountBasisPoints),
                    ),
                    '− ${money(totals.discountMinor)}',
                  ),
                for (final tax in totals.chargedTax)
                  row(
                    [
                      if (totals.pricesIncludeTax) l10n.pdfIncluded,
                      taxRateLabel(
                        l10n,
                        state.profile?.countryCode ?? '',
                        Amounts.rate(tax.rateBasisPoints),
                      ),
                    ].join(' '),
                    money(tax.taxMinor),
                  ),
                if (totals.withholdingMinor > 0)
                  row(
                    '${withholdingLabel(l10n, state.profile?.countryCode ?? '')} '
                        '${Amounts.rate(draft.withholdingBasisPoints)}',
                    '− ${money(totals.withholdingMinor)}',
                  ),
                if (totals.depositMinor > 0)
                  row(
                    l10n.totalsDeposit(draft.depositPercent),
                    money(totals.depositMinor),
                  ),
                Space.gapXs,
              ],
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.totalsTotal, style: small),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            money(totals.totalMinor),
                            style: context.text.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Space.gapMd,
                  AppButton(
                    label: l10n.editorSave,
                    isLoading: state.status == EditorStatus.saving,
                    onPressed: state.isBusy
                        ? null
                        : context.read<DocumentEditorCubit>().save,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The optional parts of a document, opened one by one.
enum _Extra { prices, discount, withholding, deposit, reference, notes }

class _EditorBody extends StatefulWidget {
  const new({required this.state, required this.clients, required this.items});

  final DocumentEditorState state;
  final ClientRepository clients;
  final SavedItemRepository items;

  @override
  State<_EditorBody> createState() => _EditorBodyState();
}

class _EditorBodyState extends State<_EditorBody> {
  final _opened = <_Extra>{};

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = widget.state;
    final items = widget.items;
    final cubit = context.read<DocumentEditorCubit>();
    final draft = state.draft;
    final currency = state.currencyCode;
    final showTax = state.profile?.vatRegistered ?? false;
    final country = state.profile?.countryCode ?? '';
    final dates = DateFormat.yMMMd();
    final isCredit = draft.kind == DocumentKind.creditNote;
    String money(int minor) => Amounts.money(minor, currency);

    bool shows(_Extra e) =>
        _opened.contains(e) ||
        switch (e) {
          _Extra.prices => draft.pricesIncludeTax,
          _Extra.discount =>
            draft.discountBasisPoints != 0 ||
                state.fieldErrors.containsKey('discount'),
          _Extra.withholding =>
            draft.withholdingBasisPoints != 0 ||
                state.fieldErrors.containsKey('withholding'),
          _Extra.deposit => draft.depositPercent != 0,
          _Extra.reference => draft.reference.isNotEmpty,
          _Extra.notes => draft.notes.isNotEmpty,
        };
    final closed = [
      for (final e in _Extra.values)
        if (!shows(e) &&
            !(isCredit && e == _Extra.reference) &&
            !(e == _Extra.prices && !showTax) &&
            !(e == _Extra.withholding &&
                !CountryPreset.byCode(country).usesWithholding))
          e,
    ];
    String extraName(_Extra e) => switch (e) {
      _Extra.prices => l10n.pricesIncludeTax(taxLabel(l10n, country)),
      _Extra.discount => l10n.editorDiscount,
      _Extra.withholding => withholdingLabel(l10n, country),
      _Extra.deposit => l10n.editorDeposit,
      _Extra.reference => l10n.editorReferenceShort,
      _Extra.notes => l10n.editorNotes,
    };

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
        countryCode: country,
        offerSave: true,
        pricesIncludeTax: draft.pricesIncludeTax,
      );
      if (result == null) return;
      cubit.addLine(result.line);
      if (result.saveToItems) {
        final line = result.line;
        await items.saveItem(
          SavedItemDraft(
            description: line.description,
            // The price list is before VAT.
            unitPriceMinor: draft.pricesIncludeTax
                ? roundDiv(
                    line.unitPriceMinor * 10000,
                    10000 + line.taxRateBasisPoints,
                  )
                : line.unitPriceMinor,
            unit: line.unit,
          ),
        );
      }
    }

    Widget dateTile(String label, String value, VoidCallback? onTap) =>
        Expanded(
          child: Material(
            color: context.colors.surfaceContainerLow,
            borderRadius: Corners.mdBorder,
            child: InkWell(
              borderRadius: Corners.mdBorder,
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.md - Space.xs,
                  vertical: Space.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: context.text.labelSmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      value,
                      style: context.text.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.md,
        Space.sm,
        Space.md,
        Space.xl,
      ),
      children: [
        // The document's head, laid out like the paper it becomes.
        _Card(
          child: Padding(
            padding: const EdgeInsets.all(Space.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.kindName(draft.kind).toUpperCase(),
                  style: context.text.labelMedium?.copyWith(
                    color: context.colors.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  state.number ?? l10n.editorNumberLater,
                  style: context.text.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Space.gapMd,
                Row(
                  children: [
                    dateTile(
                      l10n.pdfIssued,
                      dates.format(draft.issueDate),
                      null,
                    ),
                    Space.gapSm,
                    dateTile(
                      draft.kind == DocumentKind.estimate
                          ? l10n.editorValidUntil
                          : l10n.editorDueDate,
                      dates.format(draft.dueDate),
                      isCredit
                          ? null
                          : () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: draft.dueDate,
                                firstDate: draft.issueDate,
                                lastDate: draft.issueDate.add(
                                  const Duration(days: 365),
                                ),
                              );
                              if (picked != null) cubit.setDueDate(picked);
                            },
                    ),
                  ],
                ),
                Space.gapSm,
                Material(
                  color: context.colors.surfaceContainerLow,
                  borderRadius: Corners.mdBorder,
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: Space.md - Space.xs,
                    ),
                    // A credit note belongs to its invoice's client.
                    onTap: isCredit
                        ? null
                        : () async {
                            final client = await showClientPicker(
                              context,
                              widget.clients,
                            );
                            if (client != null) cubit.selectClient(client);
                          },
                    leading: CircleAvatar(
                      backgroundColor: context.colors.primaryContainer,
                      foregroundColor: context.colors.onPrimaryContainer,
                      child: state.client == null
                          ? const Icon(Icons.person_add_alt_1_outlined)
                          : Text(state.client!.initials, semanticsLabel: ''),
                    ),
                    title: Text(
                      state.client?.name ?? l10n.editorChooseClient,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      l10n.editorClientLabel,
                      style: state.fieldErrors.containsKey('client')
                          ? TextStyle(color: context.colors.error)
                          : null,
                    ),
                    trailing: isCredit ? null : const Icon(Icons.chevron_right),
                  ),
                ),
                if (state.fieldErrors.containsKey('client'))
                  _ErrorText(l10n.editorClientRequired),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.xs,
            Space.lg,
            Space.xs,
            Space.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                l10n.editorItems,
                style: context.text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Space.gapMd,
              // The hint gives way (wraps, right-aligned); the title never.
              if (draft.lines.isNotEmpty)
                Expanded(
                  child: Text(
                    l10n.editorSwipeHint,
                    textAlign: TextAlign.end,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
            ],
          ),
        ),
        _Card(
          child: Column(
            children: [
              for (final (i, line) in draft.lines.indexed) ...[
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
                    title: Text(
                      line.description,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      [
                        Amounts.quantity(line.quantityMilli),
                        if (line.unit.isNotEmpty) line.unit,
                        '× ${money(line.unitPriceMinor)}',
                        if (line.discountBasisPoints > 0)
                          '· −${Amounts.rate(line.discountBasisPoints)}',
                        if (showTax)
                          '· ${Amounts.rate(line.taxRateBasisPoints)}',
                      ].join(' '),
                    ),
                    trailing: Text(
                      money(line.netMinor),
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    onTap: () async {
                      final edited = await showLineItemSheet(
                        context,
                        line: line,
                        currencyCode: currency,
                        showTax: showTax,
                        countryCode: country,
                        pricesIncludeTax: draft.pricesIncludeTax,
                      );
                      if (edited != null) cubit.replaceLine(i, edited.line);
                    },
                  ),
                ),
                const Divider(height: 1),
              ],
              Padding(
                padding: const EdgeInsets.all(Space.md - Space.xs),
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    side: BorderSide(color: context.colors.primary),
                    foregroundColor: context.colors.primary,
                  ),
                  onPressed: addLine,
                  icon: const Icon(Icons.add),
                  label: Text(
                    state.profile == null
                        ? l10n.editorAddLine
                        : l10n.editorAddFromList,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (linesError() case final error?) _ErrorText(error),
        if (shows(_Extra.prices) ||
            shows(_Extra.discount) ||
            shows(_Extra.withholding) ||
            shows(_Extra.deposit)) ...[
          Space.gapMd,
          _Card(
            child: Column(
              children: [
                if (shows(_Extra.prices))
                  SwitchListTile(
                    secondary: const Icon(Icons.receipt_long_outlined),
                    title: Text(l10n.pricesIncludeTax(taxLabel(l10n, country))),
                    subtitle: Text(
                      l10n.pricesIncludeTaxHint(taxLabel(l10n, country)),
                    ),
                    value: draft.pricesIncludeTax,
                    onChanged: cubit.setPricesIncludeTax,
                  ),
                if (shows(_Extra.discount))
                  _PercentTile(
                    icon: Icons.sell_outlined,
                    title: l10n.editorDiscount,
                    basisPoints: draft.discountBasisPoints,
                    error: state.fieldErrors.containsKey('discount')
                        ? l10n.editorDiscountInvalid
                        : null,
                    onChanged: cubit.setDiscount,
                  ),
                if (shows(_Extra.withholding))
                  _PercentTile(
                    icon: Icons.account_balance_outlined,
                    title: withholdingLabel(l10n, country),
                    basisPoints: draft.withholdingBasisPoints,
                    hint: switch (CountryPreset.byCode(country)
                        .withholdingChoicesBasisPoints) {
                      [final usual, ...] => Amounts.editable(usual, 2),
                      _ => '0',
                    },
                    error: state.fieldErrors.containsKey('withholding')
                        ? l10n.editorWithholdingInvalid
                        : null,
                    onChanged: cubit.setWithholding,
                  ),
                if (shows(_Extra.deposit))
                  Padding(
                    padding: const EdgeInsets.all(Space.md),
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
        ],
        if (shows(_Extra.reference) && !isCredit) ...[
          Space.gapMd,
          _NotesField(
            initial: draft.reference,
            onChanged: cubit.setReference,
            label: l10n.editorReference,
            hint: l10n.editorReferenceHint,
            lines: 1,
          ),
        ],
        if (shows(_Extra.notes)) ...[
          Space.gapMd,
          _NotesField(
            initial: draft.notes,
            onChanged: cubit.setNotes,
            label: l10n.editorNotes,
            hint: l10n.editorNotesHint,
          ),
        ],
        if (closed.isNotEmpty) ...[
          Space.gapMd,
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              for (final e in closed)
                ActionChip(
                  avatar: const Icon(Icons.add, size: 18),
                  label: Text(extraName(e)),
                  onPressed: () => setState(() => _opened.add(e)),
                ),
            ],
          ),
        ],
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
/// A percentage typed on a document: the discount, or withheld tax.
class _PercentTile extends StatefulWidget {
  const new({
    required this.icon,
    required this.title,
    required this.basisPoints,
    required this.onChanged,
    this.hint = '0',
    this.error,
  });

  final IconData icon;
  final String title;
  final int basisPoints;
  final ValueChanged<int> onChanged;
  final String hint;
  final String? error;

  @override
  State<_PercentTile> createState() => _PercentTileState();
}

class _PercentTileState extends State<_PercentTile> {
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
    leading: Icon(widget.icon),
    title: Text(widget.title),
    trailing: SizedBox(
      width: 96,
      child: TextField(
        controller: _controller,
        textAlign: TextAlign.end,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          hintText: widget.hint,
          suffixText: '%',
          isDense: true,
          errorText: widget.error,
        ),
        onChanged: (v) => widget.onChanged(Amounts.parse(v, decimals: 2) ?? 0),
      ),
    ),
  );
}
