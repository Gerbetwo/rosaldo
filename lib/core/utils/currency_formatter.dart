import 'package:intl/intl.dart';

/// Formats and parses integer monetary amounts without floating-point storage.
abstract final class CurrencyFormatter {
  static const Set<String> _zeroDecimalCurrencies = <String>{
    'COP',
    'CLP',
    'JPY',
    'KRW',
    'PYG',
    'VND',
  };

  /// Returns how many decimal places [currencyCode] displays (`0` for COP).
  static int decimalDigitsFor(String currencyCode) {
    return _zeroDecimalCurrencies.contains(currencyCode.toUpperCase()) ? 0 : 2;
  }

  /// Formats stored integer [amountMinor] according to [currencyCode] & [symbol].
  static String formatAmount(
    int amountMinor, {
    required String currencyCode,
    String symbol = r'$',
    String? locale,
  }) {
    final decimals = decimalDigitsFor(currencyCode);
    if (decimals == 0) {
      return formatWhole(
        amountMinor,
        symbol: symbol,
        locale: locale ?? 'es_CO',
      );
    }

    final resolvedLocale = locale ?? 'en_US';
    final formatter = NumberFormat.decimalPatternDigits(
      locale: resolvedLocale,
      decimalDigits: decimals,
    );
    final divisor = _pow10(decimals);
    final formattedAbs = formatter.format(amountMinor.abs() / divisor);
    return amountMinor < 0 ? '-$symbol$formattedAbs' : '$symbol$formattedAbs';
  }

  /// Formats a presentation-only KPI rate expressed in minor units per unit.
  static String formatPresentationRate(
    double minorPerUnit, {
    required String currencyCode,
    String symbol = r'$',
    String? locale,
  }) {
    final decimals = decimalDigitsFor(currencyCode);
    final resolvedLocale = locale ?? (decimals == 0 ? 'es_CO' : 'en_US');
    final formatter = NumberFormat.decimalPatternDigits(
      locale: resolvedLocale,
      decimalDigits: decimals,
    );
    final divisor = _pow10(decimals);
    final majorAbs = minorPerUnit.abs() / divisor;
    final formattedAbs = formatter.format(majorAbs);
    return minorPerUnit < 0 ? '-$symbol$formattedAbs' : '$symbol$formattedAbs';
  }

  /// Parses user-entered currency input into exact integer minor units.
  ///
  /// Uses string parsing for decimal currencies to prevent float rounding drift.
  static int? tryParseInput(String rawInput, {required String currencyCode}) {
    final decimals = decimalDigitsFor(currencyCode);
    if (decimals == 0) {
      return tryParseWhole(rawInput);
    }

    var cleaned = rawInput.trim().replaceAll(RegExp(r'[^0-9.,-]'), '');
    if (cleaned.isEmpty || cleaned == '-') {
      return null;
    }

    final isNegative = cleaned.startsWith('-');
    cleaned = cleaned.replaceAll('-', '');
    if (cleaned.isEmpty) {
      return null;
    }

    // Treat the last separator ('.' or ',') with <= 2 trailing digits as decimal.
    final lastDot = cleaned.lastIndexOf('.');
    final lastComma = cleaned.lastIndexOf(',');
    final lastSep = lastDot > lastComma ? lastDot : lastComma;

    String wholePart;
    String fracPart = '';
    if (lastSep >= 0) {
      final afterSep = cleaned.substring(lastSep + 1);
      if (afterSep.length <= decimals) {
        wholePart = cleaned
            .substring(0, lastSep)
            .replaceAll(RegExp(r'[.,]'), '');
        fracPart = afterSep;
      } else {
        wholePart = cleaned.replaceAll(RegExp(r'[.,]'), '');
      }
    } else {
      wholePart = cleaned;
    }

    if (wholePart.isEmpty && fracPart.isEmpty) {
      return null;
    }

    final parsedWhole = wholePart.isEmpty ? 0 : int.tryParse(wholePart);
    if (parsedWhole == null) {
      return null;
    }

    final paddedFrac = fracPart.padRight(decimals, '0').substring(0, decimals);
    final parsedFrac = int.tryParse(paddedFrac);
    if (parsedFrac == null) {
      return null;
    }

    final total = parsedWhole * _pow10(decimals) + parsedFrac;
    return isNegative ? -total : total;
  }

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
