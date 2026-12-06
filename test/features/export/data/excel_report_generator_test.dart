import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/features/dashboard/domain/profitability_calculator.dart';
import 'package:rodasaldo/features/expenses/domain/expense.dart';
import 'package:rodasaldo/features/export/data/excel_report_generator.dart';
import 'package:rodasaldo/features/export/domain/export_date_range.dart';
import 'package:rodasaldo/features/export/domain/export_report_builder.dart';
import 'package:rodasaldo/features/export/domain/text_summary_formatter.dart';
import 'package:rodasaldo/features/export/presentation/export_labels_l10n.dart';
import 'package:rodasaldo/features/settings/domain/vehicle_profile.dart';
import 'package:rodasaldo/features/shifts/domain/shift.dart';
import 'package:rodasaldo/l10n/app_localizations_es.dart';

void main() {
  final baseTime = DateTime(2026, 12, 5, 18, 0);

  VehicleProfile buildProfile({
    String currencyCode = 'COP',
    String currencySymbol = r'$',
    SplitMode splitMode = SplitMode.percentageNet,
    int ownerShareBps = 6000,
  }) {
    return VehicleProfile(
      id: 'veh-1',
      name: 'Kia Picanto',
      plate: 'XYZ789',
      driverName: 'Carlos',
      ownerName: 'Ana',
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      fuelUnit: FuelUnit.gal,
      splitMode: splitMode,
      ownerShareBps: ownerShareBps,
      fixedDailyQuotaMinor: 0,
      currentOdometerKm: 45300,
      createdAt: baseTime,
      updatedAt: baseTime,
    );
  }

  List<Shift> buildSampleShifts() {
    return <Shift>[
      Shift(
        id: 's1',
        vehicleId: 'veh-1',
        status: ShiftStatus.closed,
        startedAt: DateTime(2026, 12, 4, 7, 0),
        endedAt: DateTime(2026, 12, 4, 15, 0),
        startOdometerKm: 45000,
        endOdometerKm: 45140,
        grossEarningsMinor: 180000,
        cashEarningsMinor: 120000,
        digitalEarningsMinor: 60000,
        tipsMinor: 10000,
        tripsCount: 12,
        platform: 'InDrive',
        notes: 'Airport runs',
        createdAt: baseTime,
        updatedAt: baseTime,
      ),
      Shift(
        id: 's2',
        vehicleId: 'veh-1',
        status: ShiftStatus.closed,
        startedAt: DateTime(2026, 12, 5, 8, 0),
        endedAt: DateTime(2026, 12, 5, 18, 0),
        startOdometerKm: 45140,
        endOdometerKm: 45300,
        grossEarningsMinor: 220000,
        cashEarningsMinor: 150000,
        digitalEarningsMinor: 70000,
        tipsMinor: 0,
        tripsCount: 16,
        platform: 'Uber',
        createdAt: baseTime,
        updatedAt: baseTime,
      ),
    ];
  }

  List<Expense> buildSampleExpenses() {
    return <Expense>[
      Expense(
        id: 'e1',
        vehicleId: 'veh-1',
        shiftId: 's1',
        category: ExpenseCategory.fuel,
        amountMinor: 45000,
        occurredAt: DateTime(2026, 12, 4, 11, 0),
        odometerKm: 45060,
        fuelQuantityMilliUnits: 3000,
        fuelUnitPriceMinor: 15000,
        isFullTank: true,
        paidBy: ExpensePaidBy.carCash,
        stationOrVendor: 'Terpel',
        createdAt: baseTime,
        updatedAt: baseTime,
      ),
      Expense(
        id: 'e2',
        vehicleId: 'veh-1',
        shiftId: 's2',
        category: ExpenseCategory.fuel,
        amountMinor: 64000,
        occurredAt: DateTime(2026, 12, 5, 13, 0),
        odometerKm: 45220,
        fuelQuantityMilliUnits: 4000,
        fuelUnitPriceMinor: 16000,
        isFullTank: true,
        paidBy: ExpensePaidBy.driver,
        stationOrVendor: 'Primax',
        createdAt: baseTime,
        updatedAt: baseTime,
      ),
      Expense(
        id: 'e3',
        vehicleId: 'veh-1',
        shiftId: 's2',
        category: ExpenseCategory.carWash,
        amountMinor: 25000,
        occurredAt: DateTime(2026, 12, 5, 17, 0),
        odometerKm: null,
        isFullTank: false,
        paidBy: ExpensePaidBy.carCash,
        notes: 'Full wash',
        createdAt: baseTime,
        updatedAt: baseTime,
      ),
      Expense(
        id: 'e4',
        vehicleId: 'veh-1',
        shiftId: null,
        category: ExpenseCategory.maintenance,
        amountMinor: 90000,
        occurredAt: DateTime(2026, 12, 5, 17, 30),
        odometerKm: 45300,
        isFullTank: false,
        paidBy: ExpensePaidBy.owner,
        stationOrVendor: 'Taller Central',
        notes: 'Oil change',
        createdAt: baseTime,
        updatedAt: baseTime,
      ),
    ];
  }

  CellValue? findMetricValue(Sheet sheet, String label) {
    for (var r = 0; r < sheet.maxRows; r++) {
      final row = sheet.row(r);
      if (row.isEmpty) continue;
      final first = row[0]?.value;
      if (first is TextCellValue && first.value.text == label) {
        return row.length > 1 ? row[1]?.value : null;
      }
    }
    return null;
  }

  List<Data?> findRowByFirstColumn(Sheet sheet, String label) {
    for (var r = 0; r < sheet.maxRows; r++) {
      final row = sheet.row(r);
      if (row.isEmpty) continue;
      final first = row[0]?.value;
      if (first is TextCellValue && first.value.text == label) {
        return row;
      }
    }
    return <Data?>[];
  }

  double numericValue(CellValue? value) {
    return switch (value) {
      IntCellValue(:final value) => value.toDouble(),
      DoubleCellValue(:final value) => value,
      _ => fail('Expected numeric CellValue, got $value'),
    };
  }

  group('ExcelReportGenerator', () {
    test('generates valid 4-sheet COP workbook matching ProfitabilityCalculator with numeric cells', () {
      final profile = buildProfile(currencyCode: 'COP');
      final shifts = buildSampleShifts();
      final expenses = buildSampleExpenses();
      final range = ExportDateRange.custom(
        start: DateTime(2026, 12, 1),
        end: DateTime(2026, 12, 5),
      );

      final expectedMetrics = ProfitabilityCalculator.calculate(
        profile: profile,
        shifts: shifts,
        expenses: expenses,
      );
      final reportData = ExportReportBuilder.build(
        profile: profile,
        allShifts: shifts,
        allExpenses: expenses,
        dateRange: range,
        generatedAt: baseTime,
      );

      final bytes = ExcelReportGenerator.generate(reportData);
      final decoded = Excel.decodeBytes(bytes);

      expect(decoded.tables.keys.toList(), <String>[
        'Summary',
        'Shifts',
        'Fuel Log',
        'All Expenses',
      ]);
      expect(decoded.tables.containsKey('Sheet1'), isFalse);

      // Verify Summary sheet numeric KPIs
      final summary = decoded['Summary'];
      expect(
        findMetricValue(summary, 'Total Gross Revenue'),
        IntCellValue(expectedMetrics.totalGrossRevenueMinor),
      );
      expect(
        findMetricValue(summary, 'Total Expenses'),
        IntCellValue(expectedMetrics.totalExpensesMinor),
      );
      expect(
        findMetricValue(summary, 'Net Profit'),
        IntCellValue(expectedMetrics.netProfitMinor),
      );
      expect(
        findMetricValue(summary, 'Owner Share (Ana)'),
        IntCellValue(expectedMetrics.ownerShareMinor),
      );
      expect(
        findMetricValue(summary, 'Driver Share (Carlos)'),
        IntCellValue(expectedMetrics.driverShareMinor),
      );
      expect(
        findMetricValue(summary, 'Total Distance (km)'),
        IntCellValue(expectedMetrics.totalDistanceKm),
      );

      // Verify Shifts sheet TOTAL row (140 + 160 = 300 km, 410000 rev, 134000 linked exp, 276000 net)
      final shiftsSheet = decoded['Shifts'];
      expect(shiftsSheet.maxRows, 4); // header + 2 shifts + TOTAL
      final shiftsTotal = findRowByFirstColumn(shiftsSheet, 'TOTAL');
      expect(shiftsTotal[8]?.value, const IntCellValue(300));
      expect(shiftsTotal[9]?.value, const IntCellValue(28));
      expect(shiftsTotal[14]?.value, const IntCellValue(410000));
      expect(shiftsTotal[15]?.value, const IntCellValue(134000));
      expect(shiftsTotal[16]?.value, const IntCellValue(276000));

      // Verify Fuel Log sheet TOTAL / AVG row (delta 160 km, 7.0 gal, 109000 cost)
      final fuelSheet = decoded['Fuel Log'];
      expect(fuelSheet.maxRows, 4); // header + 2 fuel logs + TOTAL / AVG
      final fuelTotal = findRowByFirstColumn(fuelSheet, 'TOTAL / AVG');
      expect(fuelTotal[2]?.value, const IntCellValue(160));
      expect(numericValue(fuelTotal[3]?.value), closeTo(7.0, 0.001));
      expect(fuelTotal[5]?.value, const IntCellValue(109000));

      // Verify All Expenses sheet TOTAL row (4 items, 224000 total)
      final expensesSheet = decoded['All Expenses'];
      expect(expensesSheet.maxRows, 6); // header + 4 expenses + TOTAL
      final expensesTotal = findRowByFirstColumn(expensesSheet, 'TOTAL');
      expect(expensesTotal[1]?.value, const IntCellValue(4));
      expect(
        expensesTotal[2]?.value,
        IntCellValue(expectedMetrics.totalExpensesMinor),
      );
    });

    test(
      'encodes 2-decimal USD monetary values as DoubleCellValue in major units',
      () {
        final profile = buildProfile(
          currencyCode: 'USD',
          currencySymbol: r'$',
          ownerShareBps: 5000,
        );
        final shifts = <Shift>[
          Shift(
            id: 'u1',
            vehicleId: 'veh-1',
            status: ShiftStatus.closed,
            startedAt: DateTime(2026, 12, 5, 9, 0),
            endedAt: DateTime(2026, 12, 5, 17, 0),
            startOdometerKm: 1000,
            endOdometerKm: 1120,
            grossEarningsMinor: 12550, // $125.50
            cashEarningsMinor: 5000,
            digitalEarningsMinor: 7550,
            tipsMinor: 450, // $4.50
            platform: 'Uber',
            createdAt: baseTime,
            updatedAt: baseTime,
          ),
        ];
        final expenses = <Expense>[
          Expense(
            id: 'ue1',
            vehicleId: 'veh-1',
            shiftId: 'u1',
            category: ExpenseCategory.fuel,
            amountMinor: 3025, // $30.25
            occurredAt: DateTime(2026, 12, 5, 12, 0),
            odometerKm: 1060,
            fuelQuantityMilliUnits: 7500,
            fuelUnitPriceMinor: 403, // $4.03
            isFullTank: true,
            paidBy: ExpensePaidBy.carCash,
            createdAt: baseTime,
            updatedAt: baseTime,
          ),
        ];

        final reportData = ExportReportBuilder.build(
          profile: profile,
          allShifts: shifts,
          allExpenses: expenses,
          dateRange: ExportDateRange.fromPreset(ExportPreset.allTime),
          generatedAt: baseTime,
        );

        final bytes = ExcelReportGenerator.generate(reportData);
        final decoded = Excel.decodeBytes(bytes);
        final summary = decoded['Summary'];

        expect(
          numericValue(findMetricValue(summary, 'Total Gross Revenue')),
          closeTo(130.0, 0.001),
        );
        expect(
          findMetricValue(summary, 'Total Expenses'),
          const DoubleCellValue(30.25),
        );
        expect(
          findMetricValue(summary, 'Net Profit'),
          const DoubleCellValue(99.75),
        );
      },
    );

    test('handles empty shifts and expenses safely across all 4 sheets', () {
      final profile = buildProfile();
      final reportData = ExportReportBuilder.build(
        profile: profile,
        allShifts: const <Shift>[],
        allExpenses: const <Expense>[],
        dateRange: ExportDateRange.fromPreset(
          ExportPreset.today,
          referenceNow: baseTime,
        ),
        generatedAt: baseTime,
      );

      final bytes = ExcelReportGenerator.generate(reportData);
      final decoded = Excel.decodeBytes(bytes);

      expect(decoded.tables.keys.toList(), <String>[
        'Summary',
        'Shifts',
        'Fuel Log',
        'All Expenses',
      ]);
      expect(
        findMetricValue(decoded['Summary'], 'Net Profit'),
        const IntCellValue(0),
      );
      expect(
        findRowByFirstColumn(decoded['Shifts'], 'TOTAL')[14]?.value,
        const IntCellValue(0),
      );
      expect(
        findRowByFirstColumn(decoded['Fuel Log'], 'TOTAL / AVG')[5]?.value,
        const IntCellValue(0),
      );
      expect(
        findRowByFirstColumn(decoded['All Expenses'], 'TOTAL')[2]?.value,
        const IntCellValue(0),
      );
    });

    test('renders Spanish sheet names, headers, and recap while preserving numeric cells', () {
      final profile = buildProfile(currencyCode: 'COP');
      final reportData = ExportReportBuilder.build(
        profile: profile,
        allShifts: buildSampleShifts(),
        allExpenses: buildSampleExpenses(),
        dateRange: ExportDateRange.custom(
          start: DateTime(2026, 12, 1),
          end: DateTime(2026, 12, 5),
        ),
        generatedAt: baseTime,
      );

      final esLabels = buildLocalizedExportLabels(AppLocalizationsEs());
      final recap = TextSummaryFormatter.format(reportData, labels: esLabels);
      expect(recap, contains('Liquidación RodaSaldo — Kia Picanto (XYZ789)'));
      expect(recap, contains('Utilidad neta:'));

      final bytes = ExcelReportGenerator.generate(reportData, labels: esLabels);
      final decoded = Excel.decodeBytes(bytes);

      expect(decoded.tables.keys.toList(), <String>[
        'Resumen',
        'Turnos',
        'Combustible',
        'Todos los Gastos',
      ]);
      expect(
        findMetricValue(decoded['Resumen'], 'Utilidad neta'),
        IntCellValue(reportData.metrics.netProfitMinor),
      );
      expect(
        findMetricValue(decoded['Resumen'], 'Gastos totales'),
        IntCellValue(reportData.metrics.totalExpensesMinor),
      );
    });
  });
}
