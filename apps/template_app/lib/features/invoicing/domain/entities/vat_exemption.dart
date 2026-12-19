/// The legal sentence a small business that doesn't charge VAT prints on
/// its invoices, in the country's own language (it is a legal reference,
/// so it is not translated with the app).
abstract final class VatExemption {
  /// Empty when the country has no standard wording.
  static String noteFor(String countryCode) => switch (countryCode) {
    'DE' => 'Gemäß § 19 UStG wird keine Umsatzsteuer berechnet.',
    'AT' =>
      'Umsatzsteuerfrei aufgrund der Kleinunternehmerregelung '
          'gemäß § 6 Abs. 1 Z 27 UStG.',
    'FR' => 'TVA non applicable, art. 293 B du CGI.',
    'BE' =>
      'Petite entreprise soumise au régime particulier de franchise de '
          'la taxe. TVA non applicable.',
    'LU' => 'Franchise de TVA – art. 57 de la loi TVA.',
    'NL' => 'Btw vrijgesteld op grond van de kleineondernemersregeling (KOR).',
    'IT' =>
      'Operazione in franchigia da IVA ai sensi dell’art. 1, commi 54–89, '
          'L. 190/2014.',
    'PT' => 'IVA – regime de isenção, art. 53.º do CIVA.',
    _ => '',
  };
}
