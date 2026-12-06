import 'package:intl/intl.dart';

/// Date and duration helpers for shifts, expenses, and reporting ranges.
abstract final class DateHelpers {
  static final DateFormat _shortDateFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _timeFormat = DateFormat('HH:mm');

  /// Returns local midnight for [date].
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Returns the inclusive end of day (`23:59:59.999`) for [date].
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  /// Returns Monday 00:00 of the week containing [date].
  static DateTime startOfWeek(DateTime date) {
    final dayStart = startOfDay(date);
    return dayStart.subtract(
      Duration(days: dayStart.weekday - DateTime.monday),
    );
  }

  /// Returns the first day of the month at 00:00 for [date].
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month);
  }

  /// Formats [date] as `YYYY-MM-DD`.
  static String formatIsoDate(DateTime date) {
    return _shortDateFormat.format(date);
  }

  /// Formats [date] as 24-hour `HH:mm`.
  static String formatTime24(DateTime date) {
    return _timeFormat.format(date);
  }

  /// Formats [duration] as `Xh Ym` for shift summaries.
  static String formatDuration(Duration duration) {
    final totalMinutes = duration.inMinutes;
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    return '${hours}h ${minutes}m';
  }

  /// Creates a locale-aware [DateFormat] that falls back cleanly when `intl`
  /// locale symbol tables have not yet been initialized (e.g., pure-Dart tests).
  static DateFormat safeDateFormat(String pattern, [String? localeName]) {
    if (localeName != null && !localeName.startsWith('en')) {
      try {
        if (DateFormat.localeExists(localeName)) {
          return DateFormat(pattern, localeName);
        }
      } on Exception {
        // Fall through to default built-in en_US date symbols.
      }
    }
    return DateFormat(pattern);
  }

  /// Formats an inclusive date range cleanly, falling back to [allTimeLabel].
  static String formatReadableRange(
    DateTime? start,
    DateTime? end, {
    String? localeName,
    String allTimeLabel = 'All Time',
  }) {
    if (start == null || end == null) {
      return allTimeLabel;
    }
    final fmt = safeDateFormat('MMM d, y', localeName);
    final startLabel = fmt.format(start);
    final endLabel = fmt.format(end);
    return startLabel == endLabel ? startLabel : '$startLabel – $endLabel';
  }
}
