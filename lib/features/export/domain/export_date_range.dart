import 'package:intl/intl.dart';

import '../../../core/utils/date_helpers.dart';

/// Supported quick-select date presets for financial reports.
enum ExportPreset {
  thisWeek('This Week'),
  lastWeek('Last Week'),
  thisMonth('This Month'),
  lastMonth('Last Month'),
  today('Today'),
  allTime('All Time'),
  custom('Custom');

  const ExportPreset(this.label);

  /// Display label for preset chips.
  final String label;
}

/// Inclusive local date-time range used to filter shifts and expenses for export.
class ExportDateRange {
  const ExportDateRange._({
    required this.preset,
    required this.start,
    required this.end,
  });

  /// Resolves an [ExportDateRange] for [preset] relative to [referenceNow].
  factory ExportDateRange.fromPreset(
    ExportPreset preset, {
    DateTime? referenceNow,
  }) {
    final now = referenceNow ?? DateTime.now();
    switch (preset) {
      case ExportPreset.today:
        return ExportDateRange._(
          preset: preset,
          start: DateHelpers.startOfDay(now),
          end: DateHelpers.endOfDay(now),
        );
      case ExportPreset.thisWeek:
        final weekStart = DateHelpers.startOfWeek(now);
        final weekEnd = DateHelpers.endOfDay(
          weekStart.add(const Duration(days: 6)),
        );
        return ExportDateRange._(
          preset: preset,
          start: weekStart,
          end: weekEnd,
        );
      case ExportPreset.lastWeek:
        final currentWeekStart = DateHelpers.startOfWeek(now);
        final lastWeekStart = currentWeekStart.subtract(
          const Duration(days: 7),
        );
        final lastWeekEnd = DateHelpers.endOfDay(
          currentWeekStart.subtract(const Duration(days: 1)),
        );
        return ExportDateRange._(
          preset: preset,
          start: lastWeekStart,
          end: lastWeekEnd,
        );
      case ExportPreset.thisMonth:
        final monthStart = DateHelpers.startOfMonth(now);
        final monthEnd = DateHelpers.endOfDay(
          DateTime(now.year, now.month + 1, 0),
        );
        return ExportDateRange._(
          preset: preset,
          start: monthStart,
          end: monthEnd,
        );
      case ExportPreset.lastMonth:
        final lastMonthStart = DateTime(now.year, now.month - 1);
        final lastMonthEnd = DateHelpers.endOfDay(
          DateTime(now.year, now.month, 0),
        );
        return ExportDateRange._(
          preset: preset,
          start: lastMonthStart,
          end: lastMonthEnd,
        );
      case ExportPreset.allTime:
        return const ExportDateRange._(
          preset: ExportPreset.allTime,
          start: null,
          end: null,
        );
      case ExportPreset.custom:
        return ExportDateRange.custom(start: now, end: now);
    }
  }

  /// Creates an inclusive normalized custom date range (`00:00:00` to `23:59:59.999`).
  factory ExportDateRange.custom({
    required DateTime start,
    required DateTime end,
  }) {
    final normalizedStart = DateHelpers.startOfDay(start);
    final normalizedEnd = DateHelpers.endOfDay(end);
    if (normalizedEnd.isBefore(normalizedStart)) {
      return ExportDateRange._(
        preset: ExportPreset.custom,
        start: DateHelpers.startOfDay(end),
        end: DateHelpers.endOfDay(start),
      );
    }
    return ExportDateRange._(
      preset: ExportPreset.custom,
      start: normalizedStart,
      end: normalizedEnd,
    );
  }

  final ExportPreset preset;
  final DateTime? start;
  final DateTime? end;

  bool get isAllTime => start == null && end == null;

  /// Returns `true` if [timestamp] falls inclusively within this range.
  bool contains(DateTime timestamp) {
    if (start != null && timestamp.isBefore(start!)) {
      return false;
    }
    if (end != null && timestamp.isAfter(end!)) {
      return false;
    }
    return true;
  }

  /// Human-readable period string (e.g., `Dec 1, 2026 – Dec 5, 2026`).
  String formatReadable() {
    if (start == null || end == null) {
      return 'All Time';
    }
    final fmt = DateFormat('MMM d, y');
    final startLabel = fmt.format(start!);
    final endLabel = fmt.format(end!);
    if (startLabel == endLabel) {
      return startLabel;
    }
    return '$startLabel – $endLabel';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ExportDateRange &&
            other.preset == preset &&
            other.start == start &&
            other.end == end;
  }

  @override
  int get hashCode => Object.hash(preset, start, end);
}
