import '../../../core/database/app_database.dart';
import '../domain/app_preferences.dart';
import '../domain/preferences_repository.dart';
import 'app_preferences_mapper.dart';

/// Drift-backed implementation of [PreferencesRepository].
class DriftPreferencesRepository implements PreferencesRepository {
  DriftPreferencesRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<AppPreferencesData> watchPreferences() {
    final query = _db.select(_db.appPreferences)
      ..where((t) => t.id.equals(AppDatabase.defaultPreferencesId))
      ..limit(1);

    return query.watchSingleOrNull().asyncMap((AppPreferenceRow? row) async {
      if (row != null) {
        return AppPreferencesMapper.toDomain(row);
      }
      return getPreferences();
    });
  }

  @override
  Future<AppPreferencesData> getPreferences() async {
    final existing =
        await (_db.select(_db.appPreferences)
              ..where((t) => t.id.equals(AppDatabase.defaultPreferencesId))
              ..limit(1))
            .getSingleOrNull();
    if (existing != null) {
      return AppPreferencesMapper.toDomain(existing);
    }

    await _db.seedDefaultPreferences();
    final seeded =
        await (_db.select(_db.appPreferences)
              ..where((t) => t.id.equals(AppDatabase.defaultPreferencesId))
              ..limit(1))
            .getSingle();
    return AppPreferencesMapper.toDomain(seeded);
  }

  @override
  Future<void> setThemeMode(AppThemePreference mode) async {
    final current = await getPreferences();
    final updated = current.copyWith(
      themeMode: mode,
      updatedAt: DateTime.now(),
    );
    await _db
        .into(_db.appPreferences)
        .insertOnConflictUpdate(AppPreferencesMapper.toCompanion(updated));
  }

  @override
  Future<void> setLocaleCode(AppLocalePreference locale) async {
    final current = await getPreferences();
    final updated = current.copyWith(
      localeCode: locale,
      updatedAt: DateTime.now(),
    );
    await _db
        .into(_db.appPreferences)
        .insertOnConflictUpdate(AppPreferencesMapper.toCompanion(updated));
  }

  @override
  Future<void> setLastBackupAt(DateTime timestamp) async {
    final current = await getPreferences();
    final updated = current.copyWith(
      lastBackupAt: () => timestamp,
      updatedAt: DateTime.now(),
    );
    await _db
        .into(_db.appPreferences)
        .insertOnConflictUpdate(AppPreferencesMapper.toCompanion(updated));
  }
}
