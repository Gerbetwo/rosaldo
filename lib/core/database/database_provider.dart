import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// Provides the singleton local Drift database instance and closes it on dispose.
final Provider<AppDatabase> appDatabaseProvider = Provider<AppDatabase>((
  Ref ref,
) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
