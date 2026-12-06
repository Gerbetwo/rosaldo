/// Immutable financial and operational KPI snapshot for a selected period.
class PeriodMetrics {
  const PeriodMetrics({
    required this.totalGrossRevenueMinor,
    required this.totalFuelCostMinor,
    required this.totalNonFuelExpensesMinor,
    required this.totalExpensesMinor,
    required this.netProfitMinor,
    required this.ownerShareMinor,
    required this.driverShareMinor,
    required this.totalDistanceKm,
    required this.totalHoursWorked,
    required this.totalFuelMilliUnits,
    required this.closedShiftsCount,
    required this.profitMarginPercent,
    required this.revenuePerKm,
    required this.costPerKm,
    required this.netProfitPerKm,
    required this.netProfitPerHour,
    required this.kmPerFuelUnit,
  });

  final int totalGrossRevenueMinor;
  final int totalFuelCostMinor;
  final int totalNonFuelExpensesMinor;
  final int totalExpensesMinor;
  final int netProfitMinor;
  final int ownerShareMinor;
  final int driverShareMinor;
  final int totalDistanceKm;
  final double totalHoursWorked;
  final int totalFuelMilliUnits;
  final int closedShiftsCount;

  /// Presentation-only derived KPIs (`null` when denominator is zero).
  final double? profitMarginPercent;
  final double? revenuePerKm;
  final double? costPerKm;
  final double? netProfitPerKm;
  final double? netProfitPerHour;
  final double? kmPerFuelUnit;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PeriodMetrics &&
            other.totalGrossRevenueMinor == totalGrossRevenueMinor &&
            other.totalFuelCostMinor == totalFuelCostMinor &&
            other.totalNonFuelExpensesMinor == totalNonFuelExpensesMinor &&
            other.totalExpensesMinor == totalExpensesMinor &&
            other.netProfitMinor == netProfitMinor &&
            other.ownerShareMinor == ownerShareMinor &&
            other.driverShareMinor == driverShareMinor &&
            other.totalDistanceKm == totalDistanceKm &&
            other.totalHoursWorked == totalHoursWorked &&
            other.totalFuelMilliUnits == totalFuelMilliUnits &&
            other.closedShiftsCount == closedShiftsCount &&
            other.profitMarginPercent == profitMarginPercent &&
            other.revenuePerKm == revenuePerKm &&
            other.costPerKm == costPerKm &&
            other.netProfitPerKm == netProfitPerKm &&
            other.netProfitPerHour == netProfitPerHour &&
            other.kmPerFuelUnit == kmPerFuelUnit;
  }

  @override
  int get hashCode => Object.hash(
    totalGrossRevenueMinor,
    totalFuelCostMinor,
    totalNonFuelExpensesMinor,
    totalExpensesMinor,
    netProfitMinor,
    ownerShareMinor,
    driverShareMinor,
    totalDistanceKm,
    totalHoursWorked,
    totalFuelMilliUnits,
    closedShiftsCount,
    profitMarginPercent,
    revenuePerKm,
    costPerKm,
    netProfitPerKm,
    netProfitPerHour,
    kmPerFuelUnit,
  );
}
