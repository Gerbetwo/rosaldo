import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../expenses/domain/expense.dart';
import '../../../expenses/presentation/providers/expenses_providers.dart';
import '../../../settings/domain/vehicle_profile.dart';
import '../../../settings/presentation/providers/settings_providers.dart';
import '../../../shifts/domain/shift.dart';
import '../../../shifts/presentation/providers/shifts_providers.dart';
import '../../domain/dashboard_period.dart';
import '../../domain/period_metrics.dart';
import '../../domain/profitability_calculator.dart';

/// Combined reactive state rendered by the Dashboard screen.
class DashboardSnapshot {
  const DashboardSnapshot({
    required this.profile,
    required this.period,
    required this.metrics,
    required this.activeShift,
    required this.shiftsInPeriod,
    required this.expensesInPeriod,
  });

  final VehicleProfile profile;
  final DashboardPeriod period;
  final PeriodMetrics metrics;
  final Shift? activeShift;
  final List<Shift> shiftsInPeriod;
  final List<Expense> expensesInPeriod;
}

/// Clock provider allowing deterministic period tests.
final Provider<DateTime Function()> clockProvider =
    Provider<DateTime Function()>((Ref ref) => DateTime.now);

/// Holds the active [DashboardPeriod] filter (`Today`, `Week`, `Month`, `All`).
class DashboardPeriodNotifier extends Notifier<DashboardPeriod> {
  @override
  DashboardPeriod build() => DashboardPeriod.today;

  void selectPeriod(DashboardPeriod period) {
    state = period;
  }
}

final NotifierProvider<DashboardPeriodNotifier, DashboardPeriod>
dashboardPeriodProvider =
    NotifierProvider<DashboardPeriodNotifier, DashboardPeriod>(
      DashboardPeriodNotifier.new,
    );

/// Combines active vehicle profile, shifts, expenses, and selected period into
/// live [DashboardSnapshot] metrics.
final Provider<AsyncValue<DashboardSnapshot>> dashboardMetricsProvider =
    Provider<AsyncValue<DashboardSnapshot>>((Ref ref) {
      final period = ref.watch(dashboardPeriodProvider);
      final profileAsync = ref.watch(vehicleProfileProvider);
      final shiftsAsync = ref.watch(shiftsStreamProvider);
      final expensesAsync = ref.watch(expensesStreamProvider);
      final activeShiftAsync = ref.watch(activeShiftProvider);
      final now = ref.watch(clockProvider)();

      if (profileAsync.hasError) {
        return AsyncValue<DashboardSnapshot>.error(
          profileAsync.error!,
          profileAsync.stackTrace ?? StackTrace.current,
        );
      }
      if (shiftsAsync.hasError) {
        return AsyncValue<DashboardSnapshot>.error(
          shiftsAsync.error!,
          shiftsAsync.stackTrace ?? StackTrace.current,
        );
      }
      if (expensesAsync.hasError) {
        return AsyncValue<DashboardSnapshot>.error(
          expensesAsync.error!,
          expensesAsync.stackTrace ?? StackTrace.current,
        );
      }
      if (activeShiftAsync.hasError) {
        return AsyncValue<DashboardSnapshot>.error(
          activeShiftAsync.error!,
          activeShiftAsync.stackTrace ?? StackTrace.current,
        );
      }

      final profile = profileAsync.value;
      final shifts = shiftsAsync.value;
      final expenses = expensesAsync.value;

      if (profile == null ||
          shifts == null ||
          expenses == null ||
          activeShiftAsync.isLoading) {
        return const AsyncValue<DashboardSnapshot>.loading();
      }

      final bounds = period.boundsFor(now);
      final filteredShifts = _filterByDate<Shift>(
        items: shifts,
        getTimestamp: (Shift s) => s.startedAt,
        start: bounds.start,
        end: bounds.end,
      );
      final filteredExpenses = _filterByDate<Expense>(
        items: expenses,
        getTimestamp: (Expense e) => e.occurredAt,
        start: bounds.start,
        end: bounds.end,
      );

      final metrics = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: filteredShifts,
        expenses: filteredExpenses,
      );

      return AsyncValue<DashboardSnapshot>.data(
        DashboardSnapshot(
          profile: profile,
          period: period,
          metrics: metrics,
          activeShift: activeShiftAsync.value,
          shiftsInPeriod: filteredShifts,
          expensesInPeriod: filteredExpenses,
        ),
      );
    });

List<T> _filterByDate<T>({
  required List<T> items,
  required DateTime Function(T item) getTimestamp,
  DateTime? start,
  DateTime? end,
}) {
  if (start == null && end == null) {
    return items;
  }
  return items.where((T item) {
    final ts = getTimestamp(item);
    if (start != null && ts.isBefore(start)) {
      return false;
    }
    if (end != null && ts.isAfter(end)) {
      return false;
    }
    return true;
  }).toList();
}
