import 'package:drift/drift.dart';

import 'vehicle_profiles.dart';

/// Drift table storing active and completed ride-hailing work shifts.
@DataClassName('ShiftRow')
@TableIndex(name: 'idx_shifts_started_at', columns: <Symbol>{#startedAt})
@TableIndex(
  name: 'idx_shifts_vehicle_status',
  columns: <Symbol>{#vehicleId, #status},
)
class Shifts extends Table {
  @override
  String get tableName => 'shifts';

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};

  @override
  List<String> get customConstraints => const <String>[
    "CHECK (status IN ('open', 'closed'))",
    'CHECK (start_odometer_km >= 0)',
    'CHECK (end_odometer_km IS NULL OR end_odometer_km >= start_odometer_km)',
    'CHECK (gross_earnings_minor >= 0)',
    'CHECK (cash_earnings_minor >= 0)',
    'CHECK (digital_earnings_minor >= 0)',
    'CHECK (tips_minor >= 0)',
  ];

  TextColumn get id => text()();

  TextColumn get vehicleId =>
      text().references(VehicleProfiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get status => text()();

  DateTimeColumn get startedAt => dateTime()();

  DateTimeColumn get endedAt => dateTime().nullable()();

  IntColumn get startOdometerKm => integer()();

  IntColumn get endOdometerKm => integer().nullable()();

  IntColumn get grossEarningsMinor =>
      integer().withDefault(const Constant<int>(0))();

  IntColumn get cashEarningsMinor =>
      integer().withDefault(const Constant<int>(0))();

  IntColumn get digitalEarningsMinor =>
      integer().withDefault(const Constant<int>(0))();

  IntColumn get tipsMinor => integer().withDefault(const Constant<int>(0))();

  IntColumn get tripsCount => integer().nullable()();

  TextColumn get platform =>
      text().withDefault(const Constant<String>('InDrive'))();

  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();
}
