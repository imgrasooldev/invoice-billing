import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../widgets/signature_pad.dart';

/// Logo and signature for the documents.
///
/// The logo comes through the system picker (no storage permission); the
/// signature is drawn on screen. Both are stored as small PNGs.
class BrandingSection extends StatelessWidget {
  const new({
    required this.logo,
    required this.signature,
    required this.onLogo,
    required this.onSignature,
    super.key,
  });

  final Uint8List? logo;
  final Uint8List? signature;

  /// Null removes the logo.
  final ValueChanged<Uint8List?> onLogo;

  /// Null removes the signature.
  final ValueChanged<Uint8List?> onSignature;

  /// Longest side of a stored logo, in pixels: sharp in print, small on disk.
  static const logoMaxSide = 600;

  Future<void> _pickLogo(BuildContext context) async {
    final picked = await FilePicker.pickFile(type: FileType.image);
    if (picked == null) return;
    final png = await _shrinkToPng(await picked.readAsBytes());
    if (png != null) {
      onLogo(png);
    } else if (context.mounted) {
      context.showMessage(context.l10n.brandingLogoUnreadable, isError: true);
    }
  }

  static Future<Uint8List?> _shrinkToPng(Uint8List bytes) async {
    try {
      final probe = await ui.instantiateImageCodec(bytes);
      final first = (await probe.getNextFrame()).image;
      final wide = first.width >= first.height;
      final tooBig = (wide ? first.width : first.height) > logoMaxSide;
      first.dispose();
      final codec = await ui.instantiateImageCodec(
        bytes,
        targetWidth: tooBig && wide ? logoMaxSide : null,
        targetHeight: tooBig && !wide ? logoMaxSide : null,
      );
      final image = (await codec.getNextFrame()).image;
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return data?.buffer.asUint8List();
    } on Object {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget preview(Uint8List? png, IconData icon) => Container(
      width: 72,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: Corners.smBorder,
      ),
      child: png == null
          ? Icon(icon, color: context.colors.onSurfaceVariant)
          : Padding(
              padding: const EdgeInsets.all(Space.xs),
              child: Image.memory(png, fit: BoxFit.contain),
            ),
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ListTile(
            leading: preview(logo, Icons.image_outlined),
            title: Text(l10n.brandingLogo),
            subtitle: Text(l10n.brandingLogoHint),
            trailing: logo == null
                ? null
                : IconButton(
                    tooltip: l10n.actionDelete,
                    icon: const Icon(Icons.close),
                    onPressed: () => onLogo(null),
                  ),
            onTap: () => unawaited(_pickLogo(context)),
          ),
          const Divider(height: 1),
          ListTile(
            leading: preview(signature, Icons.draw_outlined),
            title: Text(l10n.brandingSignature),
            subtitle: Text(l10n.brandingSignatureHint),
            trailing: signature == null
                ? null
                : IconButton(
                    tooltip: l10n.actionDelete,
                    icon: const Icon(Icons.close),
                    onPressed: () => onSignature(null),
                  ),
            onTap: () async {
              final drawn = await showDialog<Uint8List>(
                context: context,
                builder: (_) => const _SignatureDialog(),
              );
              if (drawn != null) onSignature(drawn);
            },
          ),
        ],
      ),
    );
  }
}

class _SignatureDialog extends StatefulWidget {
  const new();

  @override
  State<_SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<_SignatureDialog> {
  static const _size = Size(320, 160);

  final _pad = SignaturePadController();

  @override
  void dispose() {
    _pad.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: _pad,
      builder: (context, _) => AlertDialog(
        title: Text(l10n.brandingSignatureTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SignaturePad(controller: _pad, size: _size),
            Space.gapSm,
            Text(
              l10n.brandingSignatureDrawHint,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: _pad.isEmpty ? null : _pad.clear,
            child: Text(l10n.brandingSignatureClear),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            onPressed: _pad.isEmpty
                ? null
                : () async {
                    final navigator = Navigator.of(context);
                    final png = await _pad.toPng(_size);
                    navigator.pop(png);
                  },
            child: Text(l10n.actionDone),
          ),
        ],
      ),
    );
  }
}
