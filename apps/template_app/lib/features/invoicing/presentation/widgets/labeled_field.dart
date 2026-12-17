import 'package:material_ui/material_ui.dart';

/// A text field that owns its controller, so state rebuilds never move the
/// caret. Give it a new `key` to reset it to a new [initial] value.
class LabeledField extends StatefulWidget {
  const new({
    required this.label,
    required this.initial,
    required this.onChanged,
    this.errorText,
    this.helper,
    this.prefix,
    this.suffix,
    this.maxLines = 1,
    this.keyboardType,
    this.autofillHints,
    this.autofocus = false,
    this.textInputAction,
    super.key,
  });

  final String label;
  final String initial;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final String? helper;
  final String? prefix;
  final String? suffix;
  final int maxLines;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final bool autofocus;
  final TextInputAction? textInputAction;

  @override
  State<LabeledField> createState() => _LabeledFieldState();
}

class _LabeledFieldState extends State<LabeledField> {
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
    maxLines: widget.maxLines,
    autofocus: widget.autofocus,
    keyboardType: widget.keyboardType,
    autofillHints: widget.autofillHints,
    textInputAction: widget.textInputAction,
    textCapitalization:
        widget.keyboardType == null || widget.keyboardType == TextInputType.text
        ? TextCapitalization.sentences
        : TextCapitalization.none,
    decoration: InputDecoration(
      labelText: widget.label,
      helperText: widget.helper,
      helperMaxLines: 2,
      errorText: widget.errorText,
      prefixText: widget.prefix,
      suffixText: widget.suffix,
    ),
  );
}
