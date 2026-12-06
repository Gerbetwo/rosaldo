import 'package:drift/drift.dart';

/// Drift table storing vehicle configuration, units, and settlement split rules.
@DataClassName('VehicleProfileRow')
class VehicleProfiles extends Table {
  @override
  String get tableName => 'vehicle_profiles';

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};

  @override
  List<String> get customConstraints => const <String>[
    "CHECK (fuel_unit IN ('gal', 'L'))",
    "CHECK (split_mode IN ('percentage_net', 'percentage_gross', 'fixed_daily_quota'))",
    'CHECK (owner_share_bps >= 0 AND owner_share_bps <= 10000)',
    'CHECK (fixed_daily_quota_minor >= 0)',
    'CHECK (current_odometer_km >= 0)',
  ];

  TextColumn get id => text()();

  TextColumn get name => text().withLength(min: 1, max: 120)();

  TextColumn get plate => text().nullable()();

  TextColumn get driverName =>
      text().withDefault(const Constant<String>('Driver'))();

  TextColumn get ownerName =>
      text().withDefault(const Constant<String>('Owner'))();

  TextColumn get currencyCode =>
      text().withDefault(const Constant<String>('COP'))();

  TextColumn get currencySymbol =>
      text().withDefault(const Constant<String>(r'$'))();

  TextColumn get fuelUnit =>
      text().withDefault(const Constant<String>('gal'))();

  TextColumn get splitMode =>
      text().withDefault(const Constant<String>('percentage_net'))();

  IntColumn get ownerShareBps =>
      integer().withDefault(const Constant<int>(5000))();

  IntColumn get fixedDailyQuotaMinor =>
      integer().withDefault(const Constant<int>(0))();

  IntColumn get currentOdometerKm =>
      integer().withDefault(const Constant<int>(0))();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();
}
