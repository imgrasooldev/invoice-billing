import 'package:equatable/equatable.dart';

/// Where the business is: its currency and usual standard VAT / GST rate.
/// The rate is only a starting point; the user can change it.
class CountryPreset extends Equatable {
  const new({
    required this.code,
    required this.currencyCode,
    required this.standardRateBasisPoints,
  });

  /// ISO 3166-1 alpha-2.
  final String code;
  final String currencyCode;
  final int standardRateBasisPoints;

  static const all = <CountryPreset>[
    CountryPreset(
      code: 'IE',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2300,
    ),
    CountryPreset(
      code: 'GB',
      currencyCode: 'GBP',
      standardRateBasisPoints: 2000,
    ),
    CountryPreset(
      code: 'DE',
      currencyCode: 'EUR',
      standardRateBasisPoints: 1900,
    ),
    CountryPreset(
      code: 'AT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2000,
    ),
    CountryPreset(
      code: 'NL',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
    ),
    CountryPreset(
      code: 'BE',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
    ),
    CountryPreset(
      code: 'FR',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2000,
    ),
    CountryPreset(
      code: 'ES',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2100,
    ),
    CountryPreset(
      code: 'PT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2300,
    ),
    CountryPreset(
      code: 'IT',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2200,
    ),
    CountryPreset(
      code: 'PL',
      currencyCode: 'PLN',
      standardRateBasisPoints: 2300,
    ),
    CountryPreset(
      code: 'SE',
      currencyCode: 'SEK',
      standardRateBasisPoints: 2500,
    ),
    CountryPreset(
      code: 'DK',
      currencyCode: 'DKK',
      standardRateBasisPoints: 2500,
    ),
    CountryPreset(
      code: 'FI',
      currencyCode: 'EUR',
      standardRateBasisPoints: 2550,
    ),
    CountryPreset(code: 'US', currencyCode: 'USD', standardRateBasisPoints: 0),
    CountryPreset(
      code: 'CA',
      currencyCode: 'CAD',
      standardRateBasisPoints: 500,
    ),
    CountryPreset(
      code: 'AU',
      currencyCode: 'AUD',
      standardRateBasisPoints: 1000,
    ),
  ];

  static CountryPreset byCode(String code) =>
      all.firstWhere((c) => c.code == code, orElse: () => all.first);

  @override
  List<Object?> get props => [code, currencyCode, standardRateBasisPoints];
}
