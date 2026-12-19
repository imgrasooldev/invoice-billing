import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A white card of related fields with hairlines between them, the way
/// iOS Settings and Stripe group a form: calm, scannable, thumb-sized.
class FieldGroup extends StatelessWidget {
  const new({required this.children, this.title, this.footer, super.key});

  final List<Widget> children;

  /// Small heading above the card.
  final String? title;

  /// Muted note under the card.
  final String? footer;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (final (i, child) in children.indexed) {
      if (i > 0) {
        rows.add(
          const Divider(indent: Space.md, endIndent: Space.md, height: 1),
        );
      }
      rows.add(child);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title case final title?)
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.xs, 0, Space.xs, Space.sm),
            child: Text(
              title,
              style: context.text.labelLarge?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(mainAxisSize: MainAxisSize.min, children: rows),
        ),
        if (footer case final footer?)
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.xs, Space.sm, Space.xs, 0),
            child: Text(
              footer,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

/// A text field inside a [FieldGroup]: small label on top, the value in
/// semi-bold below, no box of its own. Owns its controller, so rebuilds
/// never move the caret; give it a new `key` to reset it.
class GroupTextField extends StatefulWidget {
  const new({
    required this.label,
    required this.initial,
    required this.onChanged,
    this.hint,
    this.errorText,
    this.prefix,
    this.suffix,
    this.maxLines = 1,
    this.keyboardType,
    this.autofillHints,
    this.autofocus = false,
    this.textInputAction,
    this.textCapitalization,
    super.key,
  });

  final String label;
  final String initial;
  final ValueChanged<String> onChanged;
  final String? hint;
  final String? errorText;
  final String? prefix;
  final String? suffix;
  final int maxLines;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final bool autofocus;
  final TextInputAction? textInputAction;
  final TextCapitalization? textCapitalization;

  @override
  State<GroupTextField> createState() => _GroupTextFieldState();
}

class _GroupTextFieldState extends State<GroupTextField> {
  late final _controller = TextEditingController(text: widget.initial);
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final error = widget.errorText;
    final labelColor = error != null
        ? context.colors.error
        : context.colors.onSurfaceVariant;
    final valueStyle = context.text.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
    );
    // One semantics node for label and field: screen readers hear the
    // label with the field, and the whole row counts as the tap target.
    return MergeSemantics(
      child: InkWell(
        // The whole row focuses the field: a bigger target than the text.
        onTap: _focus.requestFocus,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.md,
            Space.sm + Space.xxs,
            Space.md,
            Space.sm + Space.xxs,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.label,
                style: context.text.labelMedium?.copyWith(color: labelColor),
              ),
              TextField(
                controller: _controller,
                focusNode: _focus,
                onChanged: widget.onChanged,
                maxLines: widget.maxLines,
                minLines: 1,
                autofocus: widget.autofocus,
                keyboardType: widget.keyboardType,
                autofillHints: widget.autofillHints,
                textInputAction: widget.textInputAction,
                textCapitalization:
                    widget.textCapitalization ??
                    (widget.keyboardType == null ||
                            widget.keyboardType == TextInputType.text ||
                            widget.keyboardType == TextInputType.multiline
                        ? TextCapitalization.sentences
                        : TextCapitalization.none),
                style: valueStyle,
                decoration: InputDecoration(
                  isDense: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.only(top: Space.xs),
                  hintText: widget.hint,
                  // Lighter and thinner than a typed value, so an example
                  // never looks filled in.
                  hintStyle: valueStyle?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: context.colors.onSurfaceVariant.withValues(
                      alpha: 0.6,
                    ),
                  ),
                  prefixText: widget.prefix,
                  prefixStyle: valueStyle,
                  suffixText: widget.suffix,
                  suffixStyle: valueStyle?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
              if (error != null)
                Padding(
                  padding: const EdgeInsets.only(top: Space.xs),
                  child: Text(
                    error,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.error,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A row with a label on the left and a value (or any widget) on the
/// right; tappable when [onTap] is set.
class GroupTile extends StatelessWidget {
  const new({
    required this.label,
    this.value,
    this.trailing,
    this.leading,
    this.onTap,
    super.key,
  });

  final String label;
  final String? value;
  final Widget? trailing;
  final Widget? leading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.md),
        child: Row(
          children: [
            if (leading case final leading?) ...[leading, Space.gapMd],
            Expanded(child: Text(label, style: context.text.bodyLarge)),
            if (value case final value?)
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            if (trailing case final trailing?) ...[Space.gapSm, trailing],
            if (onTap != null && trailing == null) ...[
              Space.gapXs,
              Icon(Icons.chevron_right, color: context.colors.onSurfaceVariant),
            ],
          ],
        ),
      ),
    ),
  );
}

/// An on/off row inside a [FieldGroup].
class GroupSwitch extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    required this.onChanged,
    this.hint,
    super.key,
  });

  final String label;
  final String? hint;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.sm,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: context.text.bodyLarge),
                  if (hint case final hint?)
                    Text(
                      hint,
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            Space.gapSm,
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    ),
  );
}

/// Choice tiles in a two-column grid: big, obvious, one tap.
class ChoiceTiles<T> extends StatelessWidget {
  const new({
    required this.options,
    required this.selected,
    required this.label,
    required this.onSelected,
    super.key,
  });

  final List<T> options;
  final T selected;
  final String Function(T option) label;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = (constraints.maxWidth - Space.sm) / 2;
      return Wrap(
        spacing: Space.sm,
        runSpacing: Space.sm,
        children: [
          for (final option in options)
            SizedBox(
              width: width,
              child: _ChoiceTile(
                label: label(option),
                selected: option == selected,
                onTap: () => onSelected(option),
              ),
            ),
        ],
      );
    },
  );
}

class _ChoiceTile extends StatelessWidget {
  const new({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bg = selected ? colors.inverseSurface : colors.surfaceContainerLowest;
    final ink = selected ? colors.onInverseSurface : colors.onSurface;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          side: BorderSide(
            color: selected ? colors.inverseSurface : colors.outlineVariant,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 56,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.md),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleSmall?.copyWith(
                        color: ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (selected) Icon(Icons.check, size: 20, color: ink),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Fields side by side inside a [FieldGroup], with a hairline between them
/// (quantity | unit, price | VAT). [flex] gives each one's share.
class GroupRow extends StatelessWidget {
  const new({required this.children, this.flex, super.key});

  final List<Widget> children;
  final List<int>? flex;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const VerticalDivider(width: 1),
          Expanded(flex: flex?[i] ?? 1, child: child),
        ],
      ],
    ),
  );
}
