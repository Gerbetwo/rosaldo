import 'vehicle_profile.dart';

/// Repository contract for managing the vehicle profile and settlement rules.
abstract interface class SettingsRepository {
  /// Streams the active vehicle profile reactively.
  Stream<VehicleProfile> watchActiveProfile();

  /// Fetches the active vehicle profile, seeding a default if missing.
  Future<VehicleProfile> getActiveProfile();

  /// Persists updated settings on [profile].
  Future<VehicleProfile> updateProfile(VehicleProfile profile);

  /// Advances the stored odometer if [odometerKm] exceeds the current value.
  Future<void> advanceOdometerIfHigher({
    required String vehicleId,
    required int odometerKm,
  });
}
