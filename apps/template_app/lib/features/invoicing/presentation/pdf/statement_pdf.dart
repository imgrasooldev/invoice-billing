import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client_statement.dart';
import '../../domain/entities/document_style.dart';
import '../format/amounts.dart';

class StatementLabels {
  const new({
    required this.title,
    required this.date,
    required this.to,
    required this.invoice,
    required this.issued,
    required this.due,
    required this.total,
    required this.paid,
    required this.balance,
    required this.overdue,
    required this.totalOwed,
    required this.ofWhichOverdue,
    required this.nothingOwed,
    required this.paymentDetails,
    required this.footer,
  });

  final String title;
  final String date;
  final String to;
  final String invoice;
  final String issued;
  final String due;
  final String total;
  final String paid;
  final String balance;
  final String overdue;
  final String totalOwed;
  final String ofWhichOverdue;
  final String nothingOwed;
  final String paymentDetails;
  final String footer;
}

/// A one-glance account statement in the business's document style.
abstract final class StatementPdf {
  static Future<Uint8List> build({
    required ClientStatement statement,
    required BusinessProfile profile,
    required StatementLabels labels,
    required ByteData regularFont,
    required ByteData boldFont,
    PdfPageFormat format = PdfPageFormat.a4,
  }) {
    const ink = PdfColor.fromInt(0xFF15171C);
    const muted = PdfColor.fromInt(0xFF5C6270);
    const rule = PdfColor.fromInt(0xFFE2E0DA);
    const red = PdfColor.fromInt(0xFFB3261E);
    final accent = profile.layout == DocumentLayout.minimal
        ? ink
        : PdfColor.fromInt(profile.accentArgb);
    final dates = DateFormat.yMMMd();
    String money(int minor) => Amounts.money(minor, statement.currencyCode);

    final pdf = pw.Document(
      title: '${labels.title} ${statement.client.name}',
      author: profile.name,
      theme: pw.ThemeData.withFont(
        base: pw.Font.ttf(regularFont),
        bold: pw.Font.ttf(boldFont),
      ),
    );

    pw.Widget small(String text, {PdfColor color = ink, bool strong = false}) =>
        pw.Text(
          text,
          style: pw.TextStyle(
            fontSize: 9,
            color: color,
            fontWeight: strong ? pw.FontWeight.bold : null,
          ),
        );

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
            padding: const pw.EdgeInsets.only(bottom: 14),
            decoration: pw.BoxDecoration(
              border: pw.Border(bottom: pw.BorderSide(color: accent, width: 2)),
            ),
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
                      if (profile.email.isNotEmpty) small(profile.email),
                      if (profile.phone.isNotEmpty) small(profile.phone),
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
                    small('${labels.date} ${dates.format(statement.date)}'),
                  ],
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 22),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    small(labels.to, color: muted),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      statement.client.name,
                      style: const pw.TextStyle(
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    if (statement.client.address.isNotEmpty)
                      small(statement.client.address),
                  ],
                ),
              ),
              pw.Container(
                width: 190,
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: rule),
                  borderRadius: const pw.BorderRadius.all(
                    pw.Radius.circular(8),
                  ),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    small(labels.totalOwed, color: muted),
                    pw.Text(
                      money(statement.owedMinor),
                      style: pw.TextStyle(
                        fontSize: 18,
                        fontWeight: pw.FontWeight.bold,
                        color: accent,
                      ),
                    ),
                    if (statement.overdueMinor > 0)
                      small(
                        labels.ofWhichOverdue.replaceAll(
                          '{amount}',
                          money(statement.overdueMinor),
                        ),
                        color: red,
                      ),
                  ],
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 22),
          if (statement.isEmpty)
            small(labels.nothingOwed, color: muted)
          else
            pw.TableHelper.fromTextArray(
              border: null,
              headerStyle: const pw.TextStyle(
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
              ),
              cellStyle: const pw.TextStyle(fontSize: 9.5),
              headerDecoration: pw.BoxDecoration(
                border: pw.Border(bottom: pw.BorderSide(color: accent)),
              ),
              rowDecoration: const pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: rule, width: 0.5),
                ),
              ),
              cellPadding: const pw.EdgeInsets.symmetric(
                vertical: 6,
                horizontal: 4,
              ),
              columnWidths: {
                0: const pw.FlexColumnWidth(2.2),
                1: const pw.FlexColumnWidth(1.8),
                2: const pw.FlexColumnWidth(2.2),
                3: const pw.FlexColumnWidth(1.8),
                4: const pw.FlexColumnWidth(1.8),
                5: const pw.FlexColumnWidth(1.8),
              },
              cellAlignments: {
                3: pw.Alignment.centerRight,
                4: pw.Alignment.centerRight,
                5: pw.Alignment.centerRight,
              },
              headers: [
                labels.invoice,
                labels.issued,
                labels.due,
                labels.total,
                labels.paid,
                labels.balance,
              ],
              data: [
                for (final line in statement.lines)
                  [
                    line.invoice.number,
                    dates.format(line.invoice.issueDate),
                    if (line.isOverdue)
                      '${dates.format(line.invoice.dueDate)} · '
                          '${labels.overdue}'
                    else
                      dates.format(line.invoice.dueDate),
                    money(line.invoice.totals.totalMinor),
                    money(line.invoice.paidMinor),
                    money(line.invoice.balanceMinor),
                  ],
              ],
            ),
          if (profile.paymentDetails.isNotEmpty && statement.owedMinor > 0) ...[
            pw.SizedBox(height: 22),
            small(labels.paymentDetails, color: muted),
            pw.SizedBox(height: 2),
            small(profile.paymentDetails),
          ],
        ],
      ),
    );
    return pdf.save();
  }
}
