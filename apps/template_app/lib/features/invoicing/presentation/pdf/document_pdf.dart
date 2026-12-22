import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/document_style.dart';
import '../../domain/entities/sepa_payment.dart';
import '../format/amounts.dart';
import 'factur_x.dart';

/// Every word printed on the PDF, already translated by the caller.
class PdfLabels {
  const new({
    required this.title,
    required this.number,
    required this.issued,
    required this.due,
    required this.billTo,
    required this.description,
    required this.quantity,
    required this.unitPrice,
    required this.amount,
    required this.subtotal,
    required this.discount,
    required this.vat,
    required this.total,
    required this.deposit,
    required this.vatNumber,
    required this.reverseCharge,
    required this.paymentDetails,
    required this.footer,
    required this.signature,
    this.reference = 'Reference',
    this.credited = 'Credited',
    this.amountPaid = 'Paid',
    this.balanceDue = 'Balance due',
    this.stamp,
    this.labourIncluded = 'Of which labour',
    this.scanToPay = 'Scan to pay',
    this.acceptedBy = 'Accepted and signed by',
    this.withholding = 'Withholding tax',
    this.included = 'incl.',
  });

  final String title;
  final String number;
  final String issued;

  /// "Due" on invoices, "Valid until" on estimates.
  final String due;
  final String billTo;
  final String description;
  final String quantity;
  final String unitPrice;
  final String amount;
  final String subtotal;

  /// "Discount"; the builder appends the rate.
  final String discount;

  /// "VAT {rate}" with the rate appended by the builder.
  final String vat;
  final String total;
  final String deposit;

  /// Withheld income tax (IRPF); the builder appends the rate.
  final String withholding;

  /// "incl." before the VAT rows when prices include VAT.
  final String included;
  final String vatNumber;

  /// Printed when no VAT is charged but the client has a VAT number.
  final String reverseCharge;
  final String paymentDetails;
  final String footer;

  /// Caption under the signature, e.g. "Signed".
  final String signature;

  /// Big word across the top: PAID, VOID… Null for none.
  /// Before the client's reference; on a credit note, the invoice number.
  final String reference;
  final String credited;
  final String amountPaid;
  final String balanceDue;
  final String? stamp;

  /// Before the labour share of the total (with "§ 35a EStG" in Germany).
  final String labourIncluded;

  /// Under the SEPA payment QR code.
  final String scanToPay;

  /// Before the client's name under their signature on an estimate.
  final String acceptedBy;
}

/// Builds an A4 PDF that carries what EU VAT rules ask of an invoice:
/// sequential number, issue date, seller and buyer names and addresses,
/// both VAT numbers, quantities, unit prices, VAT per rate and the total.
abstract final class DocumentPdf {
  /// What the PDF library writes as `/Producer` when none is given.
  static const _pdfLibrary = 'https://github.com/DavBfr/dart_pdf';

