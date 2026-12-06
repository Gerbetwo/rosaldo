import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../data/drift_shifts_repository.dart';
import '../../domain/shift.dart';
import '../../domain/shifts_repository.dart';

/// Provides the [ShiftsRepository] backed by local Drift SQLite.
final Provider<ShiftsRepository> shiftsRepositoryProvider =
    Provider<ShiftsRepository>((Ref ref) {
      return DriftShiftsRepository(ref.watch(appDatabaseProvider));
    });

/// Streams all recorded shifts ordered newest-first.
final StreamProvider<List<Shift>> shiftsStreamProvider =
    StreamProvider<List<Shift>>((Ref ref) {
      return ref.watch(shiftsRepositoryProvider).watchShifts();
    });

/// Streams the currently active (`open`) work shift, or `null` if none.
final StreamProvider<Shift?> activeShiftProvider = StreamProvider<Shift?>((
  Ref ref,
) {
  return ref.watch(shiftsRepositoryProvider).watchActiveShift();
});

/// Controller for starting, closing, logging, updating, and deleting shifts.
class ShiftsController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<bool> startShift({
    required String vehicleId,
    required int startOdometerKm,
    DateTime? startedAt,
    String platform = 'InDrive',
    String? notes,
  }) {
    return _runMutation(() async {
      await ref
          .read(shiftsRepositoryProvider)
          .startShift(
            vehicleId: vehicleId,
            startOdometerKm: startOdometerKm,
            startedAt: startedAt,
            platform: platform,
            notes: notes,
          );
    });
  }

  Future<bool> closeShift({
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
  }) {
    return _runMutation(() async {
      await ref
          .read(shiftsRepositoryProvider)
          .closeShift(
            shiftId: shiftId,
            endOdometerKm: endOdometerKm,
            endedAt: endedAt,
            grossEarningsMinor: grossEarningsMinor,
            cashEarningsMinor: cashEarningsMinor,
            digitalEarningsMinor: digitalEarningsMinor,
            tipsMinor: tipsMinor,
            tripsCount: tripsCount,
            platform: platform,
            notes: notes,
          );
    });
  }

  Future<bool> logCompletedShift({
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
  }) {
    return _runMutation(() async {
      await ref
          .read(shiftsRepositoryProvider)
          .logCompletedShift(
            vehicleId: vehicleId,
            startedAt: startedAt,
            endedAt: endedAt,
            startOdometerKm: startOdometerKm,
            endOdometerKm: endOdometerKm,
            grossEarningsMinor: grossEarningsMinor,
            cashEarningsMinor: cashEarningsMinor,
            digitalEarningsMinor: digitalEarningsMinor,
            tipsMinor: tipsMinor,
            tripsCount: tripsCount,
            platform: platform,
            notes: notes,
          );
    });
  }

  Future<bool> updateShift(Shift shift) {
    return _runMutation(() async {
      await ref.read(shiftsRepositoryProvider).updateShift(shift);
    });
  }

  Future<bool> deleteShift(String id) {
    return _runMutation(() async {
      await ref.read(shiftsRepositoryProvider).deleteShift(id);
    });
  }

  Future<bool> _runMutation(Future<void> Function() action) async {
    state = const AsyncLoading<void>();
    final result = await AsyncValue.guard<void>(action);
    if (ref.mounted) {
      state = result;
    }
    return !result.hasError;
  }
}

final AsyncNotifierProvider<ShiftsController, void> shiftsControllerProvider =
    AsyncNotifierProvider<ShiftsController, void>(ShiftsController.new);
