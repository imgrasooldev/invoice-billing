import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';
import 'package:template_app/features/invoicing/domain/entities/payment.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/presentation/pdf/document_pdf.dart';
import 'package:template_app/features/invoicing/presentation/pdf/factur_x.dart';

/// Text of the first `<ram:tag>` (or the n-th) in [xml].
String? _value(String xml, String tag, [int index = 0]) {
  final all = RegExp('<ram:$tag(?: [^>]*)?>([^<]*)</ram:$tag>')
      .allMatches(xml)
      .toList();
  return index < all.length ? all[index].group(1) : null;
}

const _labels = PdfLabels(
  title: 'Rechnung',
  number: 'Nr.',
  issued: 'Datum',
  due: 'Fällig',
  billTo: 'An',
  description: 'Beschreibung',
  quantity: 'Menge',
  unitPrice: 'Preis',
  amount: 'Betrag',
  subtotal: 'Zwischensumme',
  discount: 'Rabatt',
  vat: 'MwSt.',
  total: 'Gesamt',
  deposit: 'Anzahlung',
  vatNumber: 'USt-IdNr.',
  reverseCharge: 'Steuerschuldnerschaft des Leistungsempfängers',
  paymentDetails: 'Bankverbindung',
  footer: 'TradeBill',
  signature: 'Unterschrift',
);

