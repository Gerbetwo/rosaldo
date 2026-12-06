import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_helpers.dart';
import '../domain/settings_repository.dart';
import '../domain/vehicle_profile.dart';
import 'vehicle_profile_mapper.dart';

/// Drift-backed implementation of [SettingsRepository].
class DriftSettingsRepository implements SettingsRepository {
  DriftSettingsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<VehicleProfile> watchActiveProfile() {
    final query = (_db.select(_db.vehicleProfiles)
      ..orderBy(<OrderingTerm Function($VehicleProfilesTable)>[
        (t) => OrderingTerm.asc(t.createdAt),
      ])
      ..limit(1));

    return query.watchSingleOrNull().asyncMap((VehicleProfileRow? row) async {
      if (row != null) {
        return VehicleProfileMapper.toDomain(row);
      }
      return getActiveProfile();
    });
  }

  @override
  Future<VehicleProfile> getActiveProfile() async {
    final existing =
        await (_db.select(_db.vehicleProfiles)
              ..orderBy(<OrderingTerm Function($VehicleProfilesTable)>[
                (t) => OrderingTerm.asc(t.createdAt),
              ])
              ..limit(1))
            .getSingleOrNull();
    if (existing != null) {
      return VehicleProfileMapper.toDomain(existing);
    }

    await _db.seedDefaultVehicleProfile();
    final seeded =
        await (_db.select(_db.vehicleProfiles)
              ..orderBy(<OrderingTerm Function($VehicleProfilesTable)>[
                (t) => OrderingTerm.asc(t.createdAt),
              ])
              ..limit(1))
            .getSingle();
    return VehicleProfileMapper.toDomain(seeded);
  }

  @override
  Future<VehicleProfile> updateProfile(VehicleProfile profile) async {
    final trimmedName = profile.name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(
        profile.name,
        'name',
        'Vehicle name cannot be empty',
      );
    }
    if (profile.ownerShareBps < 0 || profile.ownerShareBps > 10000) {
      throw ArgumentError.value(
        profile.ownerShareBps,
        'ownerShareBps',
        'Owner share must be between 0 and 10000 bps',
      );
    }
    if (profile.fixedDailyQuotaMinor < 0) {
      throw ArgumentError.value(
        profile.fixedDailyQuotaMinor,
        'fixedDailyQuotaMinor',
        'Daily quota cannot be negative',
      );
    }
    if (profile.currentOdometerKm < 0) {
      throw ArgumentError.value(
        profile.currentOdometerKm,
        'currentOdometerKm',
        'Odometer cannot be negative',
      );
    }

    final normalizedPlate = profile.plate?.trim();
    final updated = profile.copyWith(
      name: trimmedName,
      plate: () => (normalizedPlate == null || normalizedPlate.isEmpty)
          ? null
          : normalizedPlate,
      driverName: profile.driverName.trim().isEmpty
          ? 'Driver'
          : profile.driverName.trim(),
      ownerName: profile.ownerName.trim().isEmpty
          ? 'Owner'
          : profile.ownerName.trim(),
      currencyCode: profile.currencyCode.trim().isEmpty
          ? 'COP'
          : profile.currencyCode.trim().toUpperCase(),
      currencySymbol: profile.currencySymbol.trim().isEmpty
          ? r'$'
          : profile.currencySymbol.trim(),
      updatedAt: DateTime.now(),
    );

    await _db
        .into(_db.vehicleProfiles)
        .insertOnConflictUpdate(VehicleProfileMapper.toCompanion(updated));
    return updated;
  }

  @override
  Future<void> advanceOdometerIfHigher({
    required String vehicleId,
    required int odometerKm,
  }) {
    return _db.advanceVehicleOdometerIfHigher(
      vehicleId: vehicleId,
      odometerKm: odometerKm,
    );
  }
}
