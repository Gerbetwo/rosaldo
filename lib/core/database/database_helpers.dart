import 'package:drift/drift.dart';

import 'app_database.dart';

/// Shared atomic database queries reused across repositories.
extension AppDatabaseHelpers on AppDatabase {
  /// Advances `vehicle_profiles.current_odometer_km` if [odometerKm] is higher.
  Future<void> advanceVehicleOdometerIfHigher({
    required String vehicleId,
    required int odometerKm,
    DateTime? timestamp,
  }) async {
    if (odometerKm < 0) {
      throw ArgumentError.value(
        odometerKm,
        'odometerKm',
        'Odometer cannot be negative',
      );
    }

    final current = await (select(
      vehicleProfiles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (current == null || odometerKm <= current.currentOdometerKm) {
      return;
    }

    await (update(vehicleProfiles)..where((t) => t.id.equals(vehicleId))).write(
      VehicleProfilesCompanion(
        currentOdometerKm: Value<int>(odometerKm),
        updatedAt: Value<DateTime>(timestamp ?? DateTime.now()),
      ),
    );
  }

  /// Returns the currently open shift ID for [vehicleId], if one exists.
  Future<String?> findOpenShiftId(String vehicleId) async {
    final row =
        await (select(shifts)
              ..where(
                (t) => t.vehicleId.equals(vehicleId) & t.status.equals('open'),
              )
              ..orderBy(<OrderingTerm Function($ShiftsTable)>[
                (t) => OrderingTerm.desc(t.startedAt),
              ])
              ..limit(1))
            .getSingleOrNull();
    return row?.id;
  }
}
