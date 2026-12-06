import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Primary offline-first SQLite database for RodaSaldo.
///
/// Feature tables (vehicle configs, work shifts, fuel logs, expenses) will be
/// registered here in subsequent feature sprints.
@DriftDatabase(tables: <Type>[])
class AppDatabase extends _$AppDatabase {
  /// Opens [AppDatabase] using [executor], defaulting to local SQLite storage.
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'rodasaldo_db');
  }
}
