/// Persisted application theme preference options.
enum AppThemePreference {
  system('system'),
  light('light'),
  dark('dark');

  const AppThemePreference(this.sqlValue);

  /// Persisted database string value.
  final String sqlValue;

  /// Resolves an [AppThemePreference] from its persisted [sqlValue].
  static AppThemePreference fromSql(String value) {
    return switch (value) {
      'system' => AppThemePreference.system,
      'light' => AppThemePreference.light,
      'dark' => AppThemePreference.dark,
      _ => throw ArgumentError.value(
        value,
        'value',
        'Unknown AppThemePreference',
      ),
    };
  }
}

/// Persisted application localization preference options.
enum AppLocalePreference {
  system('system'),
  en('en'),
  es('es');

  const AppLocalePreference(this.sqlValue);

  /// Persisted database string value.
  final String sqlValue;

  /// Resolves an [AppLocalePreference] from its persisted [sqlValue].
  static AppLocalePreference fromSql(String value) {
    return switch (value) {
      'system' => AppLocalePreference.system,
      'en' => AppLocalePreference.en,
      'es' => AppLocalePreference.es,
      _ => throw ArgumentError.value(
        value,
        'value',
        'Unknown AppLocalePreference',
      ),
    };
  }
}

/// Immutable domain entity holding persisted user preferences and backup metadata.
class AppPreferencesData {
  const AppPreferencesData({
    required this.id,
    required this.themeMode,
    required this.localeCode,
    this.lastBackupAt,
    required this.updatedAt,
  });

  /// Default single-row identifier (`'default'`).
  static const String defaultId = 'default';

  /// Safe fallback preferences used before the initial DB emission arrives.
  factory AppPreferencesData.defaults() {
    return AppPreferencesData(
      id: defaultId,
      themeMode: AppThemePreference.system,
      localeCode: AppLocalePreference.system,
      lastBackupAt: null,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  final String id;
  final AppThemePreference themeMode;
  final AppLocalePreference localeCode;
  final DateTime? lastBackupAt;
  final DateTime updatedAt;

  /// Returns a copy with overridden fields.
  AppPreferencesData copyWith({
    String? id,
    AppThemePreference? themeMode,
    AppLocalePreference? localeCode,
    DateTime? Function()? lastBackupAt,
    DateTime? updatedAt,
  }) {
    return AppPreferencesData(
      id: id ?? this.id,
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      lastBackupAt: lastBackupAt != null ? lastBackupAt() : this.lastBackupAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AppPreferencesData &&
            other.id == id &&
            other.themeMode == themeMode &&
            other.localeCode == localeCode &&
            other.lastBackupAt == lastBackupAt &&
            other.updatedAt == updatedAt;
  }

  @override
  int get hashCode =>
      Object.hash(id, themeMode, localeCode, lastBackupAt, updatedAt);
}
