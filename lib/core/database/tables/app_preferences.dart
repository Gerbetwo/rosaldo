import 'package:drift/drift.dart';

/// Drift table storing persisted UI, locale, and backup metadata preferences.
@DataClassName('AppPreferenceRow')
class AppPreferences extends Table {
  @override
  String get tableName => 'app_preferences';

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};

  @override
  List<String> get customConstraints => const <String>[
    "CHECK (theme_mode IN ('system', 'light', 'dark'))",
    "CHECK (locale_code IN ('system', 'en', 'es'))",
  ];

  TextColumn get id => text().withDefault(const Constant<String>('default'))();

  TextColumn get themeMode =>
      text().withDefault(const Constant<String>('system'))();

  TextColumn get localeCode =>
      text().withDefault(const Constant<String>('system'))();

  DateTimeColumn get lastBackupAt => dateTime().nullable()();

  DateTimeColumn get updatedAt => dateTime()();
}
