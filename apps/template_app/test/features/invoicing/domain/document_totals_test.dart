import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/document_totals.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';

LineItem line(int qtyMilli, int priceMinor, {int tax = 1350}) => LineItem(
  description: 'Item',
  quantityMilli: qtyMilli,
  unitPriceMinor: priceMinor,
  taxRateBasisPoints: tax,
);

void main() {
  group('roundDiv', () {
    test('rounds half away from zero', () {
      expect(roundDiv(5, 10), 1);
      expect(roundDiv(4, 10), 0);
      expect(roundDiv(-5, 10), -1);
      expect(roundDiv(-4, 10), 0);
    });
  });

  group('LineItem.netMinor', () {
    test('multiplies fractional quantities in whole cents', () {
      expect(line(6000, 943).netMinor, 5658); // 6 m × €9.43
      expect(line(5500, 6000).netMinor, 33000); // 5.5 h × €60
      expect(line(333, 1000).netMinor, 333); // 0.333 × €10.00
    });
  });

  group('DocumentTotals', () {
    test('matches the estimate shown in the design', () {
      final totals = DocumentTotals.of([
        line(1000, 18500),
        line(6000, 943),
        line(5500, 6000),
        line(1000, 15200),
      ], depositPercent: 25);

      expect(totals.subtotalMinor, 72358);
      expect(totals.taxMinor, 9768);
      expect(totals.totalMinor, 82126);
      expect(totals.depositMinor, 20532);
    });

    test('works out VAT once per rate, not per line', () {
      // Per line, 23 % of 1 cent rounds to 0 four times = 0.
      // Per rate, 23 % of 4 cents = 0.92 → 1 cent, which is correct.
      final totals = DocumentTotals.of([
        for (var i = 0; i < 4; i++) line(1000, 1, tax: 2300),
      ]);
      expect(totals.taxLines.single.baseMinor, 4);
      expect(totals.taxMinor, 1); // 4 × 23 % = 0.92 → 1 cent
    });

    test('lists each rate separately, lowest first', () {
      final totals = DocumentTotals.of([
        line(1000, 10000, tax: 2300),
        line(1000, 10000, tax: 0),
        line(1000, 10000),
      ]);
      expect(totals.taxLines.map((t) => t.rateBasisPoints), [0, 1350, 2300]);
      expect(totals.chargedTax, hasLength(2));
      expect(totals.taxMinor, 1350 + 2300);
    });

    test('an empty document totals zero', () {
      final totals = DocumentTotals.of(const []);
      expect(totals.totalMinor, 0);
      expect(totals.taxLines, isEmpty);
    });
  });

  test('document numbers are padded and prefixed', () {
    expect(formatDocumentNumber('INV', 2027, 14), 'INV-2027-014');
    expect(formatDocumentNumber('EST', 2027, 1234), 'EST-2027-1234');
    expect(formatDocumentNumber('', 2027, 7), '2027-007');
  });

  test('a line discount comes off that line before VAT', () {
    const line = LineItem(
      description: 'Boiler service',
      quantityMilli: 2000,
      unitPriceMinor: 5000,
      taxRateBasisPoints: 2300,
      discountBasisPoints: 1000,
    );
    expect(line.grossMinor, 10000);
    expect(line.discountMinor, 1000);
    expect(line.netMinor, 9000);
    final totals = DocumentTotals.of(const [line]);
    expect(totals.subtotalMinor, 9000);
    expect(totals.taxMinor, 2070);
  });

  group('discount', () {
    test('comes off each VAT base before VAT is worked out', () {
      final totals = DocumentTotals.of([
        line(1000, 10000),
        line(1000, 5000, tax: 2300),
      ], discountBasisPoints: 1000);

      expect(totals.subtotalMinor, 15000);
      expect(totals.discountMinor, 1500);
      expect(totals.netMinor, 13500);
      expect(totals.taxLines.map((t) => t.baseMinor), [9000, 4500]);
      // 13.5 % of 9000 = 1215, 23 % of 4500 = 1035.
      expect(totals.taxMinor, 2250);
      expect(totals.totalMinor, 15750);
    });

    test('the deposit is taken from the discounted total', () {
      final totals = DocumentTotals.of(
        [line(1000, 10000, tax: 0)],
        discountBasisPoints: 2000,
        depositPercent: 50,
      );

      expect(totals.totalMinor, 8000);
      expect(totals.depositMinor, 4000);
    });
  });

  group('withholding (IRPF)', () {
    test('is worked out on the net and taken off what the client pays', () {
      // A Spanish autónomo: 1000 net, IVA 21 %, IRPF 15 %.
      final totals = DocumentTotals.of([
        line(1000, 100000, tax: 2100),
      ], withholdingBasisPoints: 1500);

      expect(totals.netMinor, 100000);
      expect(totals.taxMinor, 21000);
      expect(totals.grossMinor, 121000);
      expect(totals.withholdingMinor, 15000);
      expect(totals.totalMinor, 106000);
    });

    test('follows the discount, and the deposit follows the total', () {
      final totals = DocumentTotals.of(
        [line(1000, 10000, tax: 2100)],
        discountBasisPoints: 1000,
        withholdingBasisPoints: 700,
        depositPercent: 50,
      );

      expect(totals.netMinor, 9000);
      expect(totals.withholdingMinor, 630);
      // 9000 + 1890 IVA − 630 IRPF.
      expect(totals.totalMinor, 10260);
      expect(totals.depositMinor, 5130);
    });

    test('a balance and payments use the amount after withholding', () {
      final doc = Document(
        id: 'i1',
        kind: DocumentKind.invoice,
        number: 'FAC-2027-001',
        status: DocumentStatus.sent,
        issueDate: DateTime.utc(2027),
        dueDate: DateTime.utc(2027),
        currencyCode: 'EUR',
        lines: [line(1000, 100000, tax: 2100)],
        withholdingBasisPoints: 1500,
        createdAt: DateTime.utc(2027),
        updatedAt: DateTime.utc(2027),
      );

      expect(doc.balanceMinor, 106000);
    });

    test('a draft allows 0 to 50 %', () {
      DocumentDraft draft(int bp) => DocumentDraft(
        kind: DocumentKind.invoice,
        clientId: 'c',
        issueDate: DateTime.utc(2027),
        dueDate: DateTime.utc(2027),
        lines: [line(1000, 100)],
        withholdingBasisPoints: bp,
      );

      expect(draft(1500).validate(), isNull);
      expect(
        draft(6000).validate()?.fieldErrors,
        containsPair('withholding', DocumentDraft.withholdingOutOfRange),
      );
    });
  });

  group('prices that include VAT', () {
    test('take the VAT out instead of adding it on', () {
      final totals = DocumentTotals.of([
        line(1000, 11900, tax: 1900),
        line(2000, 535, tax: 700),
      ], pricesIncludeTax: true);

      // 119.00 at 19 % holds 19.00; 2 × 5.35 = 10.70 at 7 % holds 0.70.
      expect(totals.taxLines.map((t) => t.taxMinor), [70, 1900]);
      expect(totals.taxLines.map((t) => t.baseMinor), [1000, 10000]);
      expect(totals.netMinor, 11000);
      expect(totals.totalMinor, 12970);
      expect(totals.subtotalMinor, 12970);
    });

    test('the total is always the prices shown, even when cents round', () {
      final totals = DocumentTotals.of([
        line(1000, 999, tax: 2100),
        line(3000, 333, tax: 2100),
      ], pricesIncludeTax: true);

      expect(totals.totalMinor, 999 + 999);
      expect(totals.netMinor + totals.taxMinor, totals.totalMinor);
    });

    test('a discount comes off the prices, VAT taken out after', () {
      final totals = DocumentTotals.of(
        [line(1000, 12100, tax: 2100)],
        pricesIncludeTax: true,
        discountBasisPoints: 1000,
      );

      expect(totals.discountMinor, 1210);
      expect(totals.totalMinor, 10890);
      expect(totals.taxMinor, 1890);
      expect(totals.netMinor, 9000);
    });

    test('labour shows its net and VAT apart', () {
      final totals = DocumentTotals.of(const [
        LineItem(
          description: 'Work',
          quantityMilli: 1000,
          unitPriceMinor: 11900,
          taxRateBasisPoints: 1900,
          isLabour: true,
        ),
      ], pricesIncludeTax: true);

      expect(totals.labourNetMinor, 10000);
      expect(totals.labourTaxMinor, 1900);
    });
  });
}
