import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/app_preferences.dart';

/// Maps between Drift [AppPreferenceRow] records and [AppPreferencesData].
abstract final class AppPreferencesMapper {
  static AppPreferencesData toDomain(AppPreferenceRow row) {
    return AppPreferencesData(
      id: row.id,
      themeMode: AppThemePreference.fromSql(row.themeMode),
      localeCode: AppLocalePreference.fromSql(row.localeCode),
      lastBackupAt: row.lastBackupAt,
      updatedAt: row.updatedAt,
    );
  }

  static AppPreferencesCompanion toCompanion(AppPreferencesData prefs) {
    return AppPreferencesCompanion(
      id: Value<String>(prefs.id),
      themeMode: Value<String>(prefs.themeMode.sqlValue),
      localeCode: Value<String>(prefs.localeCode.sqlValue),
      lastBackupAt: Value<DateTime?>(prefs.lastBackupAt),
      updatedAt: Value<DateTime>(prefs.updatedAt),
    );
  }
}
