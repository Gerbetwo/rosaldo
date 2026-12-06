import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/vehicle_profile.dart';

/// Maps between Drift [VehicleProfileRow] records and [VehicleProfile] entities.
abstract final class VehicleProfileMapper {
  static VehicleProfile toDomain(VehicleProfileRow row) {
    return VehicleProfile(
      id: row.id,
      name: row.name,
      plate: row.plate,
      driverName: row.driverName,
      ownerName: row.ownerName,
      currencyCode: row.currencyCode,
      currencySymbol: row.currencySymbol,
      fuelUnit: FuelUnit.fromSql(row.fuelUnit),
      splitMode: SplitMode.fromSql(row.splitMode),
      ownerShareBps: row.ownerShareBps,
      fixedDailyQuotaMinor: row.fixedDailyQuotaMinor,
      currentOdometerKm: row.currentOdometerKm,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static VehicleProfilesCompanion toCompanion(VehicleProfile profile) {
    return VehicleProfilesCompanion(
      id: Value<String>(profile.id),
      name: Value<String>(profile.name),
      plate: Value<String?>(profile.plate),
      driverName: Value<String>(profile.driverName),
      ownerName: Value<String>(profile.ownerName),
      currencyCode: Value<String>(profile.currencyCode),
      currencySymbol: Value<String>(profile.currencySymbol),
      fuelUnit: Value<String>(profile.fuelUnit.sqlValue),
      splitMode: Value<String>(profile.splitMode.sqlValue),
      ownerShareBps: Value<int>(profile.ownerShareBps),
      fixedDailyQuotaMinor: Value<int>(profile.fixedDailyQuotaMinor),
      currentOdometerKm: Value<int>(profile.currentOdometerKm),
      createdAt: Value<DateTime>(profile.createdAt),
      updatedAt: Value<DateTime>(profile.updatedAt),
    );
  }
}
