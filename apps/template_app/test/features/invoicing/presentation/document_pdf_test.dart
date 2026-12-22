import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/client.dart';
import 'package:template_app/features/invoicing/domain/entities/client_statement.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/document_style.dart';
import 'package:template_app/features/invoicing/domain/entities/line_item.dart';
import 'package:template_app/features/invoicing/domain/entities/payment.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/presentation/pdf/document_pdf.dart';
import 'package:template_app/features/invoicing/presentation/pdf/receipt_pdf.dart';
import 'package:template_app/features/invoicing/presentation/pdf/statement_pdf.dart';

ByteData _font(String name) =>
    ByteData.sublistView(File('assets/fonts/$name').readAsBytesSync());

void main() {
  const labels = PdfLabels(
    title: 'Invoice',
    number: 'No.',
    issued: 'Issued',
    due: 'Due',
    billTo: 'Bill to',
    description: 'Description',
    quantity: 'Qty',
    unitPrice: 'Price',
    amount: 'Amount',
    subtotal: 'Subtotal',
    discount: 'Discount',
    vat: 'VAT',
    total: 'Total',
    deposit: 'Deposit',
    vatNumber: 'VAT no.',
    reverseCharge: 'Reverse charge',
    paymentDetails: 'Pay to',
    footer: 'Made with TradeBill',
    signature: 'Signed',
  );
  final day = DateTime.utc(2027, 3);
  final invoice = Document(
    id: 'd1',
    kind: DocumentKind.invoice,
    number: 'INV-2027-001',
    status: DocumentStatus.sent,
    issueDate: day,
    dueDate: day.add(const Duration(days: 14)),
    currencyCode: 'EUR',
    clientId: 'c1',
    clientName: 'Sophie Byrne',
    lines: const [
      LineItem(
        description: 'Replace tap',
        quantityMilli: 1000,
        unitPriceMinor: 12000,
        taxRateBasisPoints: 1350,
      ),
    ],
    payments: [Payment(id: 'p1', amountMinor: 5000, receivedOn: day)],
    createdAt: day,
    updatedAt: day,
  );

  for (final layout in DocumentLayout.values) {
    test('builds a ${layout.name} invoice with a part payment', () async {
      final bytes = await DocumentPdf.build(
        document: invoice,
        profile: BusinessProfile(
          name: 'Murphy Plumbing',
          countryCode: 'IE',
          currencyCode: 'EUR',
          trade: Trade.plumber,
          layout: layout,
          accentArgb: DocumentAccents.green,
        ),
        labels: labels,
        regularFont: _font('Roboto-Regular.ttf'),
        boldFont: _font('Roboto-Bold.ttf'),
      );
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
    });
  }

  test('builds a Spanish invoice with IRPF withheld', () async {
    final bytes = await DocumentPdf.build(
      document: Document(
        id: 'd2',
        kind: DocumentKind.invoice,
        number: 'FAC-2027-001',
        status: DocumentStatus.sent,
        issueDate: day,
        dueDate: day,
        currencyCode: 'EUR',
        clientName: 'Reformas Sol SL',
        lines: const [
          LineItem(
            description: 'Instalación',
            quantityMilli: 1000,
            unitPriceMinor: 100000,
            taxRateBasisPoints: 2100,
          ),
        ],
        withholdingBasisPoints: 1500,
        createdAt: day,
        updatedAt: day,
      ),
      profile: const BusinessProfile(
        name: 'Fontanería García',
        countryCode: 'ES',
        currencyCode: 'EUR',
        trade: Trade.plumber,
        withholdingBasisPoints: 1500,
      ),
      labels: labels,
      regularFont: _font('Roboto-Regular.ttf'),
      boldFont: _font('Roboto-Bold.ttf'),
    );
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });

  test('builds an invoice whose prices include VAT', () async {
    final bytes = await DocumentPdf.build(
      document: Document(
        id: 'd3',
        kind: DocumentKind.invoice,
        number: 'RE-2027-001',
        status: DocumentStatus.sent,
        issueDate: day,
        dueDate: day,
        currencyCode: 'EUR',
        clientName: 'Anna Schmidt',
        lines: const [
          LineItem(
            description: 'Wasserhahn',
            quantityMilli: 1000,
            unitPriceMinor: 11900,
            taxRateBasisPoints: 1900,
          ),
        ],
        pricesIncludeTax: true,
        createdAt: day,
        updatedAt: day,
      ),
      profile: const BusinessProfile(
        name: 'Becker',
        countryCode: 'DE',
        currencyCode: 'EUR',
        trade: Trade.plumber,
        vatRegistered: true,
      ),
      labels: labels,
      regularFont: _font('Roboto-Regular.ttf'),
      boldFont: _font('Roboto-Bold.ttf'),
    );
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });

  test('builds a client statement', () async {
    final bytes = await StatementPdf.build(
      statement: ClientStatement.of(
        client: const Client(id: 'c1', name: 'Sophie Byrne'),
        documents: [invoice],
        today: day.add(const Duration(days: 30)),
        currencyCode: 'EUR',
      ),
      profile: const BusinessProfile(
        name: 'Murphy Plumbing',
        countryCode: 'IE',
        currencyCode: 'EUR',
        trade: Trade.plumber,
        paymentDetails: 'IBAN IE00 0000',
      ),
      labels: const StatementLabels(
        title: 'Statement',
        date: 'Date',
        to: 'For',
        invoice: 'Invoice',
        issued: 'Issued',
        due: 'Due',
        total: 'Total',
        paid: 'Paid',
        balance: 'Balance',
        overdue: 'Overdue',
        totalOwed: 'Total owed',
        ofWhichOverdue: '{amount} overdue',
        nothingOwed: 'Nothing',
        paymentDetails: 'Pay to',
        footer: 'TradeBill',
      ),
      regularFont: _font('Roboto-Regular.ttf'),
      boldFont: _font('Roboto-Bold.ttf'),
    );
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });

  test('builds a receipt numbered after its invoice', () async {
    final payment = invoice.payments.single;
    expect(ReceiptPdf.numberOf(invoice, payment), 'INV-2027-001-R1');
    final bytes = await ReceiptPdf.build(
      invoice: invoice,
      payment: payment,
      profile: const BusinessProfile(
        name: 'Murphy Plumbing',
        countryCode: 'IE',
        currencyCode: 'EUR',
        trade: Trade.plumber,
      ),
      labels: const ReceiptLabels(
        title: 'Receipt',
        number: 'No.',
        date: 'Date',
        receivedFrom: 'From',
        amount: 'Amount',
        method: 'Paid by',
        methodName: 'Cash',
        reference: 'Ref',
        forInvoice: 'Invoice',
        invoiceTotal: 'Total',
        paidToDate: 'Paid to date',
        balance: 'Balance',
        thanks: 'Thanks',
        vatNumber: 'VAT',
        footer: 'TradeBill',
      ),
      regularFont: _font('Roboto-Regular.ttf'),
      boldFont: _font('Roboto-Bold.ttf'),
    );
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });

  test('builds a credit note with a line discount and a reference', () async {
    final note = Document(
      id: 'cn',
      kind: DocumentKind.creditNote,
      number: 'CN-2027-001',
      status: DocumentStatus.sent,
      issueDate: day,
      dueDate: day,
      currencyCode: 'EUR',
      clientName: 'Sophie Byrne',
      reference: 'INV-2027-001',
      lines: const [
        LineItem(
          description: 'Replace tap',
          quantityMilli: 1000,
          unitPriceMinor: 12000,
          taxRateBasisPoints: 1350,
          discountBasisPoints: 1000,
        ),
      ],
      createdAt: day,
      updatedAt: day,
    );
    final bytes = await DocumentPdf.build(
      document: note,
      profile: const BusinessProfile(
        name: 'Murphy Plumbing',
        countryCode: 'IE',
        currencyCode: 'EUR',
        trade: Trade.plumber,
      ),
      labels: labels,
      regularFont: _font('Roboto-Regular.ttf'),
      boldFont: _font('Roboto-Bold.ttf'),
    );
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });

  test(
    'builds a German invoice with SEPA QR, labour and no-VAT note',
    () async {
      final bytes = await DocumentPdf.build(
        document: Document(
          id: 'd2',
          kind: DocumentKind.invoice,
          number: 'RE-2027-001',
          status: DocumentStatus.sent,
          issueDate: day,
          dueDate: day.add(const Duration(days: 14)),
          currencyCode: 'EUR',
          clientName: 'Anna Schmidt',
          lines: const [
            LineItem(
              description: 'Arbeitszeit',
              quantityMilli: 2000,
              unitPriceMinor: 6000,
              taxRateBasisPoints: 0,
              unit: 'Std',
              isLabour: true,
            ),
          ],
          createdAt: day,
          updatedAt: day,
        ),
        profile: const BusinessProfile(
          name: 'Müller Sanitär',
          countryCode: 'DE',
          currencyCode: 'EUR',
          trade: Trade.plumber,
          iban: 'DE89370400440532013000',
        ),
        labels: labels,
        regularFont: _font('Roboto-Regular.ttf'),
        boldFont: _font('Roboto-Bold.ttf'),
      );
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
    },
  );

  test('builds an estimate the client signed', () async {
    final bytes = await DocumentPdf.build(
      document: Document(
        id: 'd3',
        kind: DocumentKind.estimate,
        number: 'EST-2027-001',
        status: DocumentStatus.accepted,
        issueDate: day,
        dueDate: day.add(const Duration(days: 30)),
        currencyCode: 'EUR',
        clientName: 'Anna Schmidt',
        lines: invoice.lines,
        acceptedSignaturePng: _png,
        acceptedBy: 'Anna Schmidt',
        acceptedAt: day,
        createdAt: day,
        updatedAt: day,
      ),
      profile: const BusinessProfile(
        name: 'Müller Sanitär',
        countryCode: 'DE',
        currencyCode: 'EUR',
        trade: Trade.plumber,
      ),
      labels: labels,
      regularFont: _font('Roboto-Regular.ttf'),
      boldFont: _font('Roboto-Bold.ttf'),
    );
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });
}

/// Any real PNG will do as a signature.
final Uint8List _png = File('assets/brand/icon_foreground.png')
    .readAsBytesSync();