void main() {
  final day = DateTime.utc(2027, 3, 5);
  const seller = BusinessProfile(
    name: 'Becker Haustechnik',
    countryCode: 'DE',
    currencyCode: 'EUR',
    trade: Trade.plumber,
    defaultTaxRateBasisPoints: 1900,
    vatRegistered: true,
    vatNumber: 'DE 123456789',
    address: 'Lindenstraße 12\n10115 Berlin',
    email: 'info@becker.example',
    iban: 'DE89 3704 0044 0532 0130 00',
  );

  Document invoice({
    List<LineItem>? lines,
    int discountBasisPoints = 0,
    String clientVat = '',
    String clientAddress = 'Gartenweg 3, 80331 München',
    DocumentKind kind = DocumentKind.invoice,
    List<Payment> payments = const [],
    String notes = '',
    int withholdingBasisPoints = 0,
    bool pricesIncludeTax = false,
  }) => Document(
    id: 'd1',
    kind: kind,
    number: 'RE-2027-004',
    status: DocumentStatus.sent,
    issueDate: day,
    dueDate: day.add(const Duration(days: 14)),
    currencyCode: 'EUR',
    clientName: 'Thomas Wagner & Söhne',
    clientAddress: clientAddress,
    clientVatNumber: clientVat,
    notes: notes,
    discountBasisPoints: discountBasisPoints,
    withholdingBasisPoints: withholdingBasisPoints,
    pricesIncludeTax: pricesIncludeTax,
    payments: payments,
    lines:
        lines ??
        const [
          LineItem(
            description: 'Arbeitszeit',
            quantityMilli: 2500,
            unitPriceMinor: 6500,
            taxRateBasisPoints: 1900,
            unit: 'h',
            isLabour: true,
          ),
          LineItem(
            description: 'Mischbatterie',
            quantityMilli: 1000,
            unitPriceMinor: 8999,
            taxRateBasisPoints: 1900,
            discountBasisPoints: 1000,
          ),
          LineItem(
            description: 'Fachbuch',
            quantityMilli: 2000,
            unitPriceMinor: 1250,
            taxRateBasisPoints: 700,
          ),
        ],
    createdAt: day,
    updatedAt: day,
  );

  test('a standard German invoice: header, parties and totals', () {
    final doc = invoice(discountBasisPoints: 500);
    final xml = FacturX.build(document: doc, profile: seller);
    final totals = doc.totals;

    expect(xml, startsWith('<?xml version="1.0" encoding="UTF-8"?>'));
    expect(xml, contains('<ram:ID>urn:cen.eu:en16931:2017</ram:ID>'));
    expect(_value(xml, 'ID', 1), 'RE-2027-004');
    expect(_value(xml, 'TypeCode'), '380');
    expect(xml, contains('format="102">20270305<'));

    // Three lines; hours become HUR, the line discount is an allowance.
    expect(xml, contains('unitCode="HUR">2.500<'));
    expect(xml, contains('unitCode="C62">1.000<'));
    expect(_value(xml, 'LineTotalAmount'), '162.50');
    expect(_value(xml, 'LineTotalAmount', 1), '80.99');

    // Seller and buyer with addresses split into postcode and city.
    expect(xml, contains('<ram:PostcodeCode>10115</ram:PostcodeCode>'));
    expect(xml, contains('<ram:CityName>Berlin</ram:CityName>'));
    expect(xml, contains('<ram:LineOne>Lindenstra&#xDF;e 12</ram:LineOne>'));
    expect(xml, contains('<ram:PostcodeCode>80331</ram:PostcodeCode>'));
    expect(xml, contains('<ram:LineOne>Gartenweg 3</ram:LineOne>'));
    expect(xml, contains('<ram:ID schemeID="VA">DE123456789</ram:ID>'));
    expect(xml, contains('Thomas Wagner &amp; S&#xF6;hne'));
    expect(xml.codeUnits.every((c) => c < 0x80), isTrue);
    expect(xml, contains('<ram:IBANID>DE89370400440532013000</ram:IBANID>'));
    // Seller contact and a service date: no empty elements left.
    expect(
      xml,
      contains(
        [
          '<ram:DefinedTradeContact>',
          '<ram:PersonName>Becker Haustechnik</ram:PersonName>',
          '<ram:EmailURIUniversalCommunication>',
          '<ram:URIID>info@becker.example</ram:URIID>',
        ].join(),
      ),
    );
    expect(
      xml,
      contains(
        '<ram:ActualDeliverySupplyChainEvent><ram:OccurrenceDateTime>'
        '<udt:DateTimeString format="102">20270305</udt:DateTimeString>',
      ),
    );
    expect(xml, isNot(contains('/>')));

    // One VAT breakdown per rate, all standard-rated.
    expect(
      '<ram:ApplicableTradeTax><ram:CalculatedAmount>'.allMatches(xml),
      hasLength(2),
    );
    expect(xml, isNot(contains('<ram:CategoryCode>Z<')));

    // Totals agree with what the PDF prints.
    String money(int minor) =>
        '${minor ~/ 100}.${(minor % 100).toString().padLeft(2, '0')}';
    expect(
      xml,
      contains('<ram:LineTotalAmount>${money(totals.subtotalMinor)}<'),
    );
    expect(
      xml,
      contains('<ram:AllowanceTotalAmount>${money(totals.discountMinor)}<'),
    );
    expect(
      xml,
      contains('<ram:TaxBasisTotalAmount>${money(totals.netMinor)}<'),
    );
    expect(xml, contains('currencyID="EUR">${money(totals.taxMinor)}<'));
    expect(xml, contains('<ram:GrandTotalAmount>${money(totals.totalMinor)}<'));
    // The document discount is split by rate and adds up.
    final allowances = RegExp(
      '<ram:SpecifiedTradeAllowanceCharge><ram:ChargeIndicator>'
      '<udt:Indicator>false</udt:Indicator></ram:ChargeIndicator>'
      r'<ram:ActualAmount>([\d.]+)</ram:ActualAmount><ram:Reason>Discount'
      '</ram:Reason><ram:CategoryTradeTax>',
    ).allMatches(xml).map((m) => m.group(1)!);
    final sum = allowances
        .map((a) => (double.parse(a) * 100).round())
        .fold(0, (a, b) => a + b);
    expect(allowances, hasLength(2));
    expect(sum, totals.discountMinor);
  });

  test('payments already received are prepaid', () {
    final doc = invoice(
      payments: [Payment(id: 'p', amountMinor: 10000, receivedOn: day)],
    );
    final xml = FacturX.build(document: doc, profile: seller);
    final due = doc.totals.totalMinor - 10000;

    expect(xml, contains('<ram:TotalPrepaidAmount>100.00<'));
    expect(
      xml,
      contains(
        '<ram:DuePayableAmount>${due ~/ 100}.'
        '${(due % 100).toString().padLeft(2, '0')}<',
      ),
    );
  });

  test('0 % to an EU business abroad is reverse charge (AE)', () {
    final xml = FacturX.build(
      document: invoice(
        clientVat: 'FR12345678901',
        clientAddress: '12 rue de la Paix\n75002 Paris',
        lines: const [
          LineItem(
            description: 'Montage',
            quantityMilli: 1000,
            unitPriceMinor: 50000,
            taxRateBasisPoints: 0,
          ),
        ],
      ),
      profile: seller,
    );

    expect(xml, contains('<ram:CategoryCode>AE</ram:CategoryCode>'));
    expect(xml, contains('<ram:ExemptionReason>Reverse charge<'));
    expect(xml, contains('<ram:CountryID>FR</ram:CountryID>'));
    expect(xml, contains('<ram:ID schemeID="VA">FR12345678901</ram:ID>'));
  });

  test('a small business without VAT is exempt (E) with its § 19 note', () {
    final xml = FacturX.build(
      document: invoice(
        lines: const [
          LineItem(
            description: 'Reparatur',
            quantityMilli: 1000,
            unitPriceMinor: 12000,
            taxRateBasisPoints: 0,
          ),
        ],
      ),
      profile: seller.copyWith(vatRegistered: false, vatNumber: '12/345/67890'),
    );

    expect(xml, contains('<ram:CategoryCode>E</ram:CategoryCode>'));
    expect(xml, contains('&#xA7; 19'));
    // A local tax number, not a VAT number.
    expect(xml, contains('<ram:ID schemeID="FC">12/345/67890</ram:ID>'));
  });

  test('credit notes are type 381; estimates get no e-invoice', () {
    final credit = invoice(kind: DocumentKind.creditNote);
    expect(FacturX.appliesTo(credit), isTrue);
    // EN 16931 has no place for withheld income tax (Spain's IRPF).
    expect(FacturX.appliesTo(invoice(withholdingBasisPoints: 1500)), isFalse);
    // Prices with VAT included are for consumers; EN 16931 lines are net.
    expect(FacturX.appliesTo(invoice(pricesIncludeTax: true)), isFalse);
    expect(
      _value(FacturX.build(document: credit, profile: seller), 'TypeCode'),
      '381',
    );
    expect(FacturX.appliesTo(invoice(kind: DocumentKind.estimate)), isFalse);
  });

  test('unit codes follow UN/ECE Recommendation 20', () {
    expect(FacturX.unitCode('Std.'), 'HUR');
    expect(FacturX.unitCode('m²'), 'MTK');
    expect(FacturX.unitCode('m'), 'MTR');
    expect(FacturX.unitCode('Tag'), 'DAY');
    expect(FacturX.unitCode(''), 'C62');
    expect(FacturX.unitCode('Stück'), 'C62');
  });

  test('addresses in other European formats', () {
    String xmlFor(String address) => FacturX.build(
      document: invoice(clientAddress: address),
      profile: seller,
    );

    final nl = xmlFor('Keizersgracht 1\n1015 CJ Amsterdam');
    expect(nl, contains('<ram:PostcodeCode>1015 CJ</ram:PostcodeCode>'));
    expect(nl, contains('<ram:CityName>Amsterdam</ram:CityName>'));

    final pt = xmlFor('Rua Augusta 10\n1100-053 Lisboa');
    expect(pt, contains('<ram:PostcodeCode>1100-053</ram:PostcodeCode>'));

    final ie = xmlFor('4 Main Street\nDublin 2');
    expect(ie, contains('<ram:CityName>Dublin 2</ram:CityName>'));
  });

  test('the PDF carries the XML as a PDF/A-3 Factur-X attachment', () async {
    ByteData font(String name) =>
        ByteData.sublistView(File('assets/fonts/$name').readAsBytesSync());
    final doc = invoice(notes: 'Danke für Ihren Auftrag.');
    final xml = FacturX.build(document: doc, profile: seller);

    final bytes = await DocumentPdf.build(
      document: doc,
      profile: seller,
      labels: _labels,
      regularFont: font('Roboto-Regular.ttf'),
      boldFont: font('Roboto-Bold.ttf'),
      eInvoiceXml: xml,
      colorProfile: File('assets/pdf/sRGB2014.icc').readAsBytesSync(),
    );
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text, startsWith('%PDF-'));
    expect(text, contains('factur-x.xml'));
    expect(text, contains('/EmbeddedFiles'));
    expect(text, contains('/Alternative'));
    expect(text, contains('/OutputIntents'));
    expect(text, contains('<pdfaid:part>3</pdfaid:part>'));
    expect(text, contains('<fx:ConformanceLevel>EN 16931'));
    // PDF/A: only embedded fonts (no built-in Courier from the QR code).
    final fonts = RegExp(r'/BaseFont\s*/([A-Za-z+-]+)')
        .allMatches(text)
        .map((m) => m.group(1))
        .toSet();
    expect(fonts, {'Roboto-Regular', 'Roboto-Bold'});
    // The XML itself is stored uncompressed and intact.
    expect(text, contains('<ram:ID>RE-2027-004</ram:ID>'));

    // XMP and the info dictionary agree (PDF/A 6.6.2.3.1).
    expect(text, contains('<pdf:Producer>https://github.com/DavBfr/dart_pdf<'));
    expect(text, contains('<pdf:Keywords>Factur-X, ZUGFeRD, EN 16931<'));

    final out = Platform.environment['FACTURX_SAMPLE'];
    if (out != null) File(out).writeAsBytesSync(bytes);
  });

  test('a business name with & and quotes still builds a PDF/A', () async {
    ByteData font(String name) =>
        ByteData.sublistView(File('assets/fonts/$name').readAsBytesSync());
    final profile = seller.copyWith(name: 'Müller & "Söhne" <GmbH>');
    final doc = invoice();
    final bytes = await DocumentPdf.build(
      document: doc,
      profile: profile,
      labels: _labels,
      regularFont: font('Roboto-Regular.ttf'),
      boldFont: font('Roboto-Bold.ttf'),
      eInvoiceXml: FacturX.build(document: doc, profile: profile),
      colorProfile: File('assets/pdf/sRGB2014.icc').readAsBytesSync(),
    );
    expect(latin1.decode(bytes, allowInvalid: true), contains('&amp; &quot;S'));
  });
}
