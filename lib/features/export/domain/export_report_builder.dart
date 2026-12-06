import '../../dashboard/domain/profitability_calculator.dart';
import '../../expenses/domain/expense.dart';
import '../../settings/domain/vehicle_profile.dart';
import '../../shifts/domain/shift.dart';
import 'export_date_range.dart';
import 'export_report_data.dart';

/// Pure-Dart aggregator that transforms raw shifts & expenses into [ExportReportData]
/// using [ProfitabilityCalculator] as the single source of financial truth.
abstract final class ExportReportBuilder {
  /// Builds an [ExportReportData] snapshot for [dateRange].
  static ExportReportData build({
    required VehicleProfile profile,
    required List<Shift> allShifts,
    required List<Expense> allExpenses,
    required ExportDateRange dateRange,
    DateTime? generatedAt,
  }) {
    final shiftsById = <String, Shift>{
      for (final Shift shift in allShifts) shift.id: shift,
    };

    final filteredShifts =
        allShifts.where((Shift s) => dateRange.contains(s.startedAt)).toList()
          ..sort((Shift a, Shift b) {
            final timeCmp = a.startedAt.compareTo(b.startedAt);
            return timeCmp != 0 ? timeCmp : a.createdAt.compareTo(b.createdAt);
          });

    final filteredExpenses =
        allExpenses
            .where((Expense e) => dateRange.contains(e.occurredAt))
            .toList()
          ..sort((Expense a, Expense b) {
            final timeCmp = a.occurredAt.compareTo(b.occurredAt);
            return timeCmp != 0 ? timeCmp : a.createdAt.compareTo(b.createdAt);
          });

    final metrics = ProfitabilityCalculator.calculate(
      profile: profile,
      shifts: filteredShifts,
      expenses: filteredExpenses,
    );

    final linkedExpensesByShift = <String, int>{};
    for (final expense in filteredExpenses) {
      final shiftId = expense.shiftId;
      if (shiftId != null) {
        linkedExpensesByShift[shiftId] =
            (linkedExpensesByShift[shiftId] ?? 0) + expense.amountMinor;
      }
    }

    var totalGrossFaresMinor = 0;
    var totalCashEarningsMinor = 0;
    var totalDigitalEarningsMinor = 0;
    var totalTipsMinor = 0;
    var openShiftsCount = 0;
    var closedShiftsCount = 0;
    var totalTripsCount = 0;

    final shiftRows = <ShiftReportRow>[];
    for (final shift in filteredShifts) {
      totalGrossFaresMinor += shift.grossEarningsMinor;
      totalCashEarningsMinor += shift.cashEarningsMinor;
      totalDigitalEarningsMinor += shift.digitalEarningsMinor;
      totalTipsMinor += shift.tipsMinor;
      if (shift.isOpen) {
        openShiftsCount += 1;
      } else {
        closedShiftsCount += 1;
      }
      totalTripsCount += shift.tripsCount ?? 0;

      final linkedMinor = linkedExpensesByShift[shift.id] ?? 0;
      shiftRows.add(
        ShiftReportRow(
          shift: shift,
          linkedExpensesMinor: linkedMinor,
          shiftNetMinor: shift.totalRevenueMinor - linkedMinor,
        ),
      );
    }

    final fuelLogRows = _buildFuelRows(filteredExpenses);
    final expenseRows = filteredExpenses.map((Expense expense) {
      final linkedShift = expense.shiftId != null
          ? shiftsById[expense.shiftId!]
          : null;
      return ExpenseReportRow(
        expense: expense,
        linkedShiftDate: linkedShift?.startedAt,
      );
    }).toList();

    final categoryBreakdown = _buildCategoryBreakdown(
      expenses: filteredExpenses,
      totalExpensesMinor: metrics.totalExpensesMinor,
    );
    final paidByBreakdown = _buildPaidByBreakdown(filteredExpenses);

    return ExportReportData(
      profile: profile,
      dateRange: dateRange,
      generatedAt: generatedAt ?? DateTime.now(),
      metrics: metrics,
      shifts: shiftRows,
      fuelLogs: fuelLogRows,
      expenses: expenseRows,
      categoryBreakdown: categoryBreakdown,
      paidByBreakdown: paidByBreakdown,
      totalGrossFaresMinor: totalGrossFaresMinor,
      totalCashEarningsMinor: totalCashEarningsMinor,
      totalDigitalEarningsMinor: totalDigitalEarningsMinor,
      totalTipsMinor: totalTipsMinor,
      openShiftsCount: openShiftsCount,
      closedShiftsCount: closedShiftsCount,
      totalTripsCount: totalTripsCount,
    );
  }

