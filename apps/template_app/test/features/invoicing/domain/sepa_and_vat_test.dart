import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/invoicing/data/local/line_items_codec.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/document_totals.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';
import 'package:template_app/features/invoicing/domain/entities/sepa_payment.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';

void main() {
  group('IBAN', () {
    test('accepts a real IBAN with spaces and lower case', () {
      expect(Iban.isValid('de89 3704 0044 0532 0130 00'), isTrue);
      expect(Iban.isValid('IE29AIBK93115212345678'), isTrue);
    });

    test('rejects a typing mistake and nonsense', () {
      expect(Iban.isValid('DE89370400440532013001'), isFalse);
      expect(Iban.isValid('hello'), isFalse);
      expect(Iban.isValid(''), isFalse);
    });

    test('prints in groups of four', () {
      expect(
        Iban.format('de89370400440532013000'),
        'DE89 3704 0044 0532 0130 00',
      );
    });

    test('BIC may be empty, else 8 or 11 characters', () {
      expect(Bic.isValid(''), isTrue);
      expect(Bic.isValid('COBADEFF'), isTrue);
      expect(Bic.isValid('cobadeffxxx'), isTrue);
      expect(Bic.isValid('COBA'), isFalse);
    });
  });

  group('SEPA QR (EPC069-12)', () {
    test('lays out the fields in order', () {
      final payload = SepaQr.payload(
        name: 'Müller Sanitär',
        iban: 'de89 3704 0044 0532 0130 00',
        bic: 'cobadeffxxx',
        currencyCode: 'EUR',
        amountMinor: 123456,
        remittance: 'RE-2027-014',
      );
      expect(
        payload,
        'BCD\n002\n1\nSCT\nCOBADEFFXXX\nMüller Sanitär\n'
        'DE89370400440532013000\nEUR1234.56\n\n\nRE-2027-014',
      );
    });

    test('pads cents', () {
      final payload = SepaQr.payload(
        name: 'A',
        iban: 'DE89370400440532013000',
        currencyCode: 'EUR',
        amountMinor: 1005,
        remittance: 'X',
      );
      expect(payload!.split('\n')[7], 'EUR10.05');
    });

    test('none for other currencies, bad IBANs or nothing owed', () {
      String? make({
        String currency = 'EUR',
        String iban = 'DE89370400440532013000',
        int amount = 100,
      }) => SepaQr.payload(
        name: 'A',
        iban: iban,
        currencyCode: currency,
        amountMinor: amount,
        remittance: 'X',
      );
      expect(make(currency: 'GBP'), isNull);
      expect(make(iban: 'DE00370400440532013000'), isNull);
      expect(make(amount: 0), isNull);
      expect(make(amount: SepaQr.maxMinor + 1), isNull);
    });
  });

  group('no-VAT note', () {
    const base = BusinessProfile(
      name: 'Müller',
      countryCode: 'DE',
      currencyCode: 'EUR',
      trade: Trade.plumber,
    );

    test('uses the country wording by default', () {
      expect(base.vatExemptionText, contains('§ 19 UStG'));
      expect(
        base.copyWith(countryCode: 'FR').vatExemptionText,
        'TVA non applicable, art. 293 B du CGI.',
      );
      expect(base.copyWith(countryCode: 'IE').vatExemptionText, isEmpty);
    });

    test('own wording wins; none once VAT registered', () {
      expect(
        base.copyWith(vatExemptionNote: 'No VAT').vatExemptionText,
        'No VAT',
      );
      expect(
        base
            .copyWith(vatRegistered: true, vatNumber: 'DE123456789')
            .vatExemptionText,
        isEmpty,
      );
    });

    test('a wrong IBAN or BIC is a field error; empty is fine', () {
      expect(base.validate(), isNull);
      final errors = base
          .copyWith(iban: 'DE00 1234', bic: 'XX')
          .validate()!
          .fieldErrors;
      expect(errors['iban'], BusinessProfile.ibanInvalid);
      expect(errors['bic'], BusinessProfile.bicInvalid);
    });
  });

  group('labour (§ 35a)', () {
    const labour = LineItem(
      description: 'Labour',
      quantityMilli: 2000,
      unitPriceMinor: 6000,
      taxRateBasisPoints: 1900,
      unit: 'h',
      isLabour: true,
    );
    const pipe = LineItem(
      description: 'Pipe',
      quantityMilli: 1000,
      unitPriceMinor: 10000,
      taxRateBasisPoints: 1900,
    );

    test('labour share after the document discount, with its VAT', () {
      final totals = DocumentTotals.of(const [
        labour,
        pipe,
      ], discountBasisPoints: 1000);
      expect(totals.labourNetMinor, 10800);
      expect(totals.labourTaxMinor, 2052);
      expect(totals.labourMinor, 12852);
    });

    test('nothing when no line is labour', () {
      expect(DocumentTotals.of(const [pipe]).labourMinor, 0);
    });

    test('hours count as work time', () {
      expect(LineItem.isTimeUnit(' Std '), isTrue);
      expect(LineItem.isTimeUnit('m'), isFalse);
    });

    test('survives storage', () {
      final back = LineItemsCodec.decode(
        LineItemsCodec.encode(const [labour, pipe]),
      );
      expect(back, const [labour, pipe]);
    });
  });
}
