import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/features/dashboard/domain/profitability_calculator.dart';
import 'package:rodasaldo/features/expenses/domain/expense.dart';
import 'package:rodasaldo/features/settings/domain/vehicle_profile.dart';
import 'package:rodasaldo/features/shifts/domain/shift.dart';

void main() {
  final now = DateTime(2026, 12, 5, 18, 0);

  VehicleProfile buildProfile({
    SplitMode splitMode = SplitMode.percentageNet,
    int ownerShareBps = 5000,
    int fixedDailyQuotaMinor = 0,
  }) {
    return VehicleProfile(
      id: 'veh-1',
      name: 'Chevrolet Spark GT',
      plate: 'ABC123',
      driverName: 'Driver',
      ownerName: 'Owner',
      currencyCode: 'COP',
      currencySymbol: r'$',
      fuelUnit: FuelUnit.gal,
      splitMode: splitMode,
      ownerShareBps: ownerShareBps,
      fixedDailyQuotaMinor: fixedDailyQuotaMinor,
      currentOdometerKm: 45200,
      createdAt: now,
      updatedAt: now,
    );
  }

  Shift buildClosedShift({
    String id = 'shift-1',
    int startOdo = 45000,
    int endOdo = 45150,
    int gross = 200000,
    int tips = 10000,
    int hours = 8,
  }) {
    final start = DateTime(2026, 12, 5, 8, 0);
    return Shift(
      id: id,
      vehicleId: 'veh-1',
      status: ShiftStatus.closed,
      startedAt: start,
      endedAt: start.add(Duration(hours: hours)),
      startOdometerKm: startOdo,
      endOdometerKm: endOdo,
      grossEarningsMinor: gross,
      cashEarningsMinor: gross,
      digitalEarningsMinor: 0,
      tipsMinor: tips,
      tripsCount: 15,
      platform: 'InDrive',
      createdAt: now,
      updatedAt: now,
    );
  }

  Expense buildExpense({
    String id = 'exp-1',
    ExpenseCategory category = ExpenseCategory.fuel,
    int amountMinor = 50000,
    int? fuelQuantityMilliUnits = 3000,
    ExpensePaidBy paidBy = ExpensePaidBy.carCash,
  }) {
    return Expense(
      id: id,
      vehicleId: 'veh-1',
      shiftId: 'shift-1',
      category: category,
      amountMinor: amountMinor,
      occurredAt: now,
      odometerKm: 45100,
      fuelQuantityMilliUnits: fuelQuantityMilliUnits,
      fuelUnitPriceMinor: category == ExpenseCategory.fuel ? 16667 : null,
      isFullTank: true,
      paidBy: paidBy,
      createdAt: now,
      updatedAt: now,
    );
  }

  group('ProfitabilityCalculator', () {
    test('computes profitable shift metrics and unit KPIs accurately', () {
      final profile = buildProfile(ownerShareBps: 6000);
      final shifts = <Shift>[
        buildClosedShift(
          startOdo: 45000,
          endOdo: 45150,
          gross: 200000,
          tips: 10000,
          hours: 10,
        ),
      ];
      final expenses = <Expense>[
        buildExpense(
          id: 'f1',
          category: ExpenseCategory.fuel,
          amountMinor: 50000,
          fuelQuantityMilliUnits: 3000,
        ),
        buildExpense(
          id: 'e1',
          category: ExpenseCategory.carWash,
          amountMinor: 20000,
          fuelQuantityMilliUnits: null,
        ),
      ];

      final metrics = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: shifts,
        expenses: expenses,
      );

      expect(metrics.totalGrossRevenueMinor, 210000);
      expect(metrics.totalFuelCostMinor, 50000);
      expect(metrics.totalNonFuelExpensesMinor, 20000);
      expect(metrics.totalExpensesMinor, 70000);
      expect(metrics.netProfitMinor, 140000);
      expect(metrics.ownerShareMinor, 84000);
      expect(metrics.driverShareMinor, 56000);
      expect(
        metrics.ownerShareMinor + metrics.driverShareMinor,
        metrics.netProfitMinor,
      );
      expect(metrics.totalDistanceKm, 150);
      expect(metrics.totalHoursWorked, closeTo(10.0, 0.0001));
      expect(metrics.totalFuelMilliUnits, 3000);
      expect(metrics.profitMarginPercent, closeTo(66.6667, 0.001));
      expect(metrics.revenuePerKm, closeTo(1400.0, 0.001));
      expect(metrics.costPerKm, closeTo(466.6667, 0.001));
      expect(metrics.netProfitPerKm, closeTo(933.3333, 0.001));
      expect(metrics.netProfitPerHour, closeTo(14000.0, 0.001));
      expect(metrics.kmPerFuelUnit, closeTo(50.0, 0.001));
    });

    test('handles loss-making shifts safely with negative split shares', () {
      final profile = buildProfile(
        splitMode: SplitMode.percentageNet,
        ownerShareBps: 5000,
      );
      final shifts = <Shift>[
        buildClosedShift(gross: 80000, tips: 0, startOdo: 1000, endOdo: 1100),
      ];
      final expenses = <Expense>[
        buildExpense(
          id: 'f1',
          category: ExpenseCategory.fuel,
          amountMinor: 40000,
          fuelQuantityMilliUnits: 2500,
        ),
        buildExpense(
          id: 'e1',
          category: ExpenseCategory.maintenance,
          amountMinor: 90000,
          fuelQuantityMilliUnits: null,
        ),
      ];

      final metrics = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: shifts,
        expenses: expenses,
      );

      expect(metrics.netProfitMinor, -50000);
      expect(metrics.ownerShareMinor, -25000);
      expect(metrics.driverShareMinor, -25000);
      expect(
        metrics.ownerShareMinor + metrics.driverShareMinor,
        metrics.netProfitMinor,
      );
      expect(metrics.profitMarginPercent, closeTo(-62.5, 0.001));
      expect(metrics.netProfitPerKm, closeTo(-500.0, 0.001));
    });

    test('returns null derived KPIs on zero distance, zero revenue, and zero hours', () {
      final profile = buildProfile();
      final zeroShift = buildClosedShift(
        startOdo: 45000,
        endOdo: 45000,
        gross: 0,
        tips: 0,
        hours: 0,
      );
      final expenses = <Expense>[
        buildExpense(
          category: ExpenseCategory.tolls,
          amountMinor: 12000,
          fuelQuantityMilliUnits: null,
        ),
      ];

      final metrics = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: <Shift>[zeroShift],
        expenses: expenses,
      );

      expect(metrics.totalDistanceKm, 0);
      expect(metrics.totalGrossRevenueMinor, 0);
      expect(metrics.totalHoursWorked, 0);
      expect(metrics.profitMarginPercent, isNull);
      expect(metrics.revenuePerKm, isNull);
      expect(metrics.costPerKm, isNull);
      expect(metrics.netProfitPerKm, isNull);
      expect(metrics.netProfitPerHour, isNull);
      expect(metrics.kmPerFuelUnit, isNull);
    });

    test('supports percentage_gross split mode with payer attribution', () {
      final profile = buildProfile(
        splitMode: SplitMode.percentageGross,
        ownerShareBps: 4000, // 40% of gross
      );
      final shifts = <Shift>[buildClosedShift(gross: 100000, tips: 0)];
      final expenses = <Expense>[
        buildExpense(
          id: 'f1',
          category: ExpenseCategory.fuel,
          amountMinor: 20000,
          paidBy: ExpensePaidBy.carCash,
        ),
        buildExpense(
          id: 'm1',
          category: ExpenseCategory.maintenance,
          amountMinor: 10000,
          fuelQuantityMilliUnits: null,
          paidBy: ExpensePaidBy.owner,
        ),
      ];

      final metrics = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: shifts,
        expenses: expenses,
      );

      expect(metrics.netProfitMinor, 70000);
      // 40% of 100,000 = 40,000 minus 10,000 owner-paid expense = 30,000.
      expect(metrics.ownerShareMinor, 30000);
      // 60% of 100,000 = 60,000 minus 20,000 fuel = 40,000.
      expect(metrics.driverShareMinor, 40000);
      expect(
        metrics.ownerShareMinor + metrics.driverShareMinor,
        metrics.netProfitMinor,
      );
    });

    test('supports fixed_daily_quota split mode over active shifts', () {
      final profile = buildProfile(
        splitMode: SplitMode.fixedDailyQuota,
        fixedDailyQuotaMinor: 70000,
      );
      final shifts = <Shift>[
        buildClosedShift(id: 's1', gross: 180000, tips: 0),
        buildClosedShift(id: 's2', gross: 160000, tips: 0),
      ];
      final expenses = <Expense>[
        buildExpense(
          id: 'f1',
          category: ExpenseCategory.fuel,
          amountMinor: 50000,
          paidBy: ExpensePaidBy.driver,
        ),
        buildExpense(
          id: 'i1',
          category: ExpenseCategory.insurance,
          amountMinor: 30000,
          fuelQuantityMilliUnits: null,
          paidBy: ExpensePaidBy.owner,
        ),
      ];

      final metrics = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: shifts,
        expenses: expenses,
      );

      // Gross 340,000 - Expenses 80,000 = 260,000 net profit.
      // Owner: (70,000 * 2) - 30,000 owner-paid = 110,000.
      // Driver: 340,000 - 140,000 - 50,000 driver-paid = 150,000.
      expect(metrics.netProfitMinor, 260000);
      expect(metrics.ownerShareMinor, 110000);
      expect(metrics.driverShareMinor, 150000);
      expect(
        metrics.ownerShareMinor + metrics.driverShareMinor,
        metrics.netProfitMinor,
      );
    });

    test('conserves odd integer pesos without rounding loss on positive and negative splits', () {
      final profile = buildProfile(
        splitMode: SplitMode.percentageNet,
        ownerShareBps: 5000,
      );

      final oddProfit = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: <Shift>[buildClosedShift(gross: 10001, tips: 0)],
        expenses: const <Expense>[],
      );
      expect(oddProfit.netProfitMinor, 10001);
      expect(oddProfit.ownerShareMinor, 5001);
      expect(oddProfit.driverShareMinor, 5000);
      expect(oddProfit.ownerShareMinor + oddProfit.driverShareMinor, 10001);

      final oddLoss = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: <Shift>[buildClosedShift(gross: 0, tips: 0)],
        expenses: <Expense>[
          buildExpense(
            category: ExpenseCategory.other,
            amountMinor: 10001,
            fuelQuantityMilliUnits: null,
          ),
        ],
      );
      expect(oddLoss.netProfitMinor, -10001);
      expect(oddLoss.ownerShareMinor, -5001);
      expect(oddLoss.driverShareMinor, -5000);
      expect(oddLoss.ownerShareMinor + oddLoss.driverShareMinor, -10001);
    });
  });
}