  static Future<Uint8List> build({
    required Document document,
    required BusinessProfile profile,
    required PdfLabels labels,
    required ByteData regularFont,
    required ByteData boldFont,
    PdfPageFormat format = PdfPageFormat.a4,
    String? eInvoiceXml,
    Uint8List? colorProfile,
  }) {
    final regular = pw.Font.ttf(regularFont);
    final bold = pw.Font.ttf(boldFont);
    const ink = PdfColor.fromInt(0xFF15171C);
    const muted = PdfColor.fromInt(0xFF5C6270);
    const rule = PdfColor.fromInt(0xFFE2E0DA);
    final layout = profile.layout;
    final accent = layout == DocumentLayout.minimal
        ? ink
        : PdfColor.fromInt(profile.accentArgb);
    // Bold: the header sits on an accent band, so its text turns white.
    final band = layout == DocumentLayout.bold;
    final headInk = band ? PdfColors.white : ink;
    final headMuted = band ? const PdfColor(1, 1, 1, 0.78) : muted;
    final titleColor = layout == DocumentLayout.classic ? accent : headInk;
    final dates = DateFormat.yMMMd();
    final currency = document.currencyCode;
    final totals = document.totals;
    String money(int minor) => Amounts.money(minor, currency);

    final title = '${labels.title} ${document.number}';
    // With the e-invoice inside, the file is PDF/A-3 (Factur-X/ZUGFeRD).
    final eInvoice = eInvoiceXml != null && colorProfile != null;
    // PDF/A: the XMP metadata must say what the info dictionary says.
    const keywords = 'Factur-X, ZUGFeRD, EN 16931';
    final pdf = pw.Document(
      title: title,
      author: profile.name,
      creator: 'TradeBill',
      subject: eInvoice ? title : null,
      keywords: eInvoice ? keywords : null,
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
      metadata: eInvoice
          ? PdfaRdf(
              // Interpolated into XML as is, so escaped here.
              title: FacturX.escapeXml(title),
              author: FacturX.escapeXml(profile.name),
              creator: 'TradeBill',
              subject: FacturX.escapeXml(title),
              keywords: keywords,
              producer: _pdfLibrary,
              invoiceRdf: PdfaFacturxRdf().create(
                namespace: FacturX.xmpNamespace,
                conformanceLevel: FacturX.conformanceLevel,
              ),
            ).create()
          : null,
    );
    if (eInvoice) {
      PdfaColorProfile(pdf.document, colorProfile);
      PdfaAttachedFiles(pdf.document, [
        PdfaAttachedFile(
          name: FacturX.fileName,
          data: eInvoiceXml,
          // Default relationship /Alternative: the EN 16931 XML is an
          // equal copy of the PDF, as Factur-X asks.
        ),
      ]);
    }

    pw.Widget small(String text, {PdfColor? color, bool strong = false}) =>
        pw.Text(
          text,
          style: pw.TextStyle(
            fontSize: 9,
            color: color ?? ink,
            fontWeight: strong ? pw.FontWeight.bold : pw.FontWeight.normal,
          ),
        );

    pw.Widget row(String label, String value, {bool strong = false}) =>
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(vertical: 3),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                label,
                style: pw.TextStyle(
                  fontSize: strong ? 12 : 10,
                  fontWeight: strong ? pw.FontWeight.bold : null,
                ),
              ),
              pw.Text(
                value,
                style: pw.TextStyle(
                  fontSize: strong ? 12 : 10,
                  fontWeight: strong ? pw.FontWeight.bold : null,
                ),
              ),
            ],
          ),
        );

    pw.Widget signatureBlock(Uint8List png, String caption) => pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          width: 180,
          padding: const pw.EdgeInsets.only(bottom: 4),
          decoration: const pw.BoxDecoration(
            border: pw.Border(bottom: pw.BorderSide(width: 0.5)),
          ),
          child: pw.ConstrainedBox(
            constraints: const pw.BoxConstraints(maxHeight: 56),
            child: pw.Image(pw.MemoryImage(png)),
          ),
        ),
        pw.SizedBox(height: 2),
        pw.SizedBox(width: 180, child: small(caption, color: muted)),
      ],
    );

    final noVatCharged = totals.chargedTax.isEmpty;
    final exemption = profile.vatExemptionText;
    final open =
        document.status == DocumentStatus.draft ||
        document.status == DocumentStatus.sent;
    final qr = document.isInvoice && open
        ? SepaQr.payload(
            name: profile.name,
            iban: profile.iban,
            bic: profile.bic,
            currencyCode: currency,
            amountMinor: document.balanceMinor,
            remittance: document.number,
          )
        : null;
    final hasIban = profile.iban.trim().isNotEmpty;
    final showPayment =
        document.isInvoice &&
        (profile.paymentDetails.isNotEmpty || hasIban || qr != null);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: format,
        margin: const pw.EdgeInsets.fromLTRB(48, 48, 48, 56),
        footer: (context) => pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            small(labels.footer, color: muted),
            small(
              '${context.pageNumber} / ${context.pagesCount}',
              color: muted,
            ),
          ],
        ),
        build: (context) => [
          pw.Container(
            padding: band
                ? const pw.EdgeInsets.all(20)
                : const pw.EdgeInsets.only(bottom: 14),
            decoration: switch (layout) {
              DocumentLayout.bold => pw.BoxDecoration(
                color: accent,
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
              ),
              DocumentLayout.classic => pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: accent, width: 2),
                ),
              ),
              DocumentLayout.minimal => const pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: ink, width: 0.8),
                ),
              ),
            },
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (profile.logoPng case final logo?) ...[
                        pw.ConstrainedBox(
                          constraints: const pw.BoxConstraints(
                            maxHeight: 56,
                            maxWidth: 160,
                          ),
                          child: pw.Image(pw.MemoryImage(logo)),
                        ),
                        pw.SizedBox(height: 8),
                      ],
                      pw.Text(
                        profile.name,
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                          color: headInk,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      if (profile.address.isNotEmpty)
                        small(profile.address, color: headInk),
                      if (profile.email.isNotEmpty)
                        small(profile.email, color: headInk),
                      if (profile.phone.isNotEmpty)
                        small(profile.phone, color: headInk),
                      if (profile.vatNumber.isNotEmpty)
                        small(
                          '${labels.vatNumber} ${profile.vatNumber}',
                          color: headInk,
                        ),
                    ],
                  ),
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(
                      labels.title.toUpperCase(),
                      style: pw.TextStyle(
                        fontSize: 22,
                        fontWeight: pw.FontWeight.bold,
                        letterSpacing: 1.5,
                        color: titleColor,
                      ),
                    ),
                    if (labels.stamp != null)
                      pw.Text(
                        labels.stamp!.toUpperCase(),
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                          color: headMuted,
                        ),
                      ),
                    pw.SizedBox(height: 6),
                    small(
                      '${labels.number} ${document.number}',
                      color: headInk,
                    ),
                    small(
                      '${labels.issued} ${dates.format(document.issueDate)}',
                      color: headInk,
                    ),
                    if (labels.due.isNotEmpty)
                      small(
                        '${labels.due} ${dates.format(document.dueDate)}',
                        color: headInk,
                      ),
                    if (document.reference.isNotEmpty)
                      small(
                        '${labels.reference} ${document.reference}',
                        color: headInk,
                      ),
                  ],
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 28),
          small(labels.billTo, color: muted),
          pw.SizedBox(height: 2),
          pw.Text(
            document.clientName,
            style: const pw.TextStyle(
              fontSize: 11,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          if (document.clientAddress.isNotEmpty) small(document.clientAddress),
          if (document.clientVatNumber.isNotEmpty)
            small('${labels.vatNumber} ${document.clientVatNumber}'),
          pw.SizedBox(height: 22),
          pw.TableHelper.fromTextArray(
            border: null,
            headerStyle: pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
              color: band ? PdfColors.white : ink,
            ),
            cellStyle: const pw.TextStyle(fontSize: 9.5),
            headerDecoration: band
                ? pw.BoxDecoration(color: accent)
                : pw.BoxDecoration(
                    border: pw.Border(bottom: pw.BorderSide(color: accent)),
                  ),
            rowDecoration: const pw.BoxDecoration(
              border: pw.Border(bottom: pw.BorderSide(color: rule, width: 0.5)),
            ),
            cellPadding: const pw.EdgeInsets.symmetric(
              vertical: 6,
              horizontal: 4,
            ),
            columnWidths: {
              0: const pw.FlexColumnWidth(5),
              1: const pw.FlexColumnWidth(1.4),
              2: const pw.FlexColumnWidth(1.8),
              3: const pw.FlexColumnWidth(1.2),
              4: const pw.FlexColumnWidth(2),
            },
            cellAlignments: {
              1: pw.Alignment.centerRight,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
            },
            headers: [
              labels.description,
              labels.quantity,
              labels.unitPrice,
              labels.vat,
              labels.amount,
            ],
            data: [
              for (final line in document.lines)
                [
                  if (line.discountBasisPoints > 0)
                    '${line.description}\n'
                        '${labels.discount} '
                        '${Amounts.rate(line.discountBasisPoints)}'
                  else
                    line.description,
                  [
                    Amounts.quantity(line.quantityMilli),
                    if (line.unit.isNotEmpty) line.unit,
                  ].join(' '),
                  money(line.unitPriceMinor),
                  Amounts.rate(line.taxRateBasisPoints),
                  money(line.netMinor),
                ],
            ],
          ),
          pw.SizedBox(height: 14),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.SizedBox(
              width: 230,
              child: pw.Column(
                children: [
                  row(labels.subtotal, money(totals.subtotalMinor)),
                  if (totals.discountMinor > 0)
                    row(
                      '${labels.discount} '
                          '${Amounts.rate(document.discountBasisPoints)}',
                      '− ${money(totals.discountMinor)}',
                    ),
                  if (!totals.pricesIncludeTax)
                    for (final tax in totals.chargedTax)
                      row(
                        '${labels.vat} ${Amounts.rate(tax.rateBasisPoints)} '
                        '(${money(tax.baseMinor)})',
                        money(tax.taxMinor),
                      ),
                  if (totals.withholdingMinor > 0)
                    row(
                      '${labels.withholding} '
                          '${Amounts.rate(totals.withholdingBasisPoints)}',
                      '− ${money(totals.withholdingMinor)}',
                    ),
                  pw.Divider(color: accent, thickness: 0.8),
                  row(
                    '${labels.total} $currency',
                    money(totals.totalMinor),
                    strong: true,
                  ),
                  // Prices include VAT: the VAT inside the total, as a
                  // shop receipt shows it.
                  if (totals.pricesIncludeTax)
                    for (final tax in totals.chargedTax)
                      row(
                        '${labels.included} ${labels.vat} '
                        '${Amounts.rate(tax.rateBasisPoints)} '
                        '(${money(tax.baseMinor)})',
                        money(tax.taxMinor),
                      ),
                  if (totals.depositMinor > 0 && document.paidMinor == 0)
                    row(
                      '${labels.deposit} (${document.depositPercent} %)',
                      money(totals.depositMinor),
                    ),
                  if (document.isInvoice &&
                      document.paidMinor > 0 &&
                      document.status != DocumentStatus.voided) ...[
                    if (document.receivedMinor > 0)
                      row(
                        labels.amountPaid,
                        '− ${money(document.receivedMinor)}',
                      ),
                    if (document.creditedMinor > 0)
                      row(
                        labels.credited,
                        '− ${money(document.creditedMinor)}',
                      ),
                    row(
                      '${labels.balanceDue} $currency',
                      money(document.balanceMinor),
                      strong: true,
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (totals.labourNetMinor > 0) ...[
            pw.SizedBox(height: 8),
            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: small(
                totals.labourTaxMinor > 0
                    ? '${labels.labourIncluded}: '
                          '${money(totals.labourNetMinor)} + '
                          '${labels.vat} ${money(totals.labourTaxMinor)} = '
                          '${money(totals.labourMinor)}'
                    : '${labels.labourIncluded}: '
                          '${money(totals.labourNetMinor)}',
                color: muted,
              ),
            ),
          ],
          if (noVatCharged && exemption.isNotEmpty) ...[
            pw.SizedBox(height: 10),
            small(exemption, color: muted),
          ] else if (noVatCharged &&
              profile.vatRegistered &&
              document.clientVatNumber.isNotEmpty) ...[
            pw.SizedBox(height: 10),
            small(labels.reverseCharge, color: muted),
          ],
          if (document.notes.isNotEmpty) ...[
            pw.SizedBox(height: 18),
            small(document.notes),
          ],
          if (showPayment) ...[
            pw.SizedBox(height: 18),
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      small(labels.paymentDetails, color: muted, strong: true),
                      pw.SizedBox(height: 2),
                      if (hasIban) ...[
                        small(profile.name),
                        small('IBAN ${Iban.format(profile.iban)}'),
                        if (profile.bic.trim().isNotEmpty)
                          small('BIC ${Bic.normalize(profile.bic)}'),
                        small('${labels.reference} ${document.number}'),
                      ],
                      if (profile.paymentDetails.isNotEmpty) ...[
                        if (hasIban) pw.SizedBox(height: 4),
                        small(profile.paymentDetails),
                      ],
                    ],
                  ),
                ),
                if (qr != null)
                  pw.Column(
                    children: [
                      pw.BarcodeWidget(
                        barcode: pw.Barcode.qrCode(
                          errorCorrectLevel: pw.BarcodeQRCorrectionLevel.medium,
                        ),
                        data: qr,
                        width: 84,
                        height: 84,
                        // Its default text font is Courier, which isn't
                        // embedded: not allowed in a PDF/A e-invoice.
                        drawText: false,
                        textStyle: pw.TextStyle(
                          font: regular,
                          fontNormal: regular,
                          fontBold: bold,
                          fontItalic: regular,
                          fontBoldItalic: bold,
                        ),
                      ),
                      pw.SizedBox(height: 3),
                      small(labels.scanToPay, color: muted),
                    ],
                  ),
              ],
            ),
          ],
          if (profile.signaturePng != null || document.isSigned) ...[
            pw.SizedBox(height: 28),
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                if (profile.signaturePng case final signature?)
                  signatureBlock(
                    signature,
                    '${labels.signature} · ${profile.name}',
                  )
                else
                  pw.SizedBox(),
                if (document.acceptedSignaturePng case final client?)
                  signatureBlock(
                    client,
                    [
                      '${labels.acceptedBy} ${document.acceptedBy}',
                      if (document.acceptedAt case final at?)
                        dates.format(at.toLocal()),
                    ].join(' · '),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
    return pdf.save();
  }
}
