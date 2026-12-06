import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../data/drift_settings_repository.dart';
import '../../domain/settings_repository.dart';
import '../../domain/vehicle_profile.dart';

/// Provides the [SettingsRepository] backed by local Drift SQLite.
final Provider<SettingsRepository> settingsRepositoryProvider =
    Provider<SettingsRepository>((Ref ref) {
      return DriftSettingsRepository(ref.watch(appDatabaseProvider));
    });

/// Streams the active [VehicleProfile] for reactive settings & dashboard KPIs.
final StreamProvider<VehicleProfile> vehicleProfileProvider =
    StreamProvider<VehicleProfile>((Ref ref) {
      return ref.watch(settingsRepositoryProvider).watchActiveProfile();
    });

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
