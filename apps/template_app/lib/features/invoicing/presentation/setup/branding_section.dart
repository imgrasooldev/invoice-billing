import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';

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
  static const _strokeWidth = 3.0;

  final List<List<Offset>> _strokes = [];

  bool get _isEmpty => _strokes.every((s) => s.length < 2);

  Future<Uint8List?> _export() async {
    const scale = 2.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)..scale(scale);
    _SignaturePainter(_strokes, ink: Colors.black).paint(canvas, _size);
    final image = await recorder.endRecording().toImage(
      (_size.width * scale).round(),
      (_size.height * scale).round(),
    );
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data?.buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.brandingSignatureTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _size.width,
            height: _size.height,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: context.colors.outlineVariant),
              borderRadius: Corners.smBorder,
            ),
            child: ClipRect(
              child: GestureDetector(
                onPanStart: (d) =>
                    setState(() => _strokes.add([d.localPosition])),
                onPanUpdate: (d) =>
                    setState(() => _strokes.last.add(d.localPosition)),
                child: CustomPaint(
                  size: _size,
                  painter: _SignaturePainter(_strokes, ink: Colors.black),
                ),
              ),
            ),
          ),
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
          onPressed: _isEmpty ? null : () => setState(_strokes.clear),
          child: Text(l10n.brandingSignatureClear),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: _isEmpty
              ? null
              : () async {
                  final navigator = Navigator.of(context);
                  final png = await _export();
                  navigator.pop(png);
                },
          child: Text(l10n.actionDone),
        ),
      ],
    );
  }
}

class _SignaturePainter extends CustomPainter {
  const new(this.strokes, {required this.ink});

  final List<List<Offset>> strokes;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ink
      ..strokeWidth = _SignatureDialogState._strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final stroke in strokes) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final point in stroke.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_SignaturePainter old) => true;
}
