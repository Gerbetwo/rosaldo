import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../data/drift_preferences_repository.dart';
import '../../data/drift_settings_repository.dart';
import '../../domain/app_preferences.dart';
import '../../domain/preferences_repository.dart';
import '../../domain/settings_repository.dart';
import '../../domain/vehicle_profile.dart';

/// Provides the [SettingsRepository] backed by local Drift SQLite.
final Provider<SettingsRepository> settingsRepositoryProvider =
    Provider<SettingsRepository>((Ref ref) {
      return DriftSettingsRepository(ref.watch(appDatabaseProvider));
    });

/// Provides the [PreferencesRepository] backed by local Drift SQLite.
final Provider<PreferencesRepository> preferencesRepositoryProvider =
    Provider<PreferencesRepository>((Ref ref) {
      return DriftPreferencesRepository(ref.watch(appDatabaseProvider));
    });

/// Streams the active [VehicleProfile] for reactive settings & dashboard KPIs.
final StreamProvider<VehicleProfile> vehicleProfileProvider =
    StreamProvider<VehicleProfile>((Ref ref) {
      return ref.watch(settingsRepositoryProvider).watchActiveProfile();
    });

/// Streams the persisted [AppPreferencesData] for theme, locale, and backup state.
final StreamProvider<AppPreferencesData> appPreferencesProvider =
    StreamProvider<AppPreferencesData>((Ref ref) {
      return ref.watch(preferencesRepositoryProvider).watchPreferences();
    });

/// Controller handling persisted theme and language preference updates.
class PreferencesController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Updates and persists the selected [mode].
  Future<void> setThemeMode(AppThemePreference mode) async {
    state = const AsyncLoading<void>();
    final result = await AsyncValue.guard<void>(() async {
      await ref.read(preferencesRepositoryProvider).setThemeMode(mode);
    });
    if (ref.mounted) {
      state = result;
    }
  }

  /// Updates and persists the selected [locale].
  Future<void> setLocaleCode(AppLocalePreference locale) async {
    state = const AsyncLoading<void>();
    final result = await AsyncValue.guard<void>(() async {
      await ref.read(preferencesRepositoryProvider).setLocaleCode(locale);
    });
    if (ref.mounted) {
      state = result;
    }
  }

  /// Updates the persisted last backup timestamp.
  Future<void> setLastBackupAt(DateTime timestamp) async {
    await ref.read(preferencesRepositoryProvider).setLastBackupAt(timestamp);
  }
}

final AsyncNotifierProvider<PreferencesController, void>
preferencesControllerProvider =
    AsyncNotifierProvider<PreferencesController, void>(
      PreferencesController.new,
    );

/// Controller handling vehicle profile updates cleanly via Riverpod 3 [AsyncNotifier].
class SettingsController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Persists [profile] changes and refreshes async controller state.
  Future<bool> saveProfile(VehicleProfile profile) async {
    state = const AsyncLoading<void>();
    final result = await AsyncValue.guard<void>(() async {
      await ref.read(settingsRepositoryProvider).updateProfile(profile);
    });
    if (ref.mounted) {
      state = result;
    }
    return !result.hasError;
  }
}

final AsyncNotifierProvider<SettingsController, void>
settingsControllerProvider = AsyncNotifierProvider<SettingsController, void>(
  SettingsController.new,
);
