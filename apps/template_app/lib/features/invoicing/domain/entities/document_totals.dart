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
    this.withholdingBasisPoints = 0,
    this.withholdingMinor = 0,
  });

  /// [depositPercent] is a whole percentage of the total (0 = none).
  /// [discountBasisPoints] is a discount on the net amount (1000 = 10 %).
  /// It comes off each VAT rate's base in proportion, so VAT is charged on
  /// what the client really pays, as EU rules require.
  /// [withholdingBasisPoints] is income tax the client keeps back and pays
  /// to the tax office for the business (Spain's IRPF, Italy's ritenuta
  /// d'acconto): worked out on the net, taken off what the client pays.
  factory of(
    List<LineItem> lines, {
    int depositPercent = 0,
    int discountBasisPoints = 0,
    int withholdingBasisPoints = 0,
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
    final net = subtotal - discount;
    final withholding = roundDiv(net * withholdingBasisPoints, 10000);
    return DocumentTotals(
      labourNetMinor: labourNet,
      labourTaxMinor: labourTax,
      subtotalMinor: subtotal,
      discountMinor: discount,
      taxLines: taxLines,
      withholdingBasisPoints: withholdingBasisPoints,
      withholdingMinor: withholding,
      depositMinor: roundDiv((net + tax - withholding) * depositPercent, 100),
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

  /// Withheld income tax, 1500 = 15 % of the net (0 = none).
  final int withholdingBasisPoints;
  final int withholdingMinor;

  int get netMinor => subtotalMinor - discountMinor;
  int get taxMinor => taxLines.fold(0, (sum, t) => sum + t.taxMinor);

  /// Net plus VAT: the invoice total before any withholding.
  int get grossMinor => netMinor + taxMinor;

  /// What the client pays: [grossMinor] less the withheld income tax.
  int get totalMinor => grossMinor - withholdingMinor;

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
    withholdingBasisPoints,
    withholdingMinor,
  ];
}
