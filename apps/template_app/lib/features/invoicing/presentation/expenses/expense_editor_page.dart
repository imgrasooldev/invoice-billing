import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/country_preset.dart';
import '../../domain/entities/expense.dart';
import '../format/amounts.dart';
import '../widgets/field_group.dart';
import '../widgets/tax_label.dart';
import 'expense_editor_cubit.dart';
import 'expense_labels.dart';

/// Gets a receipt photo from the camera or gallery, already made small.
/// Null when the user backs out.
typedef ReceiptPicker = Future<Uint8List?> Function(ImageSource source);

/// Receipts are read, not admired: 1600 px and JPEG quality 70 keep the
/// text sharp at a few hundred kilobytes.
Future<Uint8List?> pickReceipt(ImageSource source) async {
  final file = await ImagePicker().pickImage(
    source: source,
    maxWidth: 1600,
    maxHeight: 1600,
    imageQuality: 70,
  );
  return file == null ? null : await file.readAsBytes();
}

class ExpenseEditorPage extends StatelessWidget {
  const new({this.picker = pickReceipt, super.key});

  final ReceiptPicker picker;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<ExpenseEditorCubit, ExpenseEditorState>(
      listenWhen: (a, b) =>
          (b.failure != null && a.failure != b.failure) ||
          (a.status != b.status &&
              (b.status == ExpenseEditorStatus.saved ||
                  b.status == ExpenseEditorStatus.deleted)),
      listener: (context, state) {
        if (state.status == ExpenseEditorStatus.saved ||
            state.status == ExpenseEditorStatus.deleted) {
          context.pop();
        } else if (state.failure != null) {
          context.showMessage(state.failure!.localized(l10n), isError: true);
        }
      },
      builder: (context, state) {
        final cubit = context.read<ExpenseEditorCubit>();
        final ready =
            state.status != ExpenseEditorStatus.loading &&
            state.status != ExpenseEditorStatus.failure;
        return Scaffold(
          appBar: AppBar(
            title: Text(state.draft.isNew ? l10n.expenseNew : l10n.expenseEdit),
            actions: [
              if (ready && !state.draft.isNew)
                IconButton(
                  tooltip: l10n.actionDelete,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    final yes = await confirm(
                      context,
                      title: l10n.expenseDeleteTitle,
                      message: l10n.expenseDeleteMessage,
                      confirmLabel: l10n.actionDelete,
                      cancelLabel: l10n.actionCancel,
                      isDestructive: true,
                    );
                    if (yes) await cubit.delete();
                  },
                ),
            ],
          ),
          body: switch (state.status) {
            ExpenseEditorStatus.loading => const LoadingView(),
            ExpenseEditorStatus.failure => ErrorView(title: l10n.errorNotFound),
            _ => Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxContentWidth),
                child: _ExpenseForm(state: state, picker: picker),
              ),
            ),
          },
          bottomNavigationBar: !ready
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
                      label: l10n.actionSave,
                      expand: true,
                      isLoading: state.status == ExpenseEditorStatus.saving,
                      onPressed: state.isBusy ? null : cubit.save,
                    ),
                  ),
                ),
        );
      },
    );
  }
}

class _ExpenseForm extends StatelessWidget {
  const new({required this.state, required this.picker});

  final ExpenseEditorState state;
  final ReceiptPicker picker;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ExpenseEditorCubit>();
    final draft = state.draft;
    final profile = state.profile;
    final country = profile?.countryCode ?? '';
    final tax = taxLabel(l10n, country);
    final rates = [
      for (final r in CountryPreset.byCode(country).rateChoicesBasisPoints)
        if (r > 0) r,
    ];
    final symbol = NumberFormat.simpleCurrency(name: draft.currencyCode)
        .currencySymbol;
    String? error(String field) => switch (state.fieldErrors[field]) {
      ExpenseDraft.amountRequired => l10n.expenseAmountRequired,
      ExpenseDraft.vatTooHigh => l10n.expenseVatTooHigh,
      ExpenseDraft.nameRequired => l10n.expenseNameRequired,
      ExpenseDraft.distanceRequired => l10n.expenseDistanceRequired,
      _ => null,
    };

    Future<void> photo(ImageSource source) async {
      try {
        final jpg = await picker(source);
        if (jpg != null) cubit.setReceipt(jpg);
      } on Object {
        if (context.mounted) {
          context.showMessage(l10n.expensePhotoFailed, isError: true);
        }
      }
    }

