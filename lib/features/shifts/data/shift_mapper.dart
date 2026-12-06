import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/shift.dart';

/// Maps between Drift [ShiftRow] records and [Shift] domain entities.
abstract final class ShiftMapper {
  static Shift toDomain(ShiftRow row) {
    return Shift(
      id: row.id,
      vehicleId: row.vehicleId,
      status: ShiftStatus.fromSql(row.status),
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      startOdometerKm: row.startOdometerKm,
      endOdometerKm: row.endOdometerKm,
      grossEarningsMinor: row.grossEarningsMinor,
      cashEarningsMinor: row.cashEarningsMinor,
      digitalEarningsMinor: row.digitalEarningsMinor,
      tipsMinor: row.tipsMinor,
      tripsCount: row.tripsCount,
      platform: row.platform,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static ShiftsCompanion toCompanion(Shift shift) {
    return ShiftsCompanion(
      id: Value<String>(shift.id),
      vehicleId: Value<String>(shift.vehicleId),
      status: Value<String>(shift.status.sqlValue),
      startedAt: Value<DateTime>(shift.startedAt),
      endedAt: Value<DateTime?>(shift.endedAt),
      startOdometerKm: Value<int>(shift.startOdometerKm),
      endOdometerKm: Value<int?>(shift.endOdometerKm),
      grossEarningsMinor: Value<int>(shift.grossEarningsMinor),
      cashEarningsMinor: Value<int>(shift.cashEarningsMinor),
      digitalEarningsMinor: Value<int>(shift.digitalEarningsMinor),
      tipsMinor: Value<int>(shift.tipsMinor),
      tripsCount: Value<int?>(shift.tripsCount),
      platform: Value<String>(shift.platform),
      notes: Value<String?>(shift.notes),
      createdAt: Value<DateTime>(shift.createdAt),
      updatedAt: Value<DateTime>(shift.updatedAt),
    );
  }
}
