import 'dart:typed_data';

import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/document.dart';
import '../format/amounts.dart';
import '../widgets/field_group.dart';
import '../widgets/signature_pad.dart';

/// What the client gave: their signature and printed name.
typedef ClientSignature = ({Uint8List png, String name});

/// Hands the phone to the client: they read what they accept, type their
/// name and sign with a finger. Nothing leaves the phone.
Future<ClientSignature?> showSignEstimatePage(
  BuildContext context,
  Document estimate,
) => Navigator.of(context).push<ClientSignature>(
  MaterialPageRoute(
    fullscreenDialog: true,
    builder: (_) => _SignEstimatePage(estimate: estimate),
  ),
);

class _SignEstimatePage extends StatefulWidget {
  const new({required this.estimate});

  final Document estimate;

  @override
  State<_SignEstimatePage> createState() => _SignEstimatePageState();
}

class _SignEstimatePageState extends State<_SignEstimatePage> {
  final _pad = SignaturePadController();
  late String _name = widget.estimate.clientName;
  bool _saving = false;

  @override
  void dispose() {
    _pad.dispose();
    super.dispose();
  }

  bool get _ready => !_pad.isEmpty && _name.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final doc = widget.estimate;
    final total = Amounts.money(doc.totals.totalMinor, doc.currencyCode);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.signTitle)),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _pad,
          builder: (context, _) => LayoutBuilder(
            builder: (context, constraints) {
              final width =
                  (constraints.maxWidth.clamp(0, maxContentWidth) as double) -
                  Space.lg * 2;
              final size = Size(width, 200);
              return ListView(
                padding: const EdgeInsets.all(Space.lg),
                children: [
                  Text(
                    l10n.signStatement(doc.number, total),
                    style: context.text.titleMedium,
                  ),
                  Space.gapLg,
                  FieldGroup(
                    children: [
                      GroupTextField(
                        label: l10n.signName,
                        initial: _name,
                        textCapitalization: TextCapitalization.words,
                        onChanged: (v) => setState(() => _name = v),
                      ),
                    ],
                  ),
                  Space.gapLg,
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.signHere,
                          style: context.text.labelLarge?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _pad.isEmpty ? null : _pad.clear,
                        child: Text(l10n.brandingSignatureClear),
                      ),
                    ],
                  ),
                  Space.gapXs,
                  Center(
                    child: SignaturePad(controller: _pad, size: size),
                  ),
                  Space.gapXl,
                  AppButton(
                    label: l10n.signAccept,
                    icon: Icons.check,
                    expand: true,
                    isLoading: _saving,
                    onPressed: !_ready
                        ? null
                        : () async {
                            setState(() => _saving = true);
                            final navigator = Navigator.of(context);
                            final png = await _pad.toPng(size);
                            if (png == null) {
                              setState(() => _saving = false);
                              return;
                            }
                            navigator.pop((png: png, name: _name.trim()));
                          },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
