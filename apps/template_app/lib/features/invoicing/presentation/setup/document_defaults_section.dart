import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document_style.dart';
import '../widgets/field_group.dart';
import 'setup_cubit.dart';

/// What new documents start with, and how they look on paper.
class DocumentDefaultsSection extends StatelessWidget {
  const new({required this.profile, super.key});

  final BusinessProfile profile;

  static const _termOptions = [0, 7, 14, 30, 60];
  static const _validOptions = [14, 30, 60, 90];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SetupCubit>();

    String days(int d) =>
        d == 0 ? l10n.defaultsOnReceipt : l10n.defaultsDays(d);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FieldGroup(
          title: l10n.defaultsTitle,
          children: [
            _DaysRow(
              label: l10n.defaultsPaymentTerms,
              options: _termOptions,
              selected: profile.paymentTermsDays,
              name: days,
              onSelected: (d) =>
                  cubit.update((p) => p.copyWith(paymentTermsDays: d)),
            ),
            _DaysRow(
              label: l10n.defaultsEstimateValid,
              options: _validOptions,
              selected: profile.estimateValidDays,
              name: days,
              onSelected: (d) =>
                  cubit.update((p) => p.copyWith(estimateValidDays: d)),
            ),
            GroupTextField(
              label: l10n.defaultsInvoiceNotes,
              hint: l10n.defaultsInvoiceNotesHint,
              initial: profile.invoiceNotes,
              maxLines: 4,
              keyboardType: TextInputType.multiline,
              onChanged: (v) =>
                  cubit.update((p) => p.copyWith(invoiceNotes: v)),
            ),
            GroupTextField(
              label: l10n.defaultsEstimateNotes,
              hint: l10n.defaultsEstimateNotesHint,
              initial: profile.estimateNotes,
              maxLines: 4,
              keyboardType: TextInputType.multiline,
              onChanged: (v) =>
                  cubit.update((p) => p.copyWith(estimateNotes: v)),
            ),
          ],
        ),
        Space.gapLg,
        Padding(
          padding: const EdgeInsets.only(left: Space.xs, bottom: Space.sm),
          child: Text(
            l10n.styleTitle,
            style: context.text.labelLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
        ChoiceTiles<DocumentLayout>(
          options: DocumentLayout.values,
          selected: profile.layout,
          label: (layout) => switch (layout) {
            DocumentLayout.classic => l10n.styleClassic,
            DocumentLayout.bold => l10n.styleBold,
            DocumentLayout.minimal => l10n.styleMinimal,
          },
          onSelected: (layout) =>
              cubit.update((p) => p.copyWith(layout: layout)),
        ),
        if (profile.layout != DocumentLayout.minimal) ...[
          Space.gapMd,
          _AccentPicker(
            selected: profile.accentArgb,
            onSelected: (argb) =>
                cubit.update((p) => p.copyWith(accentArgb: argb)),
          ),
        ],
      ],
    );
  }
}

class _DaysRow extends StatelessWidget {
  const new({
    required this.label,
    required this.options,
    required this.selected,
    required this.name,
    required this.onSelected,
  });

  final String label;
  final List<int> options;
  final int selected;
  final String Function(int) name;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      Space.md,
      Space.sm + Space.xxs,
      Space.md,
      Space.sm + Space.xxs,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.text.labelMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        Space.gapSm,
        Wrap(
          spacing: Space.xs,
          runSpacing: Space.xs,
          children: [
            for (final d in {...options, selected}.toList()..sort())
              ChoiceChip(
                label: Text(name(d)),
                selected: d == selected,
                onSelected: (_) => onSelected(d),
              ),
          ],
        ),
      ],
    ),
  );
}

class _AccentPicker extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.styleAccent,
              style: context.text.labelMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
            Space.gapSm,
            Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              children: [
                for (final (i, argb) in DocumentAccents.all.indexed)
                  Semantics(
                    label: l10n.styleAccentNumber(i + 1),
                    selected: argb == selected,
                    button: true,
                    child: InkResponse(
                      onTap: () => onSelected(argb),
                      radius: 26,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Color(argb),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: argb == selected
                                ? context.colors.onSurface
                                : context.colors.surfaceContainerLowest,
                            width: 3,
                          ),
                        ),
                        child: argb == selected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 20,
                              )
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
