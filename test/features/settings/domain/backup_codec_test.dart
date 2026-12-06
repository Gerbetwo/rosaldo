import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/features/expenses/domain/expense.dart';
import 'package:rodasaldo/features/settings/domain/backup_codec.dart';
import 'package:rodasaldo/features/settings/domain/vehicle_profile.dart';
import 'package:rodasaldo/features/shifts/domain/shift.dart';

void main() {
  final baseTime = DateTime.utc(2026, 12, 5, 18, 30, 0);

  BackupBundle buildSampleBundle() {
    final profile = VehicleProfile(
      id: 'veh-1',
      name: 'Kia Picanto',
      plate: 'XYZ789',
      driverName: 'Carlos',
      ownerName: 'Ana',
      currencyCode: 'COP',
      currencySymbol: r'$',
      fuelUnit: FuelUnit.gal,
      splitMode: SplitMode.percentageNet,
      ownerShareBps: 6000,
      fixedDailyQuotaMinor: 0,
      currentOdometerKm: 45300,
      createdAt: baseTime,
      updatedAt: baseTime,
    );
    final shift = Shift(
      id: 'shift-1',
      vehicleId: 'veh-1',
      status: ShiftStatus.closed,
      startedAt: DateTime.utc(2026, 12, 5, 8, 0),
      endedAt: DateTime.utc(2026, 12, 5, 16, 0),
      startOdometerKm: 45100,
      endOdometerKm: 45300,
      grossEarningsMinor: 220000,
      cashEarningsMinor: 150000,
      digitalEarningsMinor: 70000,
      tipsMinor: 15000,
      tripsCount: 16,
      platform: 'InDrive',
      notes: 'Good afternoon airport surge',
      createdAt: baseTime,
      updatedAt: baseTime,
    );
    final expense = Expense(
      id: 'exp-1',
      vehicleId: 'veh-1',
      shiftId: 'shift-1',
      category: ExpenseCategory.fuel,
      amountMinor: 64000,
      occurredAt: DateTime.utc(2026, 12, 5, 12, 30),
      odometerKm: 45210,
      fuelQuantityMilliUnits: 4125,
      fuelUnitPriceMinor: 15515,
      isFullTank: true,
      paidBy: ExpensePaidBy.carCash,
      stationOrVendor: 'Terpel',
      notes: 'Corriente',
      createdAt: baseTime,
      updatedAt: baseTime,
    );

    return BackupBundle(
      formatVersion: BackupCodec.currentFormatVersion,
      appId: BackupCodec.expectedAppId,
      exportedAt: baseTime,
      vehicleProfiles: <VehicleProfile>[profile],
      shifts: <Shift>[shift],
      expenses: <Expense>[expense],
    );
  }

  group('BackupCodec', () {
    test('encodes and decodes losslessly preserving exact integers, milli-units, and links', () {
      final original = buildSampleBundle();
      final rawJson = BackupCodec.encode(original);
      final decoded = BackupCodec.decode(rawJson);

      expect(decoded.formatVersion, 1);
      expect(decoded.appId, 'com.rodasaldo.app');
      expect(decoded.exportedAt.toUtc(), baseTime);

      expect(decoded.vehicleProfiles, hasLength(1));
      expect(decoded.vehicleProfiles.first.name, 'Kia Picanto');
      expect(decoded.vehicleProfiles.first.ownerShareBps, 6000);
      expect(decoded.vehicleProfiles.first.currentOdometerKm, 45300);

      expect(decoded.shifts, hasLength(1));
      expect(decoded.shifts.first.grossEarningsMinor, 220000);
      expect(decoded.shifts.first.tipsMinor, 15000);
      expect(decoded.shifts.first.endOdometerKm, 45300);

      expect(decoded.expenses, hasLength(1));
      expect(decoded.expenses.first.amountMinor, 64000);
      expect(decoded.expenses.first.fuelQuantityMilliUnits, 4125);
      expect(decoded.expenses.first.fuelUnitPriceMinor, 15515);
      expect(decoded.expenses.first.shiftId, 'shift-1');
      expect(decoded.expenses.first.isFullTank, isTrue);
    });

    test('rejects malformed JSON and wrong formatVersion / appId', () {
      expect(
        () => BackupCodec.decode('{not valid json'),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.invalidJson,
          ),
        ),
      );

      final validMap = jsonDecode(
        BackupCodec.encode(buildSampleBundle()),
      ) as Map<String, Object?>;

      final wrongVersion = Map<String, Object?>.from(validMap)
        ..['formatVersion'] = 99;
      expect(
        () => BackupCodec.decode(jsonEncode(wrongVersion)),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.unsupportedFormatVersion,
          ),
        ),
      );

      final wrongApp = Map<String, Object?>.from(validMap)
        ..['appId'] = 'com.other.app';
      expect(
        () => BackupCodec.decode(jsonEncode(wrongApp)),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.wrongAppId,
          ),
        ),
      );
    });

    test('rejects non-integer monetary fields, non-positive expenses, and broken FKs', () {
      final validMap = jsonDecode(
        BackupCodec.encode(buildSampleBundle()),
      ) as Map<String, Object?>;

      // Floating-point expense amount
      final floatExpense =
          jsonDecode(jsonEncode(validMap)) as Map<String, Object?>;
      ((floatExpense['expenses'] as List<Object?>).first
              as Map<String, Object?>)['amountMinor'] =
          64000.5;
      expect(
        () => BackupCodec.decode(jsonEncode(floatExpense)),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.invalidFieldType,
          ),
        ),
      );

      // Zero or negative expense amount
      final zeroExpense =
          jsonDecode(jsonEncode(validMap)) as Map<String, Object?>;
      ((zeroExpense['expenses'] as List<Object?>).first
              as Map<String, Object?>)['amountMinor'] =
          0;
      expect(
        () => BackupCodec.decode(jsonEncode(zeroExpense)),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.nonPositiveExpenseAmount,
          ),
        ),
      );

      // Negative shift gross earnings
      final negativeShift =
          jsonDecode(jsonEncode(validMap)) as Map<String, Object?>;
      ((negativeShift['shifts'] as List<Object?>).first
              as Map<String, Object?>)['grossEarningsMinor'] =
          -100;
      expect(
        () => BackupCodec.decode(jsonEncode(negativeShift)),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.negativeAmount,
          ),
        ),
      );

      // Expense referencing missing shiftId
      final brokenShiftFk =
          jsonDecode(jsonEncode(validMap)) as Map<String, Object?>;
      ((brokenShiftFk['expenses'] as List<Object?>).first
              as Map<String, Object?>)['shiftId'] =
          'missing-shift';
      expect(
        () => BackupCodec.decode(jsonEncode(brokenShiftFk)),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.brokenForeignKey,
          ),
        ),
      );

      // Shift referencing missing vehicleId
      final brokenVehicleFk =
          jsonDecode(jsonEncode(validMap)) as Map<String, Object?>;
      ((brokenVehicleFk['shifts'] as List<Object?>).first
              as Map<String, Object?>)['vehicleId'] =
          'missing-vehicle';
      expect(
        () => BackupCodec.decode(jsonEncode(brokenVehicleFk)),
        throwsA(
          isA<BackupFormatException>().having(
            (BackupFormatException e) => e.code,
            'code',
            BackupValidationErrorCode.brokenForeignKey,
          ),
        ),
      );
    });
  });
}
