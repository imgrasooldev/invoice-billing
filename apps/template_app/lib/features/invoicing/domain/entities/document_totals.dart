import 'package:equatable/equatable.dart';

import 'line_item.dart';

/// VAT for one rate: the base it applies to (after discount) and the tax.
class TaxLine extends Equatable {
  const new({
    required this.rateBasisPoints,
    required this.baseMinor,
    required this.taxMinor,
  });

  final int rateBasisPoints;
  final int baseMinor;
  final int taxMinor;

  @override
  List<Object?> get props => [rateBasisPoints, baseMinor, taxMinor];
}

/// The money summary of a document.
///
/// VAT is worked out once per rate on the sum of the rows at that rate (as
/// EU invoices show it), not row by row, so the printed breakdown always
/// adds up.
class DocumentTotals extends Equatable {
  const new({
    required this.subtotalMinor,
    required this.taxLines,
    required this.depositMinor,
    this.discountMinor = 0,
    this.labourNetMinor = 0,
    this.labourTaxMinor = 0,
  });

  /// [depositPercent] is a whole percentage of the total (0 = none).
  /// [discountBasisPoints] is a discount on the net amount (1000 = 10 %).
  /// It comes off each VAT rate's base in proportion, so VAT is charged on
  /// what the client really pays, as EU rules require.
  factory of(
    List<LineItem> lines, {
    int depositPercent = 0,
    int discountBasisPoints = 0,
  }) {
    final baseByRate = <int, int>{};
    var subtotal = 0;
    for (final line in lines) {
      final net = line.netMinor;
      subtotal += net;
      baseByRate.update(
        line.taxRateBasisPoints,
        (sum) => sum + net,
        ifAbsent: () => net,
      );
    }

    final rates = baseByRate.keys.toList()..sort();
    var discount = 0;
    final taxLines = <TaxLine>[];
    for (final rate in rates) {
      final gross = baseByRate[rate]!;
      final off = roundDiv(gross * discountBasisPoints, 10000);
      discount += off;
      final base = gross - off;
      taxLines.add(
        TaxLine(
          rateBasisPoints: rate,
          baseMinor: base,
          taxMinor: roundDiv(base * rate, 10000),
        ),
      );
    }
    final tax = taxLines.fold(0, (sum, t) => sum + t.taxMinor);
    var labourNet = 0;
    var labourTax = 0;
    for (final line in lines.where((l) => l.isLabour)) {
      final net =
          line.netMinor - roundDiv(line.netMinor * discountBasisPoints, 10000);
      labourNet += net;
      labourTax += roundDiv(net * line.taxRateBasisPoints, 10000);
    }
    return DocumentTotals(
      labourNetMinor: labourNet,
      labourTaxMinor: labourTax,
      subtotalMinor: subtotal,
      discountMinor: discount,
      taxLines: taxLines,
      depositMinor: roundDiv((subtotal - discount + tax) * depositPercent, 100),
    );
  }

  /// Sum of the lines, before discount and VAT.
  final int subtotalMinor;

  /// Taken off [subtotalMinor] before VAT.
  final int discountMinor;
  final List<TaxLine> taxLines;
  final int depositMinor;

  /// Lines marked as work (not materials), after the document discount.
  /// German clients can deduct this part (§ 35a EStG), so it is printed.
  final int labourNetMinor;
  final int labourTaxMinor;

  int get labourMinor => labourNetMinor + labourTaxMinor;

  int get netMinor => subtotalMinor - discountMinor;
  int get taxMinor => taxLines.fold(0, (sum, t) => sum + t.taxMinor);
  int get totalMinor => netMinor + taxMinor;

  /// Rates other than 0 %; a document with none prints no VAT rows.
  List<TaxLine> get chargedTax =>
      taxLines.where((t) => t.rateBasisPoints > 0).toList();

  @override
  List<Object?> get props => [
    subtotalMinor,
    discountMinor,
    taxLines,
    depositMinor,
    labourNetMinor,
    labourTaxMinor,
  ];
}
