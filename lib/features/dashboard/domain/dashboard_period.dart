import '../../../core/utils/date_helpers.dart';

/// Selectable time windows for Dashboard profitability summaries.
enum DashboardPeriod {
  today('Today'),
  week('Week'),
  month('Month'),
  all('All');

  const DashboardPeriod(this.label);

  /// Short label displayed in the Dashboard segmented control.
  final String label;

  /// Returns inclusive local `(start, end)` bounds for [referenceNow], or `null`
  /// for unbounded [all].
  ({DateTime? start, DateTime? end}) boundsFor(DateTime referenceNow) {
    return switch (this) {
      DashboardPeriod.today => (
        start: DateHelpers.startOfDay(referenceNow),
        end: DateHelpers.endOfDay(referenceNow),
      ),
      DashboardPeriod.week => (
        start: DateHelpers.startOfWeek(referenceNow),
        end: DateHelpers.endOfDay(referenceNow),
      ),
      DashboardPeriod.month => (
        start: DateHelpers.startOfMonth(referenceNow),
        end: DateHelpers.endOfDay(referenceNow),
      ),
      DashboardPeriod.all => (start: null, end: null),
    };
  }
}
