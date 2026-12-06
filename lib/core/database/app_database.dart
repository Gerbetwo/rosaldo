import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/app_preferences.dart';
import 'tables/expenses.dart';
import 'tables/shifts.dart';
import 'tables/vehicle_profiles.dart';

part 'app_database.g.dart';

/// Primary offline-first SQLite database for RodaSaldo.
@DriftDatabase(
  tables: <Type>[VehicleProfiles, Shifts, Expenses, AppPreferences],
)
class AppDatabase extends _$AppDatabase {
  /// Opens [AppDatabase] using [executor], defaulting to local SQLite storage.
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// Deterministic UUID for the seeded default vehicle profile.
  static const String defaultVehicleId = '00000000-0000-4000-8000-000000000001';

  /// Deterministic row ID for the persisted single-row application preferences.
  static const String defaultPreferencesId = 'default';

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await seedDefaultVehicleProfile();
      await seedDefaultPreferences();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createAll();
      } else if (from < 3) {
        await m.createTable(appPreferences);
      }
      await seedDefaultVehicleProfile();
      await seedDefaultPreferences();
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Inserts default UI preferences on first run or migration if missing.
  Future<void> seedDefaultPreferences() async {
    final existing = await select(appPreferences).get();
    if (existing.isNotEmpty) {
      return;
    }

    await into(appPreferences).insert(
      AppPreferencesCompanion.insert(
        id: const Value<String>(defaultPreferencesId),
        themeMode: const Value<String>('system'),
        localeCode: const Value<String>('system'),
        updatedAt: DateTime.now(),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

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
