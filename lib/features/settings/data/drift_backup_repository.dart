import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../expenses/data/expense_mapper.dart';
import '../../shifts/data/shift_mapper.dart';
import '../domain/backup_codec.dart';
import '../domain/backup_service.dart';
import 'vehicle_profile_mapper.dart';

/// Drift-backed implementation of [BackupRepository] supporting atomic restores.
class DriftBackupRepository implements BackupRepository {
  DriftBackupRepository(this._db);

  final AppDatabase _db;

  @override
  Future<BackupBundle> exportSnapshot({DateTime? exportedAt}) async {
    return _db.transaction(() async {
      final profileRows =
          await (_db.select(_db.vehicleProfiles)
                ..orderBy(<OrderingTerm Function($VehicleProfilesTable)>[
                  (t) => OrderingTerm.asc(t.createdAt),
                ]))
              .get();
      final shiftRows =
          await (_db.select(_db.shifts)
                ..orderBy(<OrderingTerm Function($ShiftsTable)>[
                  (t) => OrderingTerm.asc(t.startedAt),
                ]))
              .get();
      final expenseRows =
          await (_db.select(_db.expenses)
                ..orderBy(<OrderingTerm Function($ExpensesTable)>[
                  (t) => OrderingTerm.asc(t.occurredAt),
                ]))
              .get();

      return BackupBundle(
        formatVersion: BackupCodec.currentFormatVersion,
        appId: BackupCodec.expectedAppId,
        exportedAt: exportedAt ?? DateTime.now(),
        vehicleProfiles: profileRows
            .map(VehicleProfileMapper.toDomain)
            .toList(),
        shifts: shiftRows.map(ShiftMapper.toDomain).toList(),
        expenses: expenseRows.map(ExpenseMapper.toDomain).toList(),
      );
    });
  }

  @override
  Future<void> restoreSnapshot(BackupBundle bundle) async {
    if (bundle.vehicleProfiles.isEmpty) {
      throw const BackupFormatException(
        BackupValidationErrorCode.emptyVehicleProfiles,
      );
    }

    await _db.transaction(() async {
      await _db.delete(_db.expenses).go();
      await _db.delete(_db.shifts).go();
      await _db.delete(_db.vehicleProfiles).go();

      for (final profile in bundle.vehicleProfiles) {
        await _db
            .into(_db.vehicleProfiles)
            .insert(VehicleProfileMapper.toCompanion(profile));
      }
      for (final shift in bundle.shifts) {
        await _db.into(_db.shifts).insert(ShiftMapper.toCompanion(shift));
      }
      for (final expense in bundle.expenses) {
        await _db.into(_db.expenses).insert(ExpenseMapper.toCompanion(expense));
      }
    });
  }
}
