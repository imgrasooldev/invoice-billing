import 'dart:async';

import 'package:kit_core/kit_core.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/saved_item.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../format/amounts.dart';
import '../widgets/field_group.dart';

/// The business's own price list: add, change, swipe to remove.
class ItemsPage extends StatelessWidget {
  const new({required this.items, required this.currencyCode, super.key});

  final SavedItemRepository items;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.itemsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(_edit(context)),
        icon: const Icon(Icons.add),
        label: Text(l10n.itemsNew),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxContentWidth),
          child: StreamBuilder<List<SavedItem>>(
            stream: items.watchItems(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return ErrorView(title: l10n.errorStorage);
              }
              final list = snapshot.data;
              if (list == null) return const LoadingView();
              if (list.isEmpty) {
                return EmptyView(
                  icon: Icons.inventory_2_outlined,
                  title: l10n.itemsEmptyTitle,
                  message: l10n.itemsEmptyMessage,
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.only(bottom: Space.xxl * 2),
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final item = list[i];
                  return Dismissible(
                    key: ValueKey(item.id),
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
                    onDismissed: (_) => unawaited(items.deleteItem(item.id)),
                    child: ListTile(
                      title: Text(item.description),
                      trailing: Text(
                        [
                          Amounts.money(item.unitPriceMinor, currencyCode),
                          if (item.unit.isNotEmpty) '/ ${item.unit}',
                        ].join(' '),
                      ),
                      onTap: () => unawaited(_edit(context, item)),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context, [SavedItem? item]) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        useSafeArea: true,
        builder: (_) =>
            _ItemForm(items: items, item: item, currencyCode: currencyCode),
      );
}

class _ItemForm extends StatefulWidget {
  const new({required this.items, required this.currencyCode, this.item});

  final SavedItemRepository items;
  final String currencyCode;
  final SavedItem? item;

  @override
  State<_ItemForm> createState() => _ItemFormState();
}

class _ItemFormState extends State<_ItemForm> {
  late String _description = widget.item?.description ?? '';
  late int _price = widget.item?.unitPriceMinor ?? 0;
  late String _unit = widget.item?.unit ?? '';
  Map<String, String> _errors = const {};
  bool _saving = false;

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final l10n = context.l10n;
    final navigator = Navigator.of(context);
    final result = await widget.items.saveItem(
      SavedItemDraft(
        id: widget.item?.id,
        description: _description,
        unitPriceMinor: _price,
        unit: _unit,
      ),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    switch (result.failureOrNull) {
      case null:
        navigator.pop();
      case ValidationFailure(:final fieldErrors):
        setState(() => _errors = fieldErrors);
      case final failure:
        context.showMessage(failure.localized(l10n), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.item == null ? l10n.itemsNew : l10n.itemsEdit,
              style: context.text.titleLarge,
            ),
            Space.gapMd,
            FieldGroup(
              children: [
                GroupTextField(
                  label: l10n.lineDescription,
                  initial: _description,
                  autofocus: widget.item == null,
                  errorText: _errors.containsKey('description')
                      ? l10n.lineDescriptionRequired
                      : null,
                  onChanged: (v) => setState(() {
                    _description = v;
                    _errors = const {};
                  }),
                ),
                GroupRow(
                  flex: const [3, 2],
                  children: [
                    GroupTextField(
                      label: l10n.linePrice,
                      initial: _price == 0 ? '' : Amounts.editable(_price, 2),
                      hint: '0.00',
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (v) =>
                          _price = Amounts.parse(v, decimals: 2) ?? 0,
                    ),
                    GroupTextField(
                      label: l10n.lineUnit,
                      hint: l10n.lineUnitHint,
                      initial: _unit,
                      onChanged: (v) => _unit = v,
                    ),
                  ],
                ),
              ],
            ),
            Space.gapLg,
            AppButton(
              label: l10n.actionSave,
              expand: true,
              isLoading: _saving,
              onPressed: () => unawaited(_save()),
            ),
          ],
        ),
      ),
    );
  }
}
