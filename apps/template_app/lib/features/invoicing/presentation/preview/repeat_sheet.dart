import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/document.dart';

const _choices = [0, 1, 3, 12];

String repeatName(BuildContext context, int months) {
  final l10n = context.l10n;
  return switch (months) {
    0 => l10n.repeatOff,
    1 => l10n.repeatMonthly,
    3 => l10n.repeatQuarterly,
    12 => l10n.repeatYearly,
    _ => l10n.repeatEveryMonths(months),
  };
}

/// How often to bill this client again. Returns months (0 = stop).
Future<int?> showRepeatSheet(
  BuildContext context,
  Document invoice,
) => showModalBottomSheet<int>(
  context: context,
  useSafeArea: true,
  builder: (context) {
    final l10n = context.l10n;
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.only(bottom: Space.lg),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.xs),
          child: Text(l10n.repeatTitle, style: context.text.titleLarge),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.md),
          child: Text(
            l10n.repeatHint,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
        for (final months in _choices)
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: Space.lg),
            title: Text(repeatName(context, months)),
            trailing: months == invoice.repeatMonths
                ? Icon(Icons.check, color: context.colors.primary)
                : null,
            selected: months == invoice.repeatMonths,
            onTap: () => Navigator.of(context).pop(months),
          ),
      ],
    );
  },
);
