import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/core/utils/date_helpers.dart';

void main() {
  group('DateHelpers', () {
    test('computes day, week, and month boundaries', () {
      final wednesday = DateTime(2026, 12, 9, 14, 35);
      expect(DateHelpers.startOfDay(wednesday), DateTime(2026, 12, 9));
      expect(
        DateHelpers.endOfDay(wednesday),
        DateTime(2026, 12, 9, 23, 59, 59, 999),
      );
      expect(DateHelpers.startOfWeek(wednesday), DateTime(2026, 12, 7));
      expect(DateHelpers.startOfMonth(wednesday), DateTime(2026, 12, 1));
    });

    test('formats ISO dates, times, and durations', () {
      final sample = DateTime(2026, 12, 5, 9, 7);
      expect(DateHelpers.formatIsoDate(sample), '2026-12-05');
      expect(DateHelpers.formatTime24(sample), '09:07');
      expect(
        DateHelpers.formatDuration(const Duration(hours: 8, minutes: 45)),
        '8h 45m',
      );
    });
  });
}
