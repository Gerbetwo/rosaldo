import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/expenses.dart';
import 'tables/shifts.dart';
import 'tables/vehicle_profiles.dart';

part 'app_database.g.dart';

/// Primary offline-first SQLite database for RodaSaldo.
@DriftDatabase(tables: <Type>[VehicleProfiles, Shifts, Expenses])
class AppDatabase extends _$AppDatabase {
  /// Opens [AppDatabase] using [executor], defaulting to local SQLite storage.
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// Deterministic UUID for the seeded default vehicle profile.
  static const String defaultVehicleId = '00000000-0000-4000-8000-000000000001';

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await seedDefaultVehicleProfile();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createAll();
        await seedDefaultVehicleProfile();
      }
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Inserts a default vehicle profile on first run if no profile exists yet.
  Future<void> seedDefaultVehicleProfile() async {
    final existing = await select(vehicleProfiles).get();
    if (existing.isNotEmpty) {
      return;
    }

    final now = DateTime.now();
    await into(vehicleProfiles).insert(
      VehicleProfilesCompanion.insert(
        id: defaultVehicleId,
        name: 'Primary Vehicle',
        driverName: const Value<String>('Driver'),
        ownerName: const Value<String>('Owner'),
        currencyCode: const Value<String>('COP'),
        currencySymbol: const Value<String>(r'$'),
        fuelUnit: const Value<String>('gal'),
        splitMode: const Value<String>('percentage_net'),
        ownerShareBps: const Value<int>(5000),
        fixedDailyQuotaMinor: const Value<int>(0),
        currentOdometerKm: const Value<int>(0),
        createdAt: now,
        updatedAt: now,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'rodasaldo_db');
  }
}
