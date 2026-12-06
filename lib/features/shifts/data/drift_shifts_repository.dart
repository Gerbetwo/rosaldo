import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_helpers.dart';
import '../domain/shift.dart';
import '../domain/shifts_repository.dart';
import 'shift_mapper.dart';

/// Drift-backed implementation of [ShiftsRepository].
class DriftShiftsRepository implements ShiftsRepository {
  DriftShiftsRepository(this._db, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  @override
  Stream<List<Shift>> watchShifts({String? vehicleId}) {
    final query = _db.select(_db.shifts)
      ..orderBy(<OrderingTerm Function($ShiftsTable)>[
        (t) => OrderingTerm.desc(t.startedAt),
      ]);
    if (vehicleId != null) {
      query.where((t) => t.vehicleId.equals(vehicleId));
    }
    return query.watch().map(
      (List<ShiftRow> rows) => rows.map(ShiftMapper.toDomain).toList(),
    );
  }

  @override
  Stream<Shift?> watchActiveShift({String? vehicleId}) {
    final query = _db.select(_db.shifts)
      ..where((t) {
        final isOpen = t.status.equals(ShiftStatus.open.sqlValue);
        return vehicleId == null
            ? isOpen
            : (isOpen & t.vehicleId.equals(vehicleId));
      })
      ..orderBy(<OrderingTerm Function($ShiftsTable)>[
        (t) => OrderingTerm.desc(t.startedAt),
      ])
      ..limit(1);

    return query.watchSingleOrNull().map(
      (ShiftRow? row) => row == null ? null : ShiftMapper.toDomain(row),
    );
  }

  @override
  Future<Shift?> getActiveShift({String? vehicleId}) async {
    final query = _db.select(_db.shifts)
      ..where((t) {
        final isOpen = t.status.equals(ShiftStatus.open.sqlValue);
        return vehicleId == null
            ? isOpen
            : (isOpen & t.vehicleId.equals(vehicleId));
      })
      ..orderBy(<OrderingTerm Function($ShiftsTable)>[
        (t) => OrderingTerm.desc(t.startedAt),
      ])
      ..limit(1);
    final row = await query.getSingleOrNull();
    return row == null ? null : ShiftMapper.toDomain(row);
  }

  @override
  Future<Shift> startShift({
    required String vehicleId,
    required int startOdometerKm,
    DateTime? startedAt,
    String platform = 'InDrive',
    String? notes,
  }) async {
    if (startOdometerKm < 0) {
      throw ArgumentError.value(
        startOdometerKm,
        'startOdometerKm',
        'Starting odometer cannot be negative',
      );
    }

    return _db.transaction(() async {
      final existingOpen = await getActiveShift(vehicleId: vehicleId);
      if (existingOpen != null) {
        throw StateError('An active shift is already open for this vehicle.');
      }

      final now = DateTime.now();
      final shift = Shift(
        id: _uuid.v4(),
        vehicleId: vehicleId,
        status: ShiftStatus.open,
        startedAt: startedAt ?? now,
        startOdometerKm: startOdometerKm,
        grossEarningsMinor: 0,
        cashEarningsMinor: 0,
        digitalEarningsMinor: 0,
        tipsMinor: 0,
        platform: _normalizePlatform(platform),
        notes: _normalizeNotes(notes),
        createdAt: now,
        updatedAt: now,
      );

      await _db.into(_db.shifts).insert(ShiftMapper.toCompanion(shift));
      await _db.advanceVehicleOdometerIfHigher(
        vehicleId: vehicleId,
        odometerKm: startOdometerKm,
        timestamp: now,
      );
      return shift;
    });
  }

  @override
  Future<Shift> updateOpenShiftOdometer({
    required String shiftId,
    required int startOdometerKm,
  }) async {
    if (startOdometerKm < 0) {
      throw ArgumentError.value(
        startOdometerKm,
        'startOdometerKm',
        'Odometer cannot be negative',
      );
    }

    return _db.transaction(() async {
      final row = await (_db.select(
        _db.shifts,
      )..where((t) => t.id.equals(shiftId))).getSingleOrNull();
      if (row == null) {
        throw StateError('Shift not found.');
      }

      final existing = ShiftMapper.toDomain(row);
      if (!existing.isOpen) {
        throw StateError('Cannot modify open odometer of a closed shift.');
      }

      final now = DateTime.now();
      final updated = existing.copyWith(
        startOdometerKm: startOdometerKm,
        updatedAt: now,
      );
      await _db.update(_db.shifts).replace(ShiftMapper.toCompanion(updated));
      await _db.advanceVehicleOdometerIfHigher(
        vehicleId: existing.vehicleId,
        odometerKm: startOdometerKm,
        timestamp: now,
      );
      return updated;
    });
  }

  @override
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
  }) async {
    _validateMonetaryFields(
      grossEarningsMinor: grossEarningsMinor,
      cashEarningsMinor: cashEarningsMinor,
      digitalEarningsMinor: digitalEarningsMinor,
      tipsMinor: tipsMinor,
      tripsCount: tripsCount,
    );

    return _db.transaction(() async {
      final row = await (_db.select(
        _db.shifts,
      )..where((t) => t.id.equals(shiftId))).getSingleOrNull();
      if (row == null) {
        throw StateError('Shift not found.');
      }

      final existing = ShiftMapper.toDomain(row);
      if (!existing.isOpen) {
        throw StateError('Shift is already closed.');
      }
      if (endOdometerKm < existing.startOdometerKm) {
        throw ArgumentError.value(
          endOdometerKm,
          'endOdometerKm',
          'Closing odometer ($endOdometerKm) cannot be less than starting odometer (${existing.startOdometerKm}).',
        );
      }

      final now = DateTime.now();
      final resolvedEnd = endedAt ?? now;
      if (resolvedEnd.isBefore(existing.startedAt)) {
        throw ArgumentError.value(
          resolvedEnd,
          'endedAt',
          'End time cannot be earlier than start time.',
        );
      }

      final updated = existing.copyWith(
        status: ShiftStatus.closed,
        endedAt: () => resolvedEnd,
        endOdometerKm: () => endOdometerKm,
        grossEarningsMinor: grossEarningsMinor,
        cashEarningsMinor: cashEarningsMinor,
        digitalEarningsMinor: digitalEarningsMinor,
        tipsMinor: tipsMinor,
        tripsCount: () => tripsCount,
        platform: platform != null ? _normalizePlatform(platform) : null,
        notes: () => notes != null ? _normalizeNotes(notes) : existing.notes,
        updatedAt: now,
      );

      await _db.update(_db.shifts).replace(ShiftMapper.toCompanion(updated));
      await _db.advanceVehicleOdometerIfHigher(
        vehicleId: existing.vehicleId,
        odometerKm: endOdometerKm,
        timestamp: now,
      );
      return updated;
    });
  }

  @override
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
  }) async {
    if (startOdometerKm < 0) {
      throw ArgumentError.value(
        startOdometerKm,
        'startOdometerKm',
        'Starting odometer cannot be negative',
      );
    }
    if (endOdometerKm < startOdometerKm) {
      throw ArgumentError.value(
        endOdometerKm,
        'endOdometerKm',
        'Closing odometer cannot be less than starting odometer.',
      );
    }
    if (endedAt.isBefore(startedAt)) {
      throw ArgumentError.value(
        endedAt,
        'endedAt',
        'End time cannot be earlier than start time.',
      );
    }
    _validateMonetaryFields(
      grossEarningsMinor: grossEarningsMinor,
      cashEarningsMinor: cashEarningsMinor,
      digitalEarningsMinor: digitalEarningsMinor,
      tipsMinor: tipsMinor,
      tripsCount: tripsCount,
    );

    return _db.transaction(() async {
      final now = DateTime.now();
      final shift = Shift(
        id: _uuid.v4(),
        vehicleId: vehicleId,
        status: ShiftStatus.closed,
        startedAt: startedAt,
        endedAt: endedAt,
        startOdometerKm: startOdometerKm,
        endOdometerKm: endOdometerKm,
        grossEarningsMinor: grossEarningsMinor,
        cashEarningsMinor: cashEarningsMinor,
        digitalEarningsMinor: digitalEarningsMinor,
        tipsMinor: tipsMinor,
        tripsCount: tripsCount,
        platform: _normalizePlatform(platform),
        notes: _normalizeNotes(notes),
        createdAt: now,
        updatedAt: now,
      );

      await _db.into(_db.shifts).insert(ShiftMapper.toCompanion(shift));
      await _db.advanceVehicleOdometerIfHigher(
        vehicleId: vehicleId,
        odometerKm: endOdometerKm,
        timestamp: now,
      );
      return shift;
    });
  }

  @override
  Future<Shift> updateShift(Shift shift) async {
    if (shift.startOdometerKm < 0) {
      throw ArgumentError.value(
        shift.startOdometerKm,
        'startOdometerKm',
        'Starting odometer cannot be negative',
      );
    }
    if (shift.endOdometerKm != null &&
        shift.endOdometerKm! < shift.startOdometerKm) {
      throw ArgumentError.value(
        shift.endOdometerKm,
        'endOdometerKm',
        'Closing odometer cannot be less than starting odometer.',
      );
    }
    if (shift.endedAt != null && shift.endedAt!.isBefore(shift.startedAt)) {
      throw ArgumentError.value(
        shift.endedAt,
        'endedAt',
        'End time cannot be earlier than start time.',
      );
    }
    _validateMonetaryFields(
      grossEarningsMinor: shift.grossEarningsMinor,
      cashEarningsMinor: shift.cashEarningsMinor,
      digitalEarningsMinor: shift.digitalEarningsMinor,
      tipsMinor: shift.tipsMinor,
      tripsCount: shift.tripsCount,
    );

    return _db.transaction(() async {
      final now = DateTime.now();
      final normalized = shift.copyWith(
        platform: _normalizePlatform(shift.platform),
        notes: () => _normalizeNotes(shift.notes),
        updatedAt: now,
      );
      await _db.update(_db.shifts).replace(ShiftMapper.toCompanion(normalized));
      final targetOdo = normalized.endOdometerKm ?? normalized.startOdometerKm;
      await _db.advanceVehicleOdometerIfHigher(
        vehicleId: normalized.vehicleId,
        odometerKm: targetOdo,
        timestamp: now,
      );
      return normalized;
    });
  }

  @override
  Future<void> deleteShift(String id) async {
    await (_db.delete(_db.shifts)..where((t) => t.id.equals(id))).go();
  }

  static void _validateMonetaryFields({
    required int grossEarningsMinor,
    required int cashEarningsMinor,
    required int digitalEarningsMinor,
    required int tipsMinor,
    int? tripsCount,
  }) {
    if (grossEarningsMinor < 0) {
      throw ArgumentError.value(
        grossEarningsMinor,
        'grossEarningsMinor',
        'Gross earnings cannot be negative',
      );
    }
    if (cashEarningsMinor < 0) {
      throw ArgumentError.value(
        cashEarningsMinor,
        'cashEarningsMinor',
        'Cash earnings cannot be negative',
      );
    }
    if (digitalEarningsMinor < 0) {
      throw ArgumentError.value(
        digitalEarningsMinor,
        'digitalEarningsMinor',
        'Digital earnings cannot be negative',
      );
    }
    if (tipsMinor < 0) {
      throw ArgumentError.value(
        tipsMinor,
        'tipsMinor',
        'Tips cannot be negative',
      );
    }
    if (tripsCount != null && tripsCount < 0) {
      throw ArgumentError.value(
        tripsCount,
        'tripsCount',
        'Trip count cannot be negative',
      );
    }
  }

  static String _normalizePlatform(String platform) {
    final trimmed = platform.trim();
    return trimmed.isEmpty ? 'InDrive' : trimmed;
  }

  static String? _normalizeNotes(String? notes) {
    final trimmed = notes?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
