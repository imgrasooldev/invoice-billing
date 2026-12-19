import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart' show EagerGestureRecognizer;
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

/// The strokes drawn on a [SignaturePad], and the PNG made from them.
class SignaturePadController extends ChangeNotifier {
  final List<List<Offset>> _strokes = [];

  List<List<Offset>> get strokes => _strokes;

  bool get isEmpty => _strokes.every((s) => s.length < 2);

  void _start(Offset at) {
    _strokes.add([at]);
    notifyListeners();
  }

  void _extend(Offset to) {
    if (_strokes.isEmpty) return;
    _strokes.last.add(to);
    notifyListeners();
  }

  void clear() {
    _strokes.clear();
    notifyListeners();
  }

  /// Black ink on a transparent background, at twice [size].
  Future<Uint8List?> toPng(Size size) async {
    const scale = 2.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)..scale(scale);
    SignaturePainter(_strokes, ink: Colors.black).paint(canvas, size);
    final image = await recorder.endRecording().toImage(
      (size.width * scale).round(),
      (size.height * scale).round(),
    );
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data?.buffer.asUint8List();
  }
}

/// A white box to sign in with a finger.
class SignaturePad extends StatelessWidget {
  const new({required this.controller, required this.size, super.key});

  final SignaturePadController controller;
  final Size size;

  @override
  Widget build(BuildContext context) => Container(
    width: size.width,
    height: size.height,
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: context.colors.outlineVariant),
      borderRadius: Corners.smBorder,
    ),
    child: ClipRect(
      // Claims every touch at once, so a page that scrolls around the pad
      // never takes the stroke; raw pointer events draw it.
      child: RawGestureDetector(
        gestures: {
          EagerGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
                EagerGestureRecognizer.new,
                (_) {},
              ),
        },
        child: Listener(
          onPointerDown: (e) => controller._start(e.localPosition),
          onPointerMove: (e) => controller._extend(e.localPosition),
          child: ListenableBuilder(
            listenable: controller,
            builder: (_, _) => CustomPaint(
              size: size,
              painter: SignaturePainter(controller.strokes, ink: Colors.black),
            ),
          ),
        ),
      ),
    ),
  );
}

class SignaturePainter extends CustomPainter {
  const new(this.strokes, {required this.ink});

  static const strokeWidth = 3.0;

  final List<List<Offset>> strokes;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ink
      ..strokeWidth = strokeWidth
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
  bool shouldRepaint(SignaturePainter old) => true;
}
