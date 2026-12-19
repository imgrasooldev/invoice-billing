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
    ),
    CountryPreset(
      code: 'AT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2000,
      rateChoicesBasisPoints: [2000, 1300, 1000, 0],
    ),
    CountryPreset(
      code: 'NL',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
      rateChoicesBasisPoints: [2100, 900, 0],
    ),
    CountryPreset(
      code: 'BE',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
      rateChoicesBasisPoints: [2100, 1200, 600, 0],
    ),
    CountryPreset(
      code: 'FR',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2000,
      rateChoicesBasisPoints: [2000, 1000, 550, 0],
    ),
    CountryPreset(
      code: 'ES',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
      rateChoicesBasisPoints: [2100, 1000, 400, 0],
    ),
    CountryPreset(
      code: 'PT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2300,
      rateChoicesBasisPoints: [2300, 1300, 600, 0],
    ),
    CountryPreset(
      code: 'IT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2200,
      rateChoicesBasisPoints: [2200, 1000, 400, 0],
    ),
    CountryPreset(
      code: 'PL',
      currencyCode: 'PLN',
      standardRateBasisPoints: 2300,
      rateChoicesBasisPoints: [2300, 800, 500, 0],
    ),
    CountryPreset(
      code: 'SE',
      currencyCode: 'SEK',
      standardRateBasisPoints: 2500,
      rateChoicesBasisPoints: [2500, 1200, 600, 0],
    ),
    CountryPreset(
      code: 'DK',
      currencyCode: 'DKK',
      standardRateBasisPoints: 2500,
      rateChoicesBasisPoints: [2500, 0],
    ),
    CountryPreset(
      code: 'FI',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2550,
      rateChoicesBasisPoints: [2550, 1000, 0],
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

  @override
  List<Object?> get props => [
    code,
    currencyCode,
    standardRateBasisPoints,
    rateChoicesBasisPoints,
    taxName,
  ];
}
