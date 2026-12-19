/// IBAN checks and the EPC QR code ("GiroCode") that European banking
/// apps scan to fill in a SEPA credit transfer. Everything is computed on
/// the phone; nothing is sent anywhere.
abstract final class Iban {
  /// Upper case, spaces removed: `de89 3704…` → `DE893704…`.
  static String normalize(String input) =>
      input.replaceAll(RegExp(r'\s+'), '').toUpperCase();

  /// Groups of four for printing: `DE89 3704 0044 …`.
  static String format(String iban) {
    final plain = normalize(iban);
    return [
      for (var i = 0; i < plain.length; i += 4)
        plain.substring(i, i + 4 > plain.length ? plain.length : i + 4),
    ].join(' ');
  }

  /// Structure and the ISO 13616 mod-97 check digits.
  static bool isValid(String input) {
    final iban = normalize(input);
    if (!RegExp(r'^[A-Z]{2}\d{2}[A-Z0-9]{11,30}$').hasMatch(iban)) {
      return false;
    }
    final moved = iban.substring(4) + iban.substring(0, 4);
    var remainder = 0;
    for (final unit in moved.codeUnits) {
      final digits = unit >= 65 ? '${unit - 55}' : String.fromCharCode(unit);
      for (final d in digits.codeUnits) {
        remainder = (remainder * 10 + d - 48) % 97;
      }
    }
    return remainder == 1;
  }
}

abstract final class Bic {
  static String normalize(String input) =>
      input.replaceAll(RegExp(r'\s+'), '').toUpperCase();

  /// Empty is fine (not needed inside the EEA); otherwise 8 or 11 chars.
  static bool isValid(String input) {
    final bic = normalize(input);
    return bic.isEmpty ||
        RegExp(r'^[A-Z]{4}[A-Z]{2}[A-Z0-9]{2}([A-Z0-9]{3})?$').hasMatch(bic);
  }
}

/// EPC069-12 "SEPA Credit Transfer" QR payload, version 002.
abstract final class SepaQr {
  /// The highest amount the standard allows: 999 999 999.99 EUR.
  static const maxMinor = 99999999999;

  /// The text to encode, or null when a QR can't be made: not euro, no
  /// valid IBAN, or an amount outside 0.01–999 999 999.99.
  static String? payload({
    required String name,
    required String iban,
    required String currencyCode,
    required int amountMinor,
    required String remittance,
    String bic = '',
  }) {
    if (currencyCode != 'EUR' || !Iban.isValid(iban) || !Bic.isValid(bic)) {
      return null;
    }
    if (amountMinor < 1 || amountMinor > maxMinor) return null;
    final euros = amountMinor ~/ 100;
    final cents = (amountMinor % 100).toString().padLeft(2, '0');
    String cut(String text, int max) {
      final flat = text.replaceAll(RegExp(r'[\r\n]+'), ' ').trim();
      return flat.length <= max ? flat : flat.substring(0, max);
    }

    return [
      'BCD',
      '002',
      '1', // UTF-8
      'SCT',
      Bic.normalize(bic),
      cut(name, 70),
      Iban.normalize(iban),
      'EUR$euros.$cents',
      '', // purpose
      '', // structured reference
      cut(remittance, 140),
    ].join('\n');
  }
}
