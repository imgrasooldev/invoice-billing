import 'package:equatable/equatable.dart';

/// What the sales tax is called where the business is.
enum TaxName { vat, gst, salesTax }

/// Where the business is: its currency and usual standard VAT / GST rate.
/// The rate is only a starting point; the user can change it.
class CountryPreset extends Equatable {
  const new({
    required this.code,
    required this.currencyCode,
    required this.standardRateBasisPoints,
    this.rateChoicesBasisPoints = const [],
    this.taxName = TaxName.vat,
    this.invoicePrefix = 'INV',
    this.estimatePrefix = 'EST',
    this.creditNotePrefix = 'CN',
    this.withholdingChoicesBasisPoints = const [],
  });

  /// ISO 3166-1 alpha-2.
  final String code;
  final String currencyCode;
  final int standardRateBasisPoints;

  /// Rates a tradesperson there commonly charges, standard first, offered
  /// as one-tap choices on a line. Reduced rates cover things like
  /// renovation work on homes; the user still decides what applies.
  final List<int> rateChoicesBasisPoints;

  final TaxName taxName;

  /// Usual starts of document numbers there, in the local language
  /// (`RE-2027-001` in Germany, `FAC-2027-001` in France).
  final String invoicePrefix;
  final String estimatePrefix;
  final String creditNotePrefix;

  /// Usual rates of income tax that business clients withhold from a
  /// self-employed person's invoice there (Spain's IRPF 15 % / 7 % for the
  /// first years, Portugal's retenção, Italy's ritenuta d'acconto). Empty
  /// where invoices carry none.
  final List<int> withholdingChoicesBasisPoints;

  bool get usesWithholding => withholdingChoicesBasisPoints.isNotEmpty;

  static const all = <CountryPreset>[
    CountryPreset(
      code: 'IE',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2300,
      rateChoicesBasisPoints: [2300, 1350, 0],
    ),
    CountryPreset(
      code: 'GB',
      currencyCode: 'GBP',
      standardRateBasisPoints: 2000,
      rateChoicesBasisPoints: [2000, 500, 0],
    ),
    CountryPreset(
      code: 'DE',
      currencyCode: 'EUR',
      standardRateBasisPoints: 1900,
      rateChoicesBasisPoints: [1900, 700, 0],
      invoicePrefix: 'RE',
      estimatePrefix: 'AN',
      creditNotePrefix: 'GS',
    ),
    CountryPreset(
      code: 'AT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2000,
      rateChoicesBasisPoints: [2000, 1300, 1000, 0],
      invoicePrefix: 'RE',
      estimatePrefix: 'AN',
      creditNotePrefix: 'GS',
    ),
    CountryPreset(
      code: 'NL',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
      rateChoicesBasisPoints: [2100, 900, 0],
      invoicePrefix: 'F',
      estimatePrefix: 'OFF',
      creditNotePrefix: 'CR',
    ),
    CountryPreset(
      code: 'BE',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
      rateChoicesBasisPoints: [2100, 1200, 600, 0],
      invoicePrefix: 'FAC',
      estimatePrefix: 'DEV',
      creditNotePrefix: 'NC',
    ),
    CountryPreset(
      code: 'FR',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2000,
      rateChoicesBasisPoints: [2000, 1000, 550, 0],
      invoicePrefix: 'FAC',
      estimatePrefix: 'DEV',
      creditNotePrefix: 'AV',
    ),
    CountryPreset(
      code: 'ES',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
      rateChoicesBasisPoints: [2100, 1000, 400, 0],
      invoicePrefix: 'FAC',
      estimatePrefix: 'PRE',
      creditNotePrefix: 'REC',
      withholdingChoicesBasisPoints: [1500, 700],
    ),
    CountryPreset(
      code: 'PT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2300,
      rateChoicesBasisPoints: [2300, 1300, 600, 0],
      invoicePrefix: 'FT',
      estimatePrefix: 'ORC',
      creditNotePrefix: 'NC',
      withholdingChoicesBasisPoints: [2500, 1150],
    ),
    CountryPreset(
      code: 'IT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2200,
      rateChoicesBasisPoints: [2200, 1000, 400, 0],
      invoicePrefix: 'FT',
      estimatePrefix: 'PREV',
      creditNotePrefix: 'NC',
      withholdingChoicesBasisPoints: [2000],
    ),
    CountryPreset(
      code: 'PL',
      currencyCode: 'PLN',
      standardRateBasisPoints: 2300,
      rateChoicesBasisPoints: [2300, 800, 500, 0],
      invoicePrefix: 'FV',
      estimatePrefix: 'OF',
      creditNotePrefix: 'KOR',
    ),
    CountryPreset(
      code: 'SE',
      currencyCode: 'SEK',
      standardRateBasisPoints: 2500,
      rateChoicesBasisPoints: [2500, 1200, 600, 0],
      invoicePrefix: 'F',
      estimatePrefix: 'OFF',
      creditNotePrefix: 'KF',
    ),
    CountryPreset(
      code: 'DK',
      currencyCode: 'DKK',
      standardRateBasisPoints: 2500,
      rateChoicesBasisPoints: [2500, 0],
      invoicePrefix: 'F',
      estimatePrefix: 'TB',
      creditNotePrefix: 'KN',
    ),
    CountryPreset(
      code: 'FI',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2550,
      rateChoicesBasisPoints: [2550, 1000, 0],
      invoicePrefix: 'L',
      estimatePrefix: 'TAR',
      creditNotePrefix: 'HL',
    ),
    CountryPreset(
      code: 'US',
      currencyCode: 'USD',
      standardRateBasisPoints: 0,
      taxName: TaxName.salesTax,
    ),
    CountryPreset(
      code: 'CA',
      currencyCode: 'CAD',
      standardRateBasisPoints: 500,
      rateChoicesBasisPoints: [500, 1300, 1500, 0],
      taxName: TaxName.gst,
    ),
    CountryPreset(
      code: 'AU',
      currencyCode: 'AUD',
      standardRateBasisPoints: 1000,
      rateChoicesBasisPoints: [1000, 0],
      taxName: TaxName.gst,
    ),
  ];

  static CountryPreset byCode(String code) =>
      all.firstWhere((c) => c.code == code, orElse: () => all.first);

  /// The preset for [code], or null when the app has none for it.
  static CountryPreset? maybeByCode(String? code) {
    final upper = code?.toUpperCase();
    for (final c in all) {
      if (c.code == upper) return c;
    }
    return null;
  }

  @override
  List<Object?> get props => [
    code,
    currencyCode,
    standardRateBasisPoints,
    rateChoicesBasisPoints,
    taxName,
    invoicePrefix,
    estimatePrefix,
    creditNotePrefix,
    withholdingChoicesBasisPoints,
  ];
}
