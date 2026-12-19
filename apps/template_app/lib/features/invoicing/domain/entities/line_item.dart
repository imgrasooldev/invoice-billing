import 'package:equatable/equatable.dart';

/// One row of an estimate or invoice.
///
/// Money is never a `double`: [unitPriceMinor] is in minor units (cents),
/// [quantityMilli] in thousandths (1.5 h = 1500), and [taxRateBasisPoints]
/// in hundredths of a percent (13.5 % = 1350). All maths is integer maths.
class LineItem extends Equatable {
  const new({
    required this.description,
    required this.quantityMilli,
    required this.unitPriceMinor,
    required this.taxRateBasisPoints,
    this.unit = '',
    this.discountBasisPoints = 0,
    this.isLabour = false,
  });

  static const descriptionMaxLength = 200;

  final String description;
  final int quantityMilli;
  final int unitPriceMinor;
  final int taxRateBasisPoints;

  /// Free text such as `h`, `m` or `pcs`. Empty means "each".
  final String unit;

  /// Discount on this row only, 1000 = 10 %.
  final int discountBasisPoints;

  /// Work time rather than materials. Shown apart on the document, as
  /// German household clients can deduct labour (§ 35a EStG).
  final bool isLabour;

  /// Units that mean time: lines in these start as labour.
  static bool isTimeUnit(String unit) => const {
    'h',
    'hr',
    'hrs',
    'hour',
    'hours',
    'std',
    'std.',
    'stunde',
    'stunden',
    'heure',
    'heures',
    'hora',
    'horas',
    'uur',
    'u',
  }.contains(unit.trim().toLowerCase());

  /// Quantity × price, before this row's discount.
  int get grossMinor => roundDiv(quantityMilli * unitPriceMinor, 1000);

  int get discountMinor => roundDiv(grossMinor * discountBasisPoints, 10000);

  /// Net amount of this row after its own discount, rounded half away from
  /// zero to whole cents.
  int get netMinor => grossMinor - discountMinor;

  LineItem copyWith({
    String? description,
    int? quantityMilli,
    int? unitPriceMinor,
    int? taxRateBasisPoints,
    String? unit,
    int? discountBasisPoints,
    bool? isLabour,
  }) => LineItem(
    description: description ?? this.description,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    unitPriceMinor: unitPriceMinor ?? this.unitPriceMinor,
    taxRateBasisPoints: taxRateBasisPoints ?? this.taxRateBasisPoints,
    unit: unit ?? this.unit,
    discountBasisPoints: discountBasisPoints ?? this.discountBasisPoints,
    isLabour: isLabour ?? this.isLabour,
  );

  @override
  List<Object?> get props => [
    description,
    quantityMilli,
    unitPriceMinor,
    taxRateBasisPoints,
    unit,
    discountBasisPoints,
    isLabour,
  ];
}

/// Integer division rounded half away from zero, the commercial rounding
/// used on invoices across Europe.
int roundDiv(int numerator, int denominator) {
  assert(denominator > 0, 'denominator must be positive');
  final half = denominator ~/ 2;
  return numerator >= 0
      ? (numerator + half) ~/ denominator
      : -((-numerator + half) ~/ denominator);
}
