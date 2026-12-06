import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/features/expenses/domain/expense.dart';
import 'package:rodasaldo/features/export/data/export_file_service.dart';
import 'package:rodasaldo/features/export/domain/export_date_range.dart';
import 'package:rodasaldo/features/export/domain/export_report_builder.dart';
import 'package:rodasaldo/features/export/domain/text_summary_formatter.dart';
import 'package:rodasaldo/features/settings/domain/vehicle_profile.dart';
import 'package:rodasaldo/features/shifts/domain/shift.dart';

void main() {
  final refNow = DateTime(2026, 12, 5, 15, 30); // Saturday

  VehicleProfile buildProfile() {
    return VehicleProfile(
      id: 'veh-1',
      name: 'Chevrolet Spark GT',
      plate: 'ABC-123',
      driverName: 'Mateo',
      ownerName: 'Laura',
      currencyCode: 'COP',
      currencySymbol: r'$',
      fuelUnit: FuelUnit.gal,
      splitMode: SplitMode.percentageNet,
      ownerShareBps: 5000,
      fixedDailyQuotaMinor: 0,
      currentOdometerKm: 30250,
      createdAt: refNow,
      updatedAt: refNow,
    );
  }

  group('ExportDateRange', () {
    test('resolves all presets with inclusive local day boundaries', () {
      final today = ExportDateRange.fromPreset(
        ExportPreset.today,
        referenceNow: refNow,
      );
      expect(today.start, DateTime(2026, 12, 5, 0, 0, 0));
      expect(today.end, DateTime(2026, 12, 5, 23, 59, 59, 999));

      final thisWeek = ExportDateRange.fromPreset(
        ExportPreset.thisWeek,
        referenceNow: refNow,
      );
      expect(thisWeek.start, DateTime(2026, 11, 30)); // Monday
      expect(thisWeek.end, DateTime(2026, 12, 6, 23, 59, 59, 999)); // Sunday

      final lastWeek = ExportDateRange.fromPreset(
        ExportPreset.lastWeek,
        referenceNow: refNow,
      );
      expect(lastWeek.start, DateTime(2026, 11, 23));
      expect(lastWeek.end, DateTime(2026, 11, 29, 23, 59, 59, 999));

      final thisMonth = ExportDateRange.fromPreset(
        ExportPreset.thisMonth,
        referenceNow: refNow,
      );
      expect(thisMonth.start, DateTime(2026, 12, 1));
      expect(thisMonth.end, DateTime(2026, 12, 31, 23, 59, 59, 999));

      final lastMonth = ExportDateRange.fromPreset(
        ExportPreset.lastMonth,
        referenceNow: refNow,
      );
      expect(lastMonth.start, DateTime(2026, 11, 1));
      expect(lastMonth.end, DateTime(2026, 11, 30, 23, 59, 59, 999));

      final allTime = ExportDateRange.fromPreset(ExportPreset.allTime);
      expect(allTime.isAllTime, isTrue);
      expect(allTime.contains(DateTime(2020, 1, 1)), isTrue);
    });
  });

  group('ExportReportBuilder & TextSummaryFormatter', () {
    test('filters inclusively, computes Paid-By, categories, fuel deltas, and recap text', () {
      final profile = buildProfile();
      final shifts = <Shift>[
        // Outside range (Nov 29)
        Shift(
          id: 's0',
          vehicleId: 'veh-1',
          status: ShiftStatus.closed,
          startedAt: DateTime(2026, 11, 29, 9, 0),
          endedAt: DateTime(2026, 11, 29, 17, 0),
          startOdometerKm: 29800,
          endOdometerKm: 29900,
          grossEarningsMinor: 100000,
          cashEarningsMinor: 100000,
          digitalEarningsMinor: 0,
          tipsMinor: 0,
          platform: 'InDrive',
          createdAt: refNow,
          updatedAt: refNow,
        ),
        // Inside range (Dec 1 at 00:00:00)
        Shift(
          id: 's1',
          vehicleId: 'veh-1',
          status: ShiftStatus.closed,
          startedAt: DateTime(2026, 12, 1, 0, 0, 0),
          endedAt: DateTime(2026, 12, 1, 8, 0),
          startOdometerKm: 30000,
          endOdometerKm: 30150,
          grossEarningsMinor: 200000,
          cashEarningsMinor: 150000,
          digitalEarningsMinor: 50000,
          tipsMinor: 0,
          platform: 'InDrive',
          createdAt: refNow,
          updatedAt: refNow,
        ),
      ];

      final expenses = <Expense>[
        Expense(
          id: 'f1',
          vehicleId: 'veh-1',
          shiftId: 's1',
          category: ExpenseCategory.fuel,
          amountMinor: 40000,
          occurredAt: DateTime(2026, 12, 1, 4, 0),
          odometerKm: 30050,
          fuelQuantityMilliUnits: 2500,
          fuelUnitPriceMinor: 16000,
          isFullTank: true,
          paidBy: ExpensePaidBy.carCash,
          createdAt: refNow,
          updatedAt: refNow,
        ),
        Expense(
          id: 'f2',
          vehicleId: 'veh-1',
          shiftId: 's1',
          category: ExpenseCategory.fuel,
          amountMinor: 48000,
          occurredAt: DateTime(2026, 12, 5, 23, 59, 59),
          odometerKm: 30170,
          fuelQuantityMilliUnits: 3000,
          fuelUnitPriceMinor: 16000,
          isFullTank: true,
          paidBy: ExpensePaidBy.driver,
          createdAt: refNow,
          updatedAt: refNow,
        ),
        Expense(
          id: 'e3',
          vehicleId: 'veh-1',
          shiftId: null,
          category: ExpenseCategory.tolls,
          amountMinor: 12000,
          occurredAt: DateTime(2026, 12, 3, 12, 0),
          isFullTank: false,
          paidBy: ExpensePaidBy.owner,
          createdAt: refNow,
          updatedAt: refNow,
        ),
      ];

      final range = ExportDateRange.custom(
        start: DateTime(2026, 12, 1),
        end: DateTime(2026, 12, 5),
      );
      final report = ExportReportBuilder.build(
        profile: profile,
        allShifts: shifts,
        allExpenses: expenses,
        dateRange: range,
        generatedAt: refNow,
      );

      expect(report.shifts.length, 1);
      expect(report.shifts.single.linkedExpensesMinor, 88000);
      expect(report.shifts.single.shiftNetMinor, 112000);
      expect(report.metrics.totalGrossRevenueMinor, 200000);
      expect(report.metrics.totalExpensesMinor, 100000);
      expect(report.metrics.netProfitMinor, 100000);

      // Fuel log delta: second fill at 30170 - 30050 = 120 km over 3.0 gal -> 40.0 km/gal.
      expect(report.fuelLogs[0].distanceSincePrevKm, isNull);
      expect(report.fuelLogs[1].distanceSincePrevKm, 120);
      expect(report.fuelLogs[1].kmPerFuelUnit, closeTo(40.0, 0.001));

      // Category & Paid-By breakdown
      expect(report.categoryBreakdown.first.category, ExpenseCategory.fuel);
      expect(report.categoryBreakdown.first.totalAmountMinor, 88000);
      expect(
        report.categoryBreakdown.first.percentOfTotalExpenses,
        closeTo(88.0, 0.01),
      );

      final paidByMap = <ExpensePaidBy, int>{
        for (final p in report.paidByBreakdown) p.paidBy: p.totalAmountMinor,
      };
      expect(paidByMap[ExpensePaidBy.carCash], 40000);
      expect(paidByMap[ExpensePaidBy.driver], 48000);
      expect(paidByMap[ExpensePaidBy.owner], 12000);

      // WhatsApp / Email recap text
      final recap = TextSummaryFormatter.format(report);
      expect(recap, contains('Chevrolet Spark GT (ABC-123)'));
      expect(recap, contains(r'Gross Revenue: $200.000'));
      expect(recap, contains(r'Net Profit: $100.000 (50.0% margin)'));
      expect(recap, contains(r'Owner (Laura): $50.000'));
      expect(recap, contains(r'Driver (Mateo): $50.000'));
      expect(recap, contains(r'Car Cash: $40.000'));
    });
  });

  group('ExportFileService', () {
    test(
      'saves, lists newest-first, and deletes sanitized xlsx files',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'rodasaldo_export_',
        );
        addTearDown(() async {
          if (tempDir.existsSync()) {
            await tempDir.delete(recursive: true);
          }
        });

        final service = ExportFileService(
          baseDirectoryProvider: () async => tempDir,
        );
        final report = ExportReportBuilder.build(
          profile: buildProfile(),
          allShifts: const <Shift>[],
          allExpenses: const <Expense>[],
          dateRange: ExportDateRange.custom(
            start: DateTime(2026, 12, 1),
            end: DateTime(2026, 12, 5),
          ),
          generatedAt: refNow,
        );

        final saved = await service.saveWorkbook(
          bytes: Uint8List.fromList(<int>[1, 2, 3, 4]),
          reportData: report,
        );
        expect(
          saved.fileName,
          'RodaSaldo_ABC_123_2026-12-01_to_2026-12-05.xlsx',
        );
        expect(saved.sizeBytes, 4);

        final list = await service.listSavedReports();
        expect(list.length, 1);
        expect(list.single.fileName, saved.fileName);

        await service.deleteReport(saved.path);
        expect(await service.listSavedReports(), isEmpty);
      },
    );
  });
}
