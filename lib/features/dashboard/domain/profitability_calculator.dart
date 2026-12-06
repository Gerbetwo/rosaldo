import '../../expenses/domain/expense.dart';
import '../../settings/domain/vehicle_profile.dart';
import '../../shifts/domain/shift.dart';
import 'period_metrics.dart';

/// Pure-Dart financial and operational profitability engine.
abstract final class ProfitabilityCalculator {
  /// Computes [PeriodMetrics] from integer-stored [shifts], [expenses], and
  /// the active [profile] split configuration.
  static PeriodMetrics calculate({
    required VehicleProfile profile,
    required List<Shift> shifts,
    required List<Expense> expenses,
  }) {
    var totalGrossRevenueMinor = 0;
    var totalDistanceKm = 0;
    var totalSecondsWorked = 0;
    var closedShiftsCount = 0;
    var activeQuotaShiftsCount = 0;

    for (final shift in shifts) {
      totalGrossRevenueMinor += shift.totalRevenueMinor;
      if (shift.isClosed) {
        closedShiftsCount += 1;
        totalDistanceKm += shift.distanceKm;
        totalSecondsWorked += shift.duration.inSeconds;
      }
      if (shift.isClosed || shift.totalRevenueMinor > 0) {
        activeQuotaShiftsCount += 1;
      }
    }

    var totalFuelCostMinor = 0;
    var totalNonFuelExpensesMinor = 0;
    var totalFuelMilliUnits = 0;
    var ownerPaidExpensesMinor = 0;

    for (final expense in expenses) {
      if (expense.category == ExpenseCategory.fuel) {
        totalFuelCostMinor += expense.amountMinor;
        totalFuelMilliUnits += expense.fuelQuantityMilliUnits ?? 0;
      } else {
        totalNonFuelExpensesMinor += expense.amountMinor;
      }
      if (expense.paidBy == ExpensePaidBy.owner) {
        ownerPaidExpensesMinor += expense.amountMinor;
      }
    }

    final totalExpensesMinor = totalFuelCostMinor + totalNonFuelExpensesMinor;
    final netProfitMinor = totalGrossRevenueMinor - totalExpensesMinor;

    final (:int ownerShareMinor, :int driverShareMinor) = _computeSettlement(
      profile: profile,
      totalGrossRevenueMinor: totalGrossRevenueMinor,
      netProfitMinor: netProfitMinor,
      ownerPaidExpensesMinor: ownerPaidExpensesMinor,
      activeQuotaShiftsCount: activeQuotaShiftsCount,
    );

    final totalHoursWorked = totalSecondsWorked / 3600.0;

    final profitMarginPercent = totalGrossRevenueMinor > 0
        ? (netProfitMinor / totalGrossRevenueMinor) * 100.0
        : null;
    final revenuePerKm = totalDistanceKm > 0
        ? totalGrossRevenueMinor / totalDistanceKm
        : null;
    final costPerKm = totalDistanceKm > 0
        ? totalExpensesMinor / totalDistanceKm
        : null;
    final netProfitPerKm = totalDistanceKm > 0
        ? netProfitMinor / totalDistanceKm
        : null;
    final netProfitPerHour = totalHoursWorked > 0
        ? netProfitMinor / totalHoursWorked
        : null;
    final kmPerFuelUnit = totalDistanceKm > 0 && totalFuelMilliUnits > 0
        ? totalDistanceKm / (totalFuelMilliUnits / 1000.0)
        : null;

    return PeriodMetrics(
      totalGrossRevenueMinor: totalGrossRevenueMinor,
      totalFuelCostMinor: totalFuelCostMinor,
      totalNonFuelExpensesMinor: totalNonFuelExpensesMinor,
      totalExpensesMinor: totalExpensesMinor,
      netProfitMinor: netProfitMinor,
      ownerShareMinor: ownerShareMinor,
      driverShareMinor: driverShareMinor,
      totalDistanceKm: totalDistanceKm,
      totalHoursWorked: totalHoursWorked,
      totalFuelMilliUnits: totalFuelMilliUnits,
      closedShiftsCount: closedShiftsCount,
      profitMarginPercent: profitMarginPercent,
      revenuePerKm: revenuePerKm,
      costPerKm: costPerKm,
      netProfitPerKm: netProfitPerKm,
      netProfitPerHour: netProfitPerHour,
      kmPerFuelUnit: kmPerFuelUnit,
    );
  }

  static ({int ownerShareMinor, int driverShareMinor}) _computeSettlement({
    required VehicleProfile profile,
    required int totalGrossRevenueMinor,
    required int netProfitMinor,
    required int ownerPaidExpensesMinor,
    required int activeQuotaShiftsCount,
  }) {
    switch (profile.splitMode) {
      case SplitMode.percentageNet:
        final ownerShare = _roundHalfAwayFromZero(
          netProfitMinor * profile.ownerShareBps,
          10000,
        );
        return (
          ownerShareMinor: ownerShare,
          driverShareMinor: netProfitMinor - ownerShare,
        );

      case SplitMode.percentageGross:
        final ownerGrossCut = _roundHalfAwayFromZero(
          totalGrossRevenueMinor * profile.ownerShareBps,
          10000,
        );
        final ownerShare = ownerGrossCut - ownerPaidExpensesMinor;
        return (
          ownerShareMinor: ownerShare,
          driverShareMinor: netProfitMinor - ownerShare,
        );

      case SplitMode.fixedDailyQuota:
        final totalQuota =
            profile.fixedDailyQuotaMinor * activeQuotaShiftsCount;
        final ownerShare = totalQuota - ownerPaidExpensesMinor;
        return (
          ownerShareMinor: ownerShare,
          driverShareMinor: netProfitMinor - ownerShare,
        );
    }
  }

  /// Symmetric integer half-away-from-zero division for positive [divisor].
  static int _roundHalfAwayFromZero(int numerator, int divisor) {
    if (numerator == 0) {
      return 0;
    }
    final half = divisor ~/ 2;
    return numerator > 0
        ? (numerator + half) ~/ divisor
        : (numerator - half) ~/ divisor;
  }
}
