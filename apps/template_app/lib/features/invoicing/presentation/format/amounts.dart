import 'package:intl/intl.dart';

/// Display and input of money, quantities and rates. Storage is always
/// integer minor units; doubles appear only at the very edge, for display.
abstract final class Amounts {
  /// `€1,240.50` / `1.240,50 €`, following the app language.
  static String money(int minor, String currencyCode) =>
      NumberFormat.simpleCurrency(name: currencyCode).format(minor / 100);

  /// `1.5` from 1500 thousandths; no trailing zeros.
  static String quantity(int milli) {
    final format = NumberFormat.decimalPattern()..maximumFractionDigits = 3;
    return format.format(milli / 1000);
  }

  /// `13.5 %` from 1350 basis points.
  static String rate(int basisPoints) {
    final format = NumberFormat.decimalPattern()..maximumFractionDigits = 2;
    return '${format.format(basisPoints / 100)} %';
  }

  /// Plain number for an input field: `9.43` (minor 943), `1.5` (milli).
  static String editable(int value, int decimals) {
    if (value == 0) return '';
    final format = NumberFormat.decimalPattern()
      ..minimumFractionDigits = 0
      ..maximumFractionDigits = decimals
      ..turnOffGrouping();
    var divisor = 1;
    for (var i = 0; i < decimals; i++) {
      divisor *= 10;
    }
    return format.format(value / divisor);
  }

  /// Parses what people type — `9.43`, `9,43`, `1 240,5` — into an integer
  /// with [decimals] places (2 for money, 3 for quantities, 2 for rates).
  /// Returns null when it is not a number.
  static int? parse(String text, {required int decimals}) {
    var cleaned = text.trim().replaceAll(RegExp(r'[\s  ]'), '');
    if (cleaned.isEmpty) return null;
    final lastSeparator = cleaned.lastIndexOf(RegExp('[.,]'));
    String whole;
    var fraction = '';
    if (lastSeparator >= 0 &&
        cleaned.length - lastSeparator - 1 <= decimals &&
        cleaned.length - lastSeparator - 1 > 0) {
      whole = cleaned.substring(0, lastSeparator);
      fraction = cleaned.substring(lastSeparator + 1);
    } else {
      whole = cleaned;
    }
    whole = whole.replaceAll(RegExp('[.,]'), '');
    if (whole.isEmpty) whole = '0';
    if (!RegExp(r'^\d+$').hasMatch(whole) ||
        !RegExp(r'^\d*$').hasMatch(fraction)) {
      return null;
    }
    cleaned = '$whole${fraction.padRight(decimals, '0')}';
    return int.tryParse(cleaned);
  }
}
