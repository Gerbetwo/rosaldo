/// Pure-Dart integer arithmetic helpers for 3-way fuel field auto-calculation.
abstract final class FuelMath {
  /// Computes total fuel cost (`minor`) from [quantityMilliUnits] and [unitPriceMinor].
  static int? computeTotalCostMinor({
    required int? quantityMilliUnits,
    required int? unitPriceMinor,
  }) {
    if (quantityMilliUnits == null ||
        unitPriceMinor == null ||
        quantityMilliUnits <= 0 ||
        unitPriceMinor <= 0) {
      return null;
    }
    return ((quantityMilliUnits * unitPriceMinor) + 500) ~/ 1000;
  }

  /// Computes fuel quantity (`milliUnits`) from [totalCostMinor] and [unitPriceMinor].
  static int? computeQuantityMilliUnits({
    required int? totalCostMinor,
    required int? unitPriceMinor,
  }) {
    if (totalCostMinor == null ||
        unitPriceMinor == null ||
        totalCostMinor <= 0 ||
        unitPriceMinor <= 0) {
      return null;
    }
    final scaled = totalCostMinor * 1000;
    return (scaled + (unitPriceMinor ~/ 2)) ~/ unitPriceMinor;
  }

  /// Computes unit price (`minor`) from [totalCostMinor] and [quantityMilliUnits].
  static int? computeUnitPriceMinor({
    required int? totalCostMinor,
    required int? quantityMilliUnits,
  }) {
    if (totalCostMinor == null ||
        quantityMilliUnits == null ||
        totalCostMinor <= 0 ||
        quantityMilliUnits <= 0) {
      return null;
    }
    final scaled = totalCostMinor * 1000;
    return (scaled + (quantityMilliUnits ~/ 2)) ~/ quantityMilliUnits;
  }

  /// Parses decimal quantity strings (e.g., `'5.25'` or `'5,250'`) to milli-units.
  static int? tryParseMilliUnits(String rawInput) {
    final normalized = rawInput.trim().replaceAll(',', '.');
    if (normalized.isEmpty) {
      return null;
    }
    final match = RegExp(r'^(\d+)(?:\.(\d+))?$').firstMatch(normalized);
    if (match == null) {
      return null;
    }
    final whole = int.parse(match.group(1)!);
    final rawFrac = match.group(2) ?? '';
    final padded = rawFrac.padRight(4, '0');
    final milli = int.parse(padded.substring(0, 3));
    final roundingDigit = int.parse(padded[3]);
    final total = whole * 1000 + milli + (roundingDigit >= 5 ? 1 : 0);
    return total > 0 ? total : null;
  }

  /// Formats [milliUnits] cleanly for form inputs or badges (`5250` -> `'5.25'`).
  static String formatMilliUnits(int milliUnits, {int maxDecimals = 3}) {
    final whole = milliUnits ~/ 1000;
    final frac = (milliUnits % 1000).toString().padLeft(3, '0');
    var trimmed = frac.substring(0, maxDecimals.clamp(0, 3));
    trimmed = trimmed.replaceFirst(RegExp(r'0+$'), '');
    if (trimmed.isEmpty) {
      return '$whole';
    }
    return '$whole.$trimmed';
  }
}
