import 'shift.dart';

/// Repository contract for managing driver work shifts.
abstract interface class ShiftsRepository {
  /// Streams all shifts (newest first), optionally scoped to [vehicleId].
  Stream<List<Shift>> watchShifts({String? vehicleId});

  /// Streams the currently open shift, or `null` if no shift is active.
  Stream<Shift?> watchActiveShift({String? vehicleId});

  /// Returns the currently open shift, or `null` if none exists.
  Future<Shift?> getActiveShift({String? vehicleId});

  /// Starts a new open shift and advances vehicle odometer if higher.
  Future<Shift> startShift({
    required String vehicleId,
    required int startOdometerKm,
    DateTime? startedAt,
    String platform = 'InDrive',
    String? notes,
  });

  /// Updates the starting odometer of an open shift.
  Future<Shift> updateOpenShiftOdometer({
    required String shiftId,
    required int startOdometerKm,
  });

  /// Closes an active shift after validating odometer and monetary fields.
  Future<Shift> closeShift({
    required String shiftId,
    required int endOdometerKm,
    DateTime? endedAt,
    required int grossEarningsMinor,
    int cashEarningsMinor = 0,
    int digitalEarningsMinor = 0,
    int tipsMinor = 0,
    int? tripsCount,
    String? platform,
    String? notes,
  });

  /// Logs an already-completed shift in a single step (retroactive mode).
  Future<Shift> logCompletedShift({
    required String vehicleId,
    required DateTime startedAt,
    required DateTime endedAt,
    required int startOdometerKm,
    required int endOdometerKm,
    required int grossEarningsMinor,
    int cashEarningsMinor = 0,
    int digitalEarningsMinor = 0,
    int tipsMinor = 0,
    int? tripsCount,
    String platform = 'InDrive',
    String? notes,
  });

  /// Updates an existing shift record and advances odometer if higher.
  Future<Shift> updateShift(Shift shift);

  /// Permanently removes a shift by [id].
  Future<void> deleteShift(String id);
}
