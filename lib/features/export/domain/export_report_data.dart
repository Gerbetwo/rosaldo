import '../../dashboard/domain/period_metrics.dart';
import '../../expenses/domain/expense.dart';
import '../../settings/domain/vehicle_profile.dart';
import '../../shifts/domain/shift.dart';
import 'export_date_range.dart';

/// Aggregated expense breakdown row for a single [ExpenseCategory].
class CategoryExpenseSummary {
  const CategoryExpenseSummary({
    required this.category,
    required this.count,
    required this.totalAmountMinor,
    required this.percentOfTotalExpenses,
  });

  final ExpenseCategory category;
  final int count;
  final int totalAmountMinor;

  /// Presentation percentage (`0.0`–`100.0`).
  final double percentOfTotalExpenses;
}

/// Aggregated expense breakdown row for an [ExpensePaidBy] source.
class PaidByExpenseSummary {
  const PaidByExpenseSummary({
    required this.paidBy,
    required this.count,
    required this.totalAmountMinor,
  });

  final ExpensePaidBy paidBy;
  final int count;
  final int totalAmountMinor;
}

/// Chronological shift row enriched with linked expenses and shift net profit.
class ShiftReportRow {
  const ShiftReportRow({
    required this.shift,
    required this.linkedExpensesMinor,
    required this.shiftNetMinor,
  });

  final Shift shift;
  final int linkedExpensesMinor;
  final int shiftNetMinor;
}

/// Chronological fuel log row enriched with odometer delta & fuel efficiency.
class FuelLogReportRow {
  const FuelLogReportRow({
    required this.expense,
    this.distanceSincePrevKm,
    this.kmPerFuelUnit,
  });

  final Expense expense;
  final int? distanceSincePrevKm;
  final double? kmPerFuelUnit;
}

/// Chronological expense row enriched with its linked shift timestamp.
class ExpenseReportRow {
  const ExpenseReportRow({required this.expense, this.linkedShiftDate});

  final Expense expense;
  final DateTime? linkedShiftDate;
}

/// Complete, immutable snapshot consumed by Excel and plain-text exporters.
class ExportReportData {
  const ExportReportData({
    required this.profile,
    required this.dateRange,
    required this.generatedAt,
    required this.metrics,
    required this.shifts,
    required this.fuelLogs,
    required this.expenses,
    required this.categoryBreakdown,
    required this.paidByBreakdown,
    required this.totalGrossFaresMinor,
    required this.totalCashEarningsMinor,
    required this.totalDigitalEarningsMinor,
    required this.totalTipsMinor,
    required this.openShiftsCount,
    required this.closedShiftsCount,
    required this.totalTripsCount,
  });

  final VehicleProfile profile;
  final ExportDateRange dateRange;
  final DateTime generatedAt;
  final PeriodMetrics metrics;
  final List<ShiftReportRow> shifts;
  final List<FuelLogReportRow> fuelLogs;
  final List<ExpenseReportRow> expenses;
  final List<CategoryExpenseSummary> categoryBreakdown;
  final List<PaidByExpenseSummary> paidByBreakdown;
  final int totalGrossFaresMinor;
  final int totalCashEarningsMinor;
  final int totalDigitalEarningsMinor;
  final int totalTipsMinor;
  final int openShiftsCount;
  final int closedShiftsCount;
  final int totalTripsCount;

  bool get hasData => shifts.isNotEmpty || expenses.isNotEmpty;
}