    final unit = CountryPreset.byCode(country).usesMiles
        ? l10n.distanceMiles
        : l10n.distanceKm;
    final categories = FieldGroup(
      title: l10n.expenseCategory,
      children: [
        Padding(
          padding: const EdgeInsets.all(Space.md),
          child: Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              for (final c in ExpenseCategory.values)
                ChoiceChip(
                  avatar: Icon(expenseCategoryIcon(c), size: 18),
                  label: Text(expenseCategoryName(l10n, c)),
                  selected: draft.category == c,
                  showCheckmark: false,
                  onSelected: (_) => cubit.setCategory(c),
                ),
            ],
          ),
        ),
      ],
    );

    final money = <Widget>[
      FieldGroup(
        children: [
          GroupTextField(
            key: ValueKey('amount-${draft.id}'),
            label: l10n.expenseAmount,
            prefix: '$symbol ',
            initial: draft.amountMinor == 0
                ? ''
                : Amounts.editable(draft.amountMinor, 2),
            errorText: error('amount'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) =>
                cubit.setAmount(Amounts.parse(v, decimals: 2) ?? 0),
          ),
          if (profile?.vatRegistered ?? false)
            GroupTextField(
              // Rebuilt when a rate chip fills it in.
              key: ValueKey('vat-${draft.id}-${draft.vatMinor}'),
              label: l10n.expenseVat(tax),
              hint: rates.isEmpty ? null : l10n.expenseVatHint,
              prefix: '$symbol ',
              initial: draft.vatMinor == 0
                  ? ''
                  : Amounts.editable(draft.vatMinor, 2),
              errorText: error('vat'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (v) =>
                  cubit.setVat(Amounts.parse(v, decimals: 2) ?? 0),
            ),
        ],
      ),
      if ((profile?.vatRegistered ?? false) && rates.isNotEmpty) ...[
        Space.gapSm,
        Wrap(
          spacing: Space.sm,
          children: [
            for (final r in rates)
              ActionChip(
                label: Text('$tax ${Amounts.rate(r)}'),
                onPressed: draft.amountMinor <= 0
                    ? null
                    : () => cubit.vatFromRate(r),
              ),
          ],
        ),
      ],
    ];

    // Mileage: distance × rate; the amount follows.
    final trip = FieldGroup(
      footer: l10n.expenseTripTotal(
        Amounts.money(draft.amountMinor, draft.currencyCode),
      ),
      children: [
        GroupTextField(
          key: ValueKey('distance-${draft.id}'),
          label: l10n.expenseDistance,
          suffix: unit,
          initial: draft.distanceMilli == 0
              ? ''
              : Amounts.editable(draft.distanceMilli, 3),
          errorText: error('distance'),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (v) =>
              cubit.setDistance(Amounts.parse(v, decimals: 3) ?? 0),
        ),
        GroupTextField(
          key: ValueKey('trip-rate-${draft.id}'),
          label: l10n.expenseTripRate(unit),
          prefix: '$symbol ',
          initial: state.tripRateMinor == 0
              ? ''
              : Amounts.editable(state.tripRateMinor, 2),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (v) =>
              cubit.setTripRate(Amounts.parse(v, decimals: 2) ?? 0),
        ),
      ],
    );

    return ListView(
      padding: const EdgeInsets.all(Space.md),
      children: [
        if (!draft.isTrip) ...[
          _ReceiptBox(
            jpg: draft.receiptJpg,
            onCamera: () => unawaited(photo(ImageSource.camera)),
            onGallery: () => unawaited(photo(ImageSource.gallery)),
            onRemove: cubit.removeReceipt,
          ),
          Space.gapLg,
          ...money,
        ] else
          trip,
        Space.gapLg,
        FieldGroup(
          children: [
            GroupTextField(
              key: ValueKey('supplier-${draft.id}'),
              label: draft.isTrip
                  ? l10n.expenseTripPurpose
                  : l10n.expenseSupplier,
              hint: draft.isTrip
                  ? l10n.expenseTripHint
                  : l10n.expenseSupplierHint,
              initial: draft.supplier,
              errorText: error('supplier'),
              textCapitalization: TextCapitalization.sentences,
              onChanged: cubit.setSupplier,
            ),
            if (!draft.isTrip)
              GroupTextField(
                key: ValueKey('description-${draft.id}'),
                label: l10n.expenseDescription,
                hint: l10n.expenseDescriptionHint,
                initial: draft.description,
                textCapitalization: TextCapitalization.sentences,
                onChanged: cubit.setDescription,
              ),
            GroupTile(
              label: l10n.expenseDate,
              value: DateFormat.yMMMd().format(draft.spentOn),
              trailing: const Icon(Icons.calendar_today_outlined),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: draft.spentOn,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) cubit.setDate(picked);
              },
            ),
          ],
        ),
        Space.gapLg,
        categories,
        Space.gapXl,
      ],
    );
  }
}

/// The receipt photo, or buttons to take one.
class _ReceiptBox extends StatelessWidget {
  const new({
    required this.jpg,
    required this.onCamera,
    required this.onGallery,
    required this.onRemove,
  });

  final Uint8List? jpg;
  final VoidCallback onCamera;
  final VoidCallback onGallery;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final photo = jpg;
    if (photo == null) {
      return Container(
        padding: const EdgeInsets.all(Space.lg),
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerLow,
          borderRadius: Corners.lgBorder,
        ),
        child: Column(
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 40,
              color: context.colors.onSurfaceVariant,
            ),
            Space.gapSm,
            Text(l10n.expenseReceipt, style: context.text.titleMedium),
            Space.gapMd,
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onCamera,
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(l10n.expenseTakePhoto),
                  ),
                ),
                Space.gapSm,
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onGallery,
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text(l10n.expenseChoosePhoto),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: Corners.lgBorder,
          child: GestureDetector(
            onTap: () => showDialog<void>(
              context: context,
              builder: (context) => Dialog.fullscreen(
                child: Stack(
                  children: [
                    InteractiveViewer(
                      maxScale: 5,
                      child: Center(child: Image.memory(photo)),
                    ),
                    SafeArea(
                      child: IconButton(
                        tooltip: l10n.actionDone,
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 280),
              child: Image.memory(
                photo,
                fit: BoxFit.cover,
                errorBuilder: (context, _, _) => const SizedBox(
                  height: Space.xxl * 2,
                  child: Center(child: Icon(Icons.broken_image_outlined)),
                ),
              ),
            ),
          ),
        ),
        Space.gapSm,
        Row(
          children: [
            TextButton.icon(
              onPressed: onCamera,
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(l10n.expenseTakePhoto),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
              label: Text(l10n.expenseRemovePhoto),
            ),
          ],
        ),
      ],
    );
  }
}
