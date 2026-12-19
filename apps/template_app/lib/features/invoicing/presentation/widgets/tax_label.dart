import '../../../../l10n/l10n.dart';
import '../../domain/entities/country_preset.dart';

/// The tax's name as the business's country knows it: VAT in Europe
/// (in the app's language), GST in Australia and Canada, plain "tax"
/// elsewhere.
String taxLabel(AppLocalizations l10n, String countryCode) =>
    switch (CountryPreset.byCode(countryCode).taxName) {
      TaxName.vat => l10n.pdfVat,
      TaxName.gst => 'GST',
      TaxName.salesTax => l10n.taxGeneric,
    };

/// "VAT 19%" in the app's language, or "GST 10%".
String taxRateLabel(AppLocalizations l10n, String countryCode, String rate) =>
    CountryPreset.byCode(countryCode).taxName == TaxName.vat
    ? l10n.totalsVat(rate)
    : '${taxLabel(l10n, countryCode)} $rate';
