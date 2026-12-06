import 'app_preferences.dart';

/// Repository contract for persisted theme, language, and backup metadata.
abstract interface class PreferencesRepository {
  /// Streams the active [AppPreferencesData] reactively.
  Stream<AppPreferencesData> watchPreferences();

  /// Fetches [AppPreferencesData], seeding defaults if missing.
  Future<AppPreferencesData> getPreferences();

  /// Persists the selected [mode] (`system`, `light`, or `dark`).
  Future<void> setThemeMode(AppThemePreference mode);

  /// Persists the selected [locale] (`system`, `en`, or `es`).
  Future<void> setLocaleCode(AppLocalePreference locale);

  /// Records [timestamp] as the most recent successful backup timestamp.
  Future<void> setLastBackupAt(DateTime timestamp);
}
