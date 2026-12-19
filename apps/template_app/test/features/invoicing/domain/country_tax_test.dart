import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/invoicing/domain/entities/country_preset.dart';
import 'package:template_app/features/invoicing/presentation/widgets/tax_label.dart';
import 'package:template_app/l10n/gen/app_localizations_de.dart';
import 'package:template_app/l10n/gen/app_localizations_en.dart';

void main() {
  test('every rate list starts with the standard rate and has no repeats', () {
    for (final country in CountryPreset.all) {
      final rates = country.rateChoicesBasisPoints;
      if (rates.isEmpty) continue;
      expect(
        rates.first,
        country.standardRateBasisPoints,
        reason: country.code,
      );
      expect(rates.toSet().length, rates.length, reason: country.code);
      expect(rates, contains(0), reason: country.code);
    }
  });

  test('common reduced rates for trades work', () {
    expect(CountryPreset.byCode('DE').rateChoicesBasisPoints, [1900, 700, 0]);
    expect(CountryPreset.byCode('FR').rateChoicesBasisPoints, contains(1000));
    expect(CountryPreset.byCode('IE').rateChoicesBasisPoints, contains(1350));
    expect(CountryPreset.byCode('BE').rateChoicesBasisPoints, contains(600));
  });

  test('the tax is named as the country names it', () {
    final en = AppLocalizationsEn();
    final de = AppLocalizationsDe();
    expect(taxLabel(de, 'DE'), 'MwSt.');
    expect(taxLabel(en, 'IE'), 'VAT');
    expect(taxLabel(en, 'AU'), 'GST');
    expect(taxLabel(de, 'CA'), 'GST');
    expect(taxLabel(en, 'US'), 'Tax');
    expect(taxRateLabel(de, 'DE', '19%'), 'MwSt. 19%');
    expect(taxRateLabel(en, 'AU', '10%'), 'GST 10%');
  });
}
