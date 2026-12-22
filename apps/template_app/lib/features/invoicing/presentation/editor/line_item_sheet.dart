import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/country_preset.dart';
import '../../domain/entities/line_item.dart';
import '../../domain/entities/saved_item.dart';
import '../../domain/entities/trade.dart';
import '../format/amounts.dart';
import '../widgets/field_group.dart';
import '../widgets/tax_label.dart';

/// The business's own items first, then starter items for its trade, plus
/// "blank line". Returns the chosen item, or a blank [CatalogItem].
Future<CatalogItem?> showCatalogPicker(
  BuildContext context, {
  required List<CatalogItem> items,
  required Stream<List<SavedItem>> savedItems,
  required String currencyCode,
}) => showModalBottomSheet<CatalogItem>(
  context: context,
  showDragHandle: true,
  useSafeArea: true,
  isScrollControlled: true,
  builder: (context) => StreamBuilder<List<SavedItem>>(
    stream: savedItems,
    builder: (context, snapshot) {
      final l10n = context.l10n;
      final saved = snapshot.data ?? const <SavedItem>[];
      Widget price(int minor, String unit) => Text(
        [
          Amounts.money(minor, currencyCode),
          if (unit.isNotEmpty) '/ $unit',
        ].join(' '),
        style: context.text.bodyMedium?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      );
      Widget header(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.md,
          Space.md,
          Space.md,
          Space.xs,
        ),
        child: Text(
          text,
          style: context.text.labelLarge?.copyWith(
            color: context.colors.primary,
          ),
        ),
      );
      return ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.only(bottom: Space.lg),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.md, 0, Space.md, Space.sm),
            child: Text(l10n.lineAddTitle, style: context.text.titleLarge),
          ),
          ListTile(
            leading: const Icon(Icons.edit_note),
            title: Text(l10n.lineBlank),
            onTap: () =>
                Navigator.of(context)
                    .pop(const CatalogItem(description: '', unitPriceMinor: 0)),
          ),
          if (saved.isNotEmpty) ...[
            header(l10n.itemsMine),
            for (final item in saved)
              ListTile(
                title: Text(item.description),
                trailing: price(item.unitPriceMinor, item.unit),
                onTap: () => Navigator.of(context).pop(
                  CatalogItem(
                    description: item.description,
                    unitPriceMinor: item.unitPriceMinor,
                    unit: item.unit,
                  ),
                ),
              ),
          ],
          header(l10n.itemsSuggested),
          for (final item in items)
            ListTile(
              title: Text(item.description),
              trailing: price(item.unitPriceMinor, item.unit),
              onTap: () => Navigator.of(context).pop(item),
            ),
        ],
      );
    },
  ),
);

/// What the line sheet hands back: the line, and whether to also keep it
/// in the business's own item list.
typedef LineSheetResult = ({LineItem line, bool saveToItems});

/// Edit one line. Returns null when cancelled. [offerSave] shows the
/// "save to my items" switch (for new, typed-in lines).
Future<LineSheetResult?> showLineItemSheet(
  BuildContext context, {
  required LineItem line,
  required String currencyCode,
  required bool showTax,
  String countryCode = '',
  bool offerSave = false,
  bool pricesIncludeTax = false,
}) => showModalBottomSheet<LineSheetResult>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) => _LineItemForm(
    line: line,
    currencyCode: currencyCode,
    showTax: showTax,
    countryCode: countryCode,
    offerSave: offerSave,
    pricesIncludeTax: pricesIncludeTax,
  ),
);

class _LineItemForm extends StatefulWidget {
  const new({
    required this.line,
    required this.currencyCode,
    required this.showTax,
    required this.countryCode,
    required this.offerSave,
    required this.pricesIncludeTax,
  });

  final LineItem line;
  final String currencyCode;
  final bool showTax;

  /// The business's country: names the tax and offers its usual rates.
  final String countryCode;
  final bool offerSave;

  /// The price typed includes VAT.
  final bool pricesIncludeTax;

  @override
  State<_LineItemForm> createState() => _LineItemFormState();
}

class _LineItemFormState extends State<_LineItemForm> {
  late LineItem _line = widget.line;
  bool _showErrors = false;
  bool _saveToItems = false;

  /// Bumped when a rate chip sets the rate, so the typed field shows it.
  int _rateSets = 0;

  void _setRate(int basisPoints) => setState(() {
    _line = _line.copyWith(taxRateBasisPoints: basisPoints);
    _rateSets++;
  });