  static List<FuelLogReportRow> _buildFuelRows(List<Expense> expenses) {
    final fuelExpenses = expenses
        .where((Expense e) => e.category == ExpenseCategory.fuel)
        .toList();

    final rows = <FuelLogReportRow>[];
    int? previousOdoKm;

    for (final expense in fuelExpenses) {
      final currentOdo = expense.odometerKm;
      int? distanceSincePrev;
      double? kmPerFuelUnit;

      if (currentOdo != null &&
          previousOdoKm != null &&
          currentOdo >= previousOdoKm) {
        distanceSincePrev = currentOdo - previousOdoKm;
        final milliUnits = expense.fuelQuantityMilliUnits;
        if (distanceSincePrev > 0 && milliUnits != null && milliUnits > 0) {
          kmPerFuelUnit = distanceSincePrev / (milliUnits / 1000.0);
        }
      }

      if (currentOdo != null) {
        previousOdoKm = currentOdo;
      }

      rows.add(
        FuelLogReportRow(
          expense: expense,
          distanceSincePrevKm: distanceSincePrev,
          kmPerFuelUnit: kmPerFuelUnit,
        ),
      );
    }

    return rows;
  }

  static List<CategoryExpenseSummary> _buildCategoryBreakdown({
    required List<Expense> expenses,
    required int totalExpensesMinor,
  }) {
    final totals = <ExpenseCategory, int>{};
    final counts = <ExpenseCategory, int>{};

    for (final expense in expenses) {
      totals[expense.category] =
          (totals[expense.category] ?? 0) + expense.amountMinor;
      counts[expense.category] = (counts[expense.category] ?? 0) + 1;
    }

    final summaries = <CategoryExpenseSummary>[];
    for (final category in ExpenseCategory.values) {
      final count = counts[category] ?? 0;
      if (count == 0) {
        continue;
      }
      final amount = totals[category] ?? 0;
      final pct = totalExpensesMinor > 0
          ? (amount / totalExpensesMinor) * 100.0
          : 0.0;
      summaries.add(
        CategoryExpenseSummary(
          category: category,
          count: count,
          totalAmountMinor: amount,
          percentOfTotalExpenses: pct,
        ),
      );
    }

    summaries.sort((CategoryExpenseSummary a, CategoryExpenseSummary b) {
      final amountCmp = b.totalAmountMinor.compareTo(a.totalAmountMinor);
      return amountCmp != 0
          ? amountCmp
          : a.category.index.compareTo(b.category.index);
    });
    return summaries;
  }

  static List<PaidByExpenseSummary> _buildPaidByBreakdown(
    List<Expense> expenses,
  ) {
    final totals = <ExpensePaidBy, int>{};
    final counts = <ExpensePaidBy, int>{};

    for (final expense in expenses) {
      totals[expense.paidBy] =
          (totals[expense.paidBy] ?? 0) + expense.amountMinor;
      counts[expense.paidBy] = (counts[expense.paidBy] ?? 0) + 1;
    }

    return ExpensePaidBy.values.map((ExpensePaidBy source) {
      return PaidByExpenseSummary(
        paidBy: source,
        count: counts[source] ?? 0,
        totalAmountMinor: totals[source] ?? 0,
      );
    }).toList();
  }
}
