import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/features/invoicing/presentation/widgets/signature_pad.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('draws inside a scrolling page instead of scrolling it', (
    tester,
  ) async {
    final pad = SignaturePadController();
    addTearDown(pad.dispose);
    final scroll = ScrollController();
    addTearDown(scroll.dispose);

    await tester.pumpApp(
      Scaffold(
        body: ListView(
          controller: scroll,
          children: [
            const SizedBox(height: 100),
            SignaturePad(controller: pad, size: const Size(300, 200)),
            const SizedBox(height: 2000),
          ],
        ),
      ),
    );

    await tester.drag(find.byType(SignaturePad), const Offset(0, -120));
    await tester.pump();

    expect(pad.isEmpty, isFalse);
    expect(scroll.offset, 0);
  });
}
