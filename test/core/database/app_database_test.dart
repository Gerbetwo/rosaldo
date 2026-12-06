import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/core/database/app_database.dart';
import 'package:rodasaldo/features/expenses/data/drift_expenses_repository.dart';
import 'package:rodasaldo/features/expenses/domain/expense.dart';
import 'package:rodasaldo/features/settings/data/drift_settings_repository.dart';
import 'package:rodasaldo/features/settings/domain/vehicle_profile.dart';
import 'package:rodasaldo/features/shifts/data/drift_shifts_repository.dart';
import 'package:rodasaldo/features/shifts/domain/shift.dart';

void main() {
  late AppDatabase db;
  late DriftSettingsRepository settingsRepo;
  late DriftShiftsRepository shiftsRepo;
  late DriftExpensesRepository expensesRepo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    settingsRepo = DriftSettingsRepository(db);
    shiftsRepo = DriftShiftsRepository(db);
    expensesRepo = DriftExpensesRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('AppDatabase & Drift Repositories', () {
    test(
      'seeds default COP/gal 50-50 net vehicle profile on first launch',
      () async {
        final profile = await settingsRepo.getActiveProfile();

        expect(profile.id, AppDatabase.defaultVehicleId);
        expect(profile.currencyCode, 'COP');
        expect(profile.currencySymbol, r'$');
        expect(profile.fuelUnit, FuelUnit.gal);
        expect(profile.splitMode, SplitMode.percentageNet);
        expect(profile.ownerShareBps, 5000);
        expect(profile.currentOdometerKm, 0);
      },
    );

    test('manages open/close shift lifecycle and advances odometer only upward', () async {
      final profile = await settingsRepo.getActiveProfile();

      final opened = await shiftsRepo.startShift(
        vehicleId: profile.id,
        startOdometerKm: 45100,
        platform: 'InDrive',
      );
      expect(opened.status, ShiftStatus.open);

      final afterStartProfile = await settingsRepo.getActiveProfile();
      expect(afterStartProfile.currentOdometerKm, 45100);

      // Cannot open a second shift while one is already open.
      await expectLater(
        shiftsRepo.startShift(vehicleId: profile.id, startOdometerKm: 45110),
        throwsStateError,
      );

      // Cannot close shift with ending odometer < starting odometer.
      await expectLater(
        shiftsRepo.closeShift(
          shiftId: opened.id,
          endOdometerKm: 45050,
          grossEarningsMinor: 100000,
        ),
        throwsArgumentError,
      );

      final closed = await shiftsRepo.closeShift(
        shiftId: opened.id,
        endOdometerKm: 45240,
        grossEarningsMinor: 195000,
        cashEarningsMinor: 120000,
        digitalEarningsMinor: 75000,
        tipsMinor: 5000,
        tripsCount: 14,
      );
      expect(closed.status, ShiftStatus.closed);
      expect(closed.distanceKm, 140);
      expect(closed.totalRevenueMinor, 200000);

      final afterCloseProfile = await settingsRepo.getActiveProfile();
      expect(afterCloseProfile.currentOdometerKm, 45240);
      expect(await shiftsRepo.getActiveShift(vehicleId: profile.id), isNull);

      // Logging a lower retroactive odometer does not regress vehicle odometer.
      await shiftsRepo.logCompletedShift(
        vehicleId: profile.id,
        startedAt: DateTime(2026, 12, 4, 8),
        endedAt: DateTime(2026, 12, 4, 16),
        startOdometerKm: 44800,
        endOdometerKm: 44950,
        grossEarningsMinor: 140000,
      );
      final afterPastProfile = await settingsRepo.getActiveProfile();
      expect(afterPastProfile.currentOdometerKm, 45240);
    });

    test('auto-links expenses to active shift and advances odometer', () async {
      final profile = await settingsRepo.getActiveProfile();

      final unlinked = await expensesRepo.addExpense(
        vehicleId: profile.id,
        category: ExpenseCategory.carWash,
        amountMinor: 25000,
      );
      expect(unlinked.shiftId, isNull);

      final active = await shiftsRepo.startShift(
        vehicleId: profile.id,
        startOdometerKm: 50000,
      );

      final fuel = await expensesRepo.addFuelExpense(
        vehicleId: profile.id,
        amountMinor: 60000,
        fuelUnitPriceMinor: 15000,
        odometerKm: 50080,
        isFullTank: true,
        paidBy: ExpensePaidBy.carCash,
      );
      expect(fuel.shiftId, active.id);
      expect(fuel.fuelQuantityMilliUnits, 4000);

      final updatedProfile = await settingsRepo.getActiveProfile();
      expect(updatedProfile.currentOdometerKm, 50080);

      // Deleting the shift sets shiftId on linked expenses to null without deleting them.
      await shiftsRepo.deleteShift(active.id);
      final expenses = await expensesRepo.watchExpenses().first;
      final persistedFuel = expenses.firstWhere((Expense e) => e.id == fuel.id);
      expect(persistedFuel.shiftId, isNull);
    });

    test(
      'enforces foreign key constraints and cascades vehicle profile deletion',
      () async {
        await expectLater(
          shiftsRepo.startShift(
            vehicleId: 'non-existent-vehicle',
            startOdometerKm: 100,
          ),
          throwsA(isA<SqliteException>()),
        );

        final profile = await settingsRepo.getActiveProfile();
        await shiftsRepo.startShift(
          vehicleId: profile.id,
          startOdometerKm: 12000,
        );
        await expensesRepo.addExpense(
          vehicleId: profile.id,
          category: ExpenseCategory.tolls,
          amountMinor: 14000,
        );

        await (db.delete(
          db.vehicleProfiles,
        )..where((t) => t.id.equals(profile.id))).go();

        final remainingShifts = await db.select(db.shifts).get();
        final remainingExpenses = await db.select(db.expenses).get();
        expect(remainingShifts, isEmpty);
        expect(remainingExpenses, isEmpty);
      },
    );
  });
}
