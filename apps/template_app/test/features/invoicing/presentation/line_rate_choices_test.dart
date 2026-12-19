import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';
import 'package:template_app/features/invoicing/presentation/editor/line_item_sheet.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('a rate chip sets the line rate and shows it in the field', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    LineSheetResult? result;

    await tester.pumpApp(
      Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () async => result = await showLineItemSheet(
              context,
              line: const LineItem(
                description: 'Tiling',
                quantityMilli: 1000,
                unitPriceMinor: 10000,
                taxRateBasisPoints: 1900,
              ),
              currencyCode: 'EUR',
              showTax: true,
              countryCode: 'DE',
            ),
            child: const Text('open'),
          ),
        ),
      ),
      locale: const Locale('de'),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(ChoiceChip, '19 %'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, '7 %'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, '0 %'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, '7 %'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '7'), findsOneWidget);

    final done = find.byType(FilledButton).last;
    await tester.ensureVisible(done);
    await tester.tap(done);
    await tester.pumpAndSettle();
    expect(result?.line.taxRateBasisPoints, 700);
  });

  testWidgets('no chips where the country has no usual rates', (tester) async {
    await tester.pumpApp(
      Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => showLineItemSheet(
              context,
              line: const LineItem(
                description: 'Repair',
                quantityMilli: 1000,
                unitPriceMinor: 10000,
                taxRateBasisPoints: 0,
              ),
              currencyCode: 'USD',
              showTax: true,
              countryCode: 'US',
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(ChoiceChip), findsNothing);
    expect(find.text('Tax'), findsOneWidget);
  });
}
