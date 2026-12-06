import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/core/database/app_database.dart';
import 'package:rodasaldo/features/expenses/data/drift_expenses_repository.dart';
import 'package:rodasaldo/features/settings/data/drift_preferences_repository.dart';
import 'package:rodasaldo/features/settings/data/drift_settings_repository.dart';
import 'package:rodasaldo/features/settings/domain/app_preferences.dart';
import 'package:rodasaldo/features/shifts/data/drift_shifts_repository.dart';

void main() {
  group('AppDatabase v2 -> v3 migration', () {
    test('preserves seeded v2 vehicle, shift, and expense records and initializes app_preferences', () async {
      final nowSeconds =
          DateTime(2026, 12, 5, 14, 0).millisecondsSinceEpoch ~/ 1000;

      final db = AppDatabase(
        NativeDatabase.memory(
          setup: (rawDb) {
            rawDb.execute('PRAGMA foreign_keys = ON;');
            rawDb.execute('''
                CREATE TABLE vehicle_profiles (
                  id TEXT NOT NULL PRIMARY KEY,
                  name TEXT NOT NULL,
                  plate TEXT NULL,
                  driver_name TEXT NOT NULL DEFAULT 'Driver',
                  owner_name TEXT NOT NULL DEFAULT 'Owner',
                  currency_code TEXT NOT NULL DEFAULT 'COP',
                  currency_symbol TEXT NOT NULL DEFAULT '\$',
                  fuel_unit TEXT NOT NULL DEFAULT 'gal',
                  split_mode TEXT NOT NULL DEFAULT 'percentage_net',
                  owner_share_bps INTEGER NOT NULL DEFAULT 5000,
                  fixed_daily_quota_minor INTEGER NOT NULL DEFAULT 0,
                  current_odometer_km INTEGER NOT NULL DEFAULT 0,
                  created_at INTEGER NOT NULL,
                  updated_at INTEGER NOT NULL
                );
              ''');
            rawDb.execute('''
                CREATE TABLE shifts (
                  id TEXT NOT NULL PRIMARY KEY,
                  vehicle_id TEXT NOT NULL REFERENCES vehicle_profiles(id) ON DELETE CASCADE,
                  status TEXT NOT NULL,
                  started_at INTEGER NOT NULL,
                  ended_at INTEGER NULL,
                  start_odometer_km INTEGER NOT NULL,
                  end_odometer_km INTEGER NULL,
                  gross_earnings_minor INTEGER NOT NULL DEFAULT 0,
                  cash_earnings_minor INTEGER NOT NULL DEFAULT 0,
                  digital_earnings_minor INTEGER NOT NULL DEFAULT 0,
                  tips_minor INTEGER NOT NULL DEFAULT 0,
                  trips_count INTEGER NULL,
                  platform TEXT NOT NULL DEFAULT 'InDrive',
                  notes TEXT NULL,
                  created_at INTEGER NOT NULL,
                  updated_at INTEGER NOT NULL
                );
              ''');
            rawDb.execute('''
                CREATE TABLE expenses (
                  id TEXT NOT NULL PRIMARY KEY,
                  vehicle_id TEXT NOT NULL REFERENCES vehicle_profiles(id) ON DELETE CASCADE,
                  shift_id TEXT NULL REFERENCES shifts(id) ON DELETE SET NULL,
                  category TEXT NOT NULL,
                  amount_minor INTEGER NOT NULL,
                  occurred_at INTEGER NOT NULL,
                  odometer_km INTEGER NULL,
                  fuel_quantity_milli_units INTEGER NULL,
                  fuel_unit_price_minor INTEGER NULL,
                  is_full_tank INTEGER NOT NULL DEFAULT 0,
                  paid_by TEXT NOT NULL DEFAULT 'car_cash',
                  station_or_vendor TEXT NULL,
                  notes TEXT NULL,
                  created_at INTEGER NOT NULL,
                  updated_at INTEGER NOT NULL
                );
              ''');

            rawDb.execute(
              '''
                INSERT INTO vehicle_profiles (
                  id, name, plate, driver_name, owner_name, currency_code,
                  currency_symbol, fuel_unit, split_mode, owner_share_bps,
                  fixed_daily_quota_minor, current_odometer_km, created_at, updated_at
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);
                ''',
              <Object?>[
                AppDatabase.defaultVehicleId,
                'Spark GT',
                'ABC123',
                'Carlos',
                'Ana',
                'COP',
                r'$',
                'gal',
                'percentage_net',
                6000,
                0,
                45200,
                nowSeconds,
                nowSeconds,
              ],
            );

            rawDb.execute(
              '''
                INSERT INTO shifts (
                  id, vehicle_id, status, started_at, ended_at,
                  start_odometer_km, end_odometer_km, gross_earnings_minor,
                  cash_earnings_minor, digital_earnings_minor, tips_minor,
                  trips_count, platform, notes, created_at, updated_at
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);
                ''',
              <Object?>[
                'shift-v2-1',
                AppDatabase.defaultVehicleId,
                'closed',
                nowSeconds - 28800,
                nowSeconds,
                45050,
                45200,
                250000,
                180000,
                70000,
                10000,
                18,
                'Uber',
                'v2 historical shift',
                nowSeconds,
                nowSeconds,
              ],
            );

            rawDb.execute(
              '''
                INSERT INTO expenses (
                  id, vehicle_id, shift_id, category, amount_minor, occurred_at,
                  odometer_km, fuel_quantity_milli_units, fuel_unit_price_minor,
                  is_full_tank, paid_by, station_or_vendor, notes, created_at, updated_at
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);
                ''',
              <Object?>[
                'exp-v2-1',
                AppDatabase.defaultVehicleId,
                'shift-v2-1',
                'fuel',
                55000,
                nowSeconds - 3600,
                45150,
                3500,
                15714,
                1,
                'car_cash',
                'Terpel',
                'v2 fuel stop',
                nowSeconds,
                nowSeconds,
              ],
            );

            rawDb.execute('PRAGMA user_version = 2;');
          },
        ),
      );
      addTearDown(db.close);

      final settingsRepo = DriftSettingsRepository(db);
      final shiftsRepo = DriftShiftsRepository(db);
      final expensesRepo = DriftExpensesRepository(db);
      final prefsRepo = DriftPreferencesRepository(db);

      // Verify schema version upgraded to 3 cleanly.
      expect(db.schemaVersion, 3);
      final versionRow = await db
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(versionRow.read<int>('user_version'), 3);

      // Verify all existing v2 data remained intact without loss.
      final profile = await settingsRepo.getActiveProfile();
      expect(profile.name, 'Spark GT');
      expect(profile.plate, 'ABC123');
      expect(profile.ownerShareBps, 6000);
      expect(profile.currentOdometerKm, 45200);

      final shifts = await shiftsRepo.watchShifts().first;
      expect(shifts, hasLength(1));
      expect(shifts.first.id, 'shift-v2-1');
      expect(shifts.first.grossEarningsMinor, 250000);
      expect(shifts.first.tipsMinor, 10000);

      final expenses = await expensesRepo.watchExpenses().first;
      expect(expenses, hasLength(1));
      expect(expenses.first.id, 'exp-v2-1');
      expect(expenses.first.amountMinor, 55000);
      expect(expenses.first.fuelQuantityMilliUnits, 3500);
      expect(expenses.first.shiftId, 'shift-v2-1');

      // Verify default preferences seeded and writable.
      final prefs = await prefsRepo.getPreferences();
      expect(prefs.id, AppDatabase.defaultPreferencesId);
      expect(prefs.themeMode, AppThemePreference.system);
      expect(prefs.localeCode, AppLocalePreference.system);
      expect(prefs.lastBackupAt, isNull);

      await prefsRepo.setThemeMode(AppThemePreference.dark);
      await prefsRepo.setLocaleCode(AppLocalePreference.es);
      final updatedPrefs = await prefsRepo.getPreferences();
      expect(updatedPrefs.themeMode, AppThemePreference.dark);
      expect(updatedPrefs.localeCode, AppLocalePreference.es);
    });
  });
}
