import 'package:intl/intl.dart';

/// Formats and parses integer monetary amounts without floating-point storage.
abstract final class CurrencyFormatter {
  /// Formats a whole-unit monetary integer (e.g., COP pesos) with grouping.
  static String formatWhole(
    int amount, {
    String symbol = r'$',
    String locale = 'es_CO',
  }) {
    final formatter = NumberFormat.decimalPattern(locale);
    final formattedAbs = formatter.format(amount.abs());
    return amount < 0 ? '-$symbol$formattedAbs' : '$symbol$formattedAbs';
  }

  /// Formats an integer minor-unit amount (e.g., cents) for presentation only.
  static String formatMinorUnits(
    int minorUnits, {
    int decimalDigits = 2,
    String symbol = r'$',
    String locale = 'en_US',
  }) {
    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    );
    final divisor = _pow10(decimalDigits);
    return formatter.format(minorUnits / divisor);
  }

  /// Parses a user-entered whole-unit integer string, ignoring formatting separators.
  static int? tryParseWhole(String rawInput) {
    final normalized = rawInput.replaceAll(RegExp(r'[^0-9-]'), '');
    if (normalized.isEmpty || normalized == '-') {
      return null;
    }
    return int.tryParse(normalized);
  }

  static int _pow10(int exponent) {
    var result = 1;
    for (var i = 0; i < exponent; i++) {
      result *= 10;
    }
    return result;
  }
}
