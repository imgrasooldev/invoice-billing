import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/document_style.dart';
import '../../domain/entities/payment.dart';
import '../format/amounts.dart';

class ReceiptLabels {
  const new({
    required this.title,
    required this.number,
    required this.date,
    required this.receivedFrom,
    required this.amount,
    required this.method,
    required this.methodName,
    required this.reference,
    required this.forInvoice,
    required this.invoiceTotal,
    required this.paidToDate,
    required this.balance,
    required this.thanks,
    required this.vatNumber,
    required this.footer,
  });

  final String title;
  final String number;
  final String date;
  final String receivedFrom;
  final String amount;
  final String method;
  final String methodName;
  final String reference;
  final String forInvoice;
  final String invoiceTotal;
  final String paidToDate;
  final String balance;
  final String thanks;
  final String vatNumber;
  final String footer;
}

/// Proof of one payment against an invoice.
abstract final class ReceiptPdf {
  /// `INV-2027-004-R2`: the invoice number and which payment it is.
  static String numberOf(Document invoice, Payment payment) {
    final money = invoice.payments.where((p) => p.method.isMoney).toList();
    final index = money.indexWhere((p) => p.id == payment.id);
    return '${invoice.number}-R${index < 0 ? 1 : index + 1}';
  }

  static Future<Uint8List> build({
    required Document invoice,
    required Payment payment,
    required BusinessProfile profile,
    required ReceiptLabels labels,
    required ByteData regularFont,
    required ByteData boldFont,
    PdfPageFormat format = PdfPageFormat.a4,
  }) {
    const ink = PdfColor.fromInt(0xFF15171C);
    const muted = PdfColor.fromInt(0xFF5C6270);
    const rule = PdfColor.fromInt(0xFFE2E0DA);
    final accent = profile.layout == DocumentLayout.minimal
        ? ink
        : PdfColor.fromInt(profile.accentArgb);
    final dates = DateFormat.yMMMd();
    String money(int minor) => Amounts.money(minor, invoice.currencyCode);

    // What was settled up to and including this payment.
    final upTo = invoice.payments.takeWhile((p) => p.id != payment.id);
    final paidToDate =
        upTo.fold(0, (sum, p) => sum + p.amountMinor) + payment.amountMinor;
    final left = invoice.totals.totalMinor - paidToDate;

    final pdf = pw.Document(
      title: '${labels.title} ${numberOf(invoice, payment)}',
      author: profile.name,
      theme: pw.ThemeData.withFont(
        base: pw.Font.ttf(regularFont),
        bold: pw.Font.ttf(boldFont),
      ),
    );

    pw.Widget small(String text, {PdfColor color = ink}) =>
        pw.Text(text, style: pw.TextStyle(fontSize: 9, color: color));

    pw.Widget row(String label, String value, {bool strong = false}) =>
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(vertical: 5),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                label,
                style: const pw.TextStyle(fontSize: 10, color: muted),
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

    pdf.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(48),
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.stretch,
          children: [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (profile.logoPng case final logo?) ...[
                        pw.ConstrainedBox(
                          constraints: const pw.BoxConstraints(
                            maxHeight: 48,
                            maxWidth: 140,
                          ),
                          child: pw.Image(pw.MemoryImage(logo)),
                        ),
                        pw.SizedBox(height: 8),
                      ],
                      pw.Text(
                        profile.name,
                        style: const pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      if (profile.address.isNotEmpty) small(profile.address),
                      if (profile.vatNumber.isNotEmpty)
                        small('${labels.vatNumber} ${profile.vatNumber}'),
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
                        color: accent,
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    small('${labels.number} ${numberOf(invoice, payment)}'),
                    small('${labels.date} ${dates.format(payment.receivedOn)}'),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 32),
            pw.Container(
              padding: const pw.EdgeInsets.all(20),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: rule),
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                children: [
                  small(labels.amount, color: muted),
                  pw.Text(
                    money(payment.amountMinor),
                    style: pw.TextStyle(
                      fontSize: 26,
                      fontWeight: pw.FontWeight.bold,
                      color: accent,
                    ),
                  ),
                  pw.SizedBox(height: 14),
                  row(labels.receivedFrom, invoice.clientName),
                  row(labels.method, labels.methodName),
                  if (payment.note.isNotEmpty)
                    row(labels.reference, payment.note),
                  row(labels.forInvoice, invoice.number),
                  pw.Divider(color: rule),
                  row(labels.invoiceTotal, money(invoice.totals.totalMinor)),
                  row(labels.paidToDate, money(paidToDate)),
                  row(labels.balance, money(left < 0 ? 0 : left), strong: true),
                ],
              ),
            ),
            pw.SizedBox(height: 24),
            pw.Text(labels.thanks, style: const pw.TextStyle(fontSize: 11)),
            if (profile.signaturePng case final signature?) ...[
              pw.SizedBox(height: 16),
              pw.Align(
                alignment: pw.Alignment.centerLeft,
                child: pw.ConstrainedBox(
                  constraints: const pw.BoxConstraints(
                    maxHeight: 50,
                    maxWidth: 160,
                  ),
                  child: pw.Image(pw.MemoryImage(signature)),
                ),
              ),
            ],
            pw.Spacer(),
            small(labels.footer, color: muted),
          ],
        ),
      ),
    );
    return pdf.save();
  }
}
