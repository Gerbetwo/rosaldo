import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/core/database/app_database.dart';
import 'package:rodasaldo/features/expenses/data/drift_expenses_repository.dart';
import 'package:rodasaldo/features/expenses/domain/expense.dart';
import 'package:rodasaldo/features/settings/data/backup_file_service.dart';
import 'package:rodasaldo/features/settings/data/drift_backup_repository.dart';
import 'package:rodasaldo/features/settings/data/drift_settings_repository.dart';
import 'package:rodasaldo/features/settings/domain/backup_codec.dart';
import 'package:rodasaldo/features/settings/domain/vehicle_profile.dart';
import 'package:rodasaldo/features/shifts/data/drift_shifts_repository.dart';
import 'package:rodasaldo/features/shifts/domain/shift.dart';

void main() {
  group('DriftBackupRepository & BackupFileService', () {
    test('full export -> overwrite -> transactional restore preserves exact DB state', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final settingsRepo = DriftSettingsRepository(db);
      final shiftsRepo = DriftShiftsRepository(db);
      final expensesRepo = DriftExpensesRepository(db);
      final backupRepo = DriftBackupRepository(db);

      final tempDir = await Directory.systemTemp.createTemp(
        'rodasaldo_backup_test_',
      );
      addTearDown(() async {
        if (tempDir.existsSync()) {
          await tempDir.delete(recursive: true);
        }
      });
      final storageService = BackupFileService(
        baseDirectoryProvider: () async => tempDir,
      );

      final defaultProfile = await settingsRepo.getActiveProfile();
      final customProfile = await settingsRepo.updateProfile(
        defaultProfile.copyWith(
          name: 'Chevrolet Beat',
          plate: () => 'RST456',
          driverName: 'Mateo',
          ownerName: 'Laura',
          currencyCode: 'COP',
          fuelUnit: FuelUnit.gal,
          splitMode: SplitMode.percentageNet,
          ownerShareBps: 5500,
          currentOdometerKm: 32000,
        ),
      );

      final closedShift = await shiftsRepo.logCompletedShift(
        vehicleId: customProfile.id,
        startedAt: DateTime(2026, 12, 4, 8, 0),
        endedAt: DateTime(2026, 12, 4, 16, 0),
        startOdometerKm: 32000,
        endOdometerKm: 32145,
        grossEarningsMinor: 195000,
        cashEarningsMinor: 125000,
        digitalEarningsMinor: 70000,
        tipsMinor: 8000,
        tripsCount: 15,
        platform: 'InDrive',
        notes: 'Full shift',
      );

      final fuelExpense = await expensesRepo.addFuelExpense(
        vehicleId: customProfile.id,
        shiftId: closedShift.id,
        amountMinor: 52000,
        fuelQuantityMilliUnits: 3250,
        fuelUnitPriceMinor: 16000,
        occurredAt: DateTime(2026, 12, 4, 12, 0),
        odometerKm: 32080,
        isFullTank: true,
        paidBy: ExpensePaidBy.carCash,
        stationOrVendor: 'Primax',
      );

      final washExpense = await expensesRepo.addExpense(
        vehicleId: customProfile.id,
        category: ExpenseCategory.carWash,
        amountMinor: 20000,
        occurredAt: DateTime(2026, 12, 4, 17, 0),
        paidBy: ExpensePaidBy.driver,
        notes: 'Interior',
      );

      // Export to JSON file on disk
      final exportedAt = DateTime(2026, 12, 5, 19, 15);
      final snapshot = await backupRepo.exportSnapshot(exportedAt: exportedAt);
      final savedFile = await storageService.saveBackup(snapshot);
      expect(savedFile.fileName, 'RodaSaldo_Backup_2026-12-05_1915.json');

      final rawJson = await File(savedFile.path).readAsString();
      final decodedBundle = BackupCodec.decode(rawJson);

      // Mutate database after backup (add new records & modify vehicle)
      await settingsRepo.updateProfile(
        customProfile.copyWith(name: 'Modified Temp Car', ownerShareBps: 7000),
      );
      await shiftsRepo.logCompletedShift(
        vehicleId: customProfile.id,
        startedAt: DateTime(2026, 12, 5, 9, 0),
        endedAt: DateTime(2026, 12, 5, 13, 0),
        startOdometerKm: 32200,
        endOdometerKm: 32290,
        grossEarningsMinor: 90000,
      );
      await expensesRepo.addExpense(
        vehicleId: customProfile.id,
        category: ExpenseCategory.tolls,
        amountMinor: 12000,
      );
      expect((await shiftsRepo.watchShifts().first), hasLength(2));
      expect((await expensesRepo.watchExpenses().first), hasLength(3));

      // Restore from decoded backup
      await backupRepo.restoreSnapshot(decodedBundle);

      final restoredProfile = await settingsRepo.getActiveProfile();
      final restoredShifts = await shiftsRepo.watchShifts().first;
      final restoredExpenses = await expensesRepo.watchExpenses().first;

      expect(restoredProfile.name, 'Chevrolet Beat');
      expect(restoredProfile.plate, 'RST456');
      expect(restoredProfile.ownerShareBps, 5500);
      expect(restoredProfile.currentOdometerKm, 32145);

      expect(restoredShifts, hasLength(1));
      expect(restoredShifts.first.id, closedShift.id);
      expect(restoredShifts.first.grossEarningsMinor, 195000);
      expect(restoredShifts.first.tipsMinor, 8000);
      expect(restoredShifts.first.tripsCount, 15);

      expect(restoredExpenses, hasLength(2));
      final restoredFuel = restoredExpenses.firstWhere(
        (Expense e) => e.id == fuelExpense.id,
      );
      expect(restoredFuel.amountMinor, 52000);
      expect(restoredFuel.fuelQuantityMilliUnits, 3250);
      expect(restoredFuel.fuelUnitPriceMinor, 16000);
      expect(restoredFuel.shiftId, closedShift.id);
      expect(restoredFuel.isFullTank, isTrue);

      final restoredWash = restoredExpenses.firstWhere(
        (Expense e) => e.id == washExpense.id,
      );
      expect(restoredWash.amountMinor, 20000);
      expect(restoredWash.paidBy, ExpensePaidBy.driver);
    });

    test('rolls back transaction cleanly on constraint failure without losing existing rows', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final settingsRepo = DriftSettingsRepository(db);
      final shiftsRepo = DriftShiftsRepository(db);
      final backupRepo = DriftBackupRepository(db);

      final existingProfile = await settingsRepo.getActiveProfile();
      await settingsRepo.updateProfile(
        existingProfile.copyWith(name: 'Live Original Car'),
      );
      await shiftsRepo.logCompletedShift(
        vehicleId: existingProfile.id,
        startedAt: DateTime(2026, 12, 5, 8, 0),
        endedAt: DateTime(2026, 12, 5, 12, 0),
        startOdometerKm: 1000,
        endOdometerKm: 1050,
        grossEarningsMinor: 75000,
      );

      // Bundle containing a valid vehicle, but an expense violating SQLite FK
      // to trigger failure midway after deletes & profile insert inside the transaction.
      final brokenBundle = BackupBundle(
        formatVersion: 1,
        appId: BackupCodec.expectedAppId,
        exportedAt: DateTime(2026, 12, 5, 13, 0),
        vehicleProfiles: <VehicleProfile>[
          existingProfile.copyWith(name: 'Should Rollback Car'),
        ],
        shifts: const <Shift>[],
        expenses: <Expense>[
          Expense(
            id: 'bad-exp',
            vehicleId: 'non-existent-vehicle-id',
            category: ExpenseCategory.other,
            amountMinor: 5000,
            occurredAt: DateTime(2026, 12, 5, 12, 0),
            isFullTank: false,
            paidBy: ExpensePaidBy.carCash,
            createdAt: DateTime(2026, 12, 5, 12, 0),
            updatedAt: DateTime(2026, 12, 5, 12, 0),
          ),
        ],
      );

      await expectLater(
        backupRepo.restoreSnapshot(brokenBundle),
        throwsA(isA<SqliteException>()),
      );

      // Original records remain completely intact after rollback.
      final postProfile = await settingsRepo.getActiveProfile();
      final postShifts = await shiftsRepo.watchShifts().first;
      expect(postProfile.name, 'Live Original Car');
      expect(postShifts, hasLength(1));
      expect(postShifts.first.grossEarningsMinor, 75000);
    });
  });
}