  bool get _valid =>
      _line.description.trim().isNotEmpty && _line.quantityMilli > 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final symbol = Amounts.money(
      0,
      widget.currencyCode,
    ).replaceAll(RegExp(r'[\d.,\s  ]'), '');
    final tax = taxLabel(l10n, widget.countryCode);
    final rateChoices = widget.countryCode.isEmpty
        ? const <int>[]
        : CountryPreset.byCode(widget.countryCode).rateChoicesBasisPoints;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        // Clear of the system navigation bar, too.
        padding: EdgeInsets.fromLTRB(
          Space.lg,
          0,
          Space.lg,
          Space.lg + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.lineEditTitle, style: context.text.titleLarge),
            Space.gapMd,
            FieldGroup(
              children: [
                GroupTextField(
                  label: l10n.lineDescription,
                  initial: _line.description,
                  autofocus: _line.description.isEmpty,
                  textInputAction: TextInputAction.next,
                  errorText: _showErrors && _line.description.trim().isEmpty
                      ? l10n.lineDescriptionRequired
                      : null,
                  onChanged: (v) =>
                      setState(() => _line = _line.copyWith(description: v)),
                ),
                GroupRow(
                  flex: const [3, 2],
                  children: [
                    GroupTextField(
                      label: l10n.lineQuantity,
                      initial: Amounts.editable(_line.quantityMilli, 3),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      errorText: _showErrors && _line.quantityMilli <= 0
                          ? l10n.lineQuantityRequired
                          : null,
                      onChanged: (v) => setState(
                        () => _line = _line.copyWith(
                          quantityMilli: Amounts.parse(v, decimals: 3) ?? 0,
                        ),
                      ),
                    ),
                    GroupTextField(
                      label: l10n.lineUnit,
                      hint: l10n.lineUnitHint,
                      initial: _line.unit,
                      onChanged: (v) => setState(() {
                        final unit = v.trim();
                        // Typing hours makes it work time, until changed.
                        final wasTime = LineItem.isTimeUnit(_line.unit);
                        final isTime = LineItem.isTimeUnit(unit);
                        _line = _line.copyWith(
                          unit: unit,
                          isLabour: isTime != wasTime ? isTime : null,
                        );
                      }),
                    ),
                  ],
                ),
                GroupRow(
                  flex: widget.showTax ? const [3, 2] : null,
                  children: [
                    GroupTextField(
                      label: widget.pricesIncludeTax
                          ? '${l10n.linePrice} (${l10n.pdfIncluded} $tax)'
                          : l10n.linePrice,
                      prefix: '$symbol ',
                      initial: Amounts.editable(_line.unitPriceMinor, 2),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (v) => setState(
                        () => _line = _line.copyWith(
                          unitPriceMinor: Amounts.parse(v, decimals: 2) ?? 0,
                        ),
                      ),
                    ),
                    if (widget.showTax)
                      GroupTextField(
                        key: ValueKey(_rateSets),
                        label: tax,
                        suffix: '%',
                        initial: Amounts.editable(_line.taxRateBasisPoints, 2),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: (v) => setState(
                          () => _line = _line.copyWith(
                            taxRateBasisPoints:
                                Amounts.parse(v, decimals: 2) ?? 0,
                          ),
                        ),
                      ),
                  ],
                ),
                GroupTextField(
                  label: l10n.lineDiscount,
                  hint: '0',
                  suffix: '%',
                  initial: Amounts.editable(_line.discountBasisPoints, 2),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  errorText: _line.discountBasisPoints > 10000
                      ? l10n.editorDiscountInvalid
                      : null,
                  onChanged: (v) => setState(
                    () => _line = _line.copyWith(
                      discountBasisPoints: Amounts.parse(v, decimals: 2) ?? 0,
                    ),
                  ),
                ),
              ],
            ),
            if (widget.showTax && rateChoices.length > 1) ...[
              Space.gapSm,
              Wrap(
                spacing: Space.sm,
                runSpacing: Space.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    tax,
                    style: context.text.labelLarge?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  for (final rate in rateChoices)
                    ChoiceChip(
                      label: Text(Amounts.rate(rate)),
                      selected: _line.taxRateBasisPoints == rate,
                      onSelected: (_) => _setRate(rate),
                    ),
                ],
              ),
            ],
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _line.isLabour,
              onChanged: (v) =>
                  setState(() => _line = _line.copyWith(isLabour: v)),
              title: Text(l10n.lineLabour),
              subtitle: Text(l10n.lineLabourHint),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.pdfAmount,
                    style: context.text.bodyLarge?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                Text(
                  Amounts.money(_line.netMinor, widget.currencyCode),
                  style: context.text.titleLarge?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            if (widget.offerSave)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _saveToItems,
                onChanged: (v) => setState(() => _saveToItems = v),
                title: Text(l10n.lineSaveToItems),
              ),
            Space.gapLg,
            AppButton(
              label: l10n.actionDone,
              expand: true,
              onPressed: () {
                if (!_valid) {
                  setState(() => _showErrors = true);
                  return;
                }
                Navigator.of(context)
                    .pop((line: _line, saveToItems: _saveToItems));
              },
            ),
          ],
        ),
      ),
    );
  }
}
