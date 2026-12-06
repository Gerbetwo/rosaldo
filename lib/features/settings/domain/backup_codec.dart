import 'dart:convert';

import '../../expenses/domain/expense.dart';
import '../../shifts/domain/shift.dart';
import 'vehicle_profile.dart';

/// Machine-readable validation error codes thrown by [BackupCodec.decode].
enum BackupValidationErrorCode {
  invalidJson,
  unsupportedFormatVersion,
  wrongAppId,
  missingField,
  invalidFieldType,
  emptyVehicleProfiles,
  negativeAmount,
  nonPositiveExpenseAmount,
  invalidOdometer,
  invalidTimestamp,
  brokenForeignKey,
  duplicateId,
}

/// Typed exception thrown when a JSON backup fails structural or referential validation.
class BackupFormatException implements Exception {
  const BackupFormatException(this.code, [this.detail]);

  final BackupValidationErrorCode code;
  final String? detail;

  @override
  String toString() => detail == null
      ? 'BackupFormatException(${code.name})'
      : 'BackupFormatException(${code.name}: $detail)';
}

/// Immutable snapshot of all offline financial ledger entities for JSON backup/restore.
class BackupBundle {
  const BackupBundle({
    required this.formatVersion,
    required this.appId,
    required this.exportedAt,
    required this.vehicleProfiles,
    required this.shifts,
    required this.expenses,
  });

  final int formatVersion;
  final String appId;
  final DateTime exportedAt;
  final List<VehicleProfile> vehicleProfiles;
  final List<Shift> shifts;
  final List<Expense> expenses;

  /// Concise summary label of the primary vehicle inside this backup.
  String get primaryVehicleLabel {
    if (vehicleProfiles.isEmpty) {
      return '';
    }
    final primary = vehicleProfiles.first;
    final plate = primary.plate;
    return (plate != null && plate.trim().isNotEmpty)
        ? '${primary.name} ($plate)'
        : primary.name;
  }
}

/// Pure-Dart versioned JSON serializer and validator preserving integer minor units
/// and referential integrity across vehicle profiles, shifts, and expenses.
abstract final class BackupCodec {
  static const int currentFormatVersion = 1;
  static const String expectedAppId = 'com.rodasaldo.app';

  /// Encodes a [BackupBundle] to formatted UTF-8 JSON.
  static String encode(BackupBundle bundle) {
    final payload = <String, Object?>{
      'formatVersion': bundle.formatVersion,
      'appId': bundle.appId,
      'exportedAt': bundle.exportedAt.toUtc().toIso8601String(),
      'vehicleProfiles': bundle.vehicleProfiles.map(_encodeProfile).toList(),
      'shifts': bundle.shifts.map(_encodeShift).toList(),
      'expenses': bundle.expenses.map(_encodeExpense).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Parses and validates [rawJson], throwing [BackupFormatException] on any
  /// schema, precision, constraint, or foreign-key error before DB mutation.
  static BackupBundle decode(String rawJson) {
    final Object? decoded;
    try {
      decoded = jsonDecode(rawJson);
    } on FormatException catch (error) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidJson,
        error.message,
      );
    }

    if (decoded is! Map<String, Object?>) {
      throw const BackupFormatException(
        BackupValidationErrorCode.invalidJson,
        'Root JSON value must be an object',
      );
    }

    final rawVersion = decoded['formatVersion'];
    if (rawVersion == null) {
      throw const BackupFormatException(
        BackupValidationErrorCode.missingField,
        'formatVersion',
      );
    }
    if (rawVersion is! int) {
      throw const BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        'formatVersion must be an integer',
      );
    }
    if (rawVersion != currentFormatVersion) {
      throw BackupFormatException(
        BackupValidationErrorCode.unsupportedFormatVersion,
        'Unsupported version $rawVersion',
      );
    }

    if (!decoded.containsKey('appId') || decoded['appId'] == null) {
      throw const BackupFormatException(
        BackupValidationErrorCode.missingField,
        'appId',
      );
    }
    final rawAppId = decoded['appId'];
    if (rawAppId is! String) {
      throw const BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        'appId must be a string',
      );
    }
    if (rawAppId != expectedAppId) {
      throw BackupFormatException(
        BackupValidationErrorCode.wrongAppId,
        rawAppId,
      );
    }

    final exportedAt = _requireDateTime(decoded, 'exportedAt');
    final rawProfiles = _requireList(decoded, 'vehicleProfiles');
    final rawShifts = _requireList(decoded, 'shifts');
    final rawExpenses = _requireList(decoded, 'expenses');

    if (rawProfiles.isEmpty) {
      throw const BackupFormatException(
        BackupValidationErrorCode.emptyVehicleProfiles,
      );
    }

    final profiles = <VehicleProfile>[];
    final profileIds = <String>{};
    for (final item in rawProfiles) {
      final profile = _decodeProfile(item);
      if (!profileIds.add(profile.id)) {
        throw BackupFormatException(
          BackupValidationErrorCode.duplicateId,
          'vehicleProfiles:${profile.id}',
        );
      }
      profiles.add(profile);
    }

    final shifts = <Shift>[];
    final shiftsById = <String, Shift>{};
    for (final item in rawShifts) {
      final shift = _decodeShift(item, validVehicleIds: profileIds);
      if (shiftsById.containsKey(shift.id)) {
        throw BackupFormatException(
          BackupValidationErrorCode.duplicateId,
          'shifts:${shift.id}',
        );
      }
      shiftsById[shift.id] = shift;
      shifts.add(shift);
    }

    final expenses = <Expense>[];
    final expenseIds = <String>{};
    for (final item in rawExpenses) {
      final expense = _decodeExpense(
        item,
        validVehicleIds: profileIds,
        shiftsById: shiftsById,
      );
      if (!expenseIds.add(expense.id)) {
        throw BackupFormatException(
          BackupValidationErrorCode.duplicateId,
          'expenses:${expense.id}',
        );
      }
      expenses.add(expense);
    }

    return BackupBundle(
      formatVersion: currentFormatVersion,
      appId: expectedAppId,
      exportedAt: exportedAt,
      vehicleProfiles: profiles,
      shifts: shifts,
      expenses: expenses,
    );
  }

  static Map<String, Object?> _encodeProfile(VehicleProfile profile) {
    return <String, Object?>{
      'id': profile.id,
      'name': profile.name,
      'plate': profile.plate,
      'driverName': profile.driverName,
      'ownerName': profile.ownerName,
      'currencyCode': profile.currencyCode,
      'currencySymbol': profile.currencySymbol,
      'fuelUnit': profile.fuelUnit.sqlValue,
      'splitMode': profile.splitMode.sqlValue,
      'ownerShareBps': profile.ownerShareBps,
      'fixedDailyQuotaMinor': profile.fixedDailyQuotaMinor,
      'currentOdometerKm': profile.currentOdometerKm,
      'createdAt': profile.createdAt.toUtc().toIso8601String(),
      'updatedAt': profile.updatedAt.toUtc().toIso8601String(),
    };
  }

  static Map<String, Object?> _encodeShift(Shift shift) {
    return <String, Object?>{
      'id': shift.id,
      'vehicleId': shift.vehicleId,
      'status': shift.status.sqlValue,
      'startedAt': shift.startedAt.toUtc().toIso8601String(),
      'endedAt': shift.endedAt?.toUtc().toIso8601String(),
      'startOdometerKm': shift.startOdometerKm,
      'endOdometerKm': shift.endOdometerKm,
      'grossEarningsMinor': shift.grossEarningsMinor,
      'cashEarningsMinor': shift.cashEarningsMinor,
      'digitalEarningsMinor': shift.digitalEarningsMinor,
      'tipsMinor': shift.tipsMinor,
      'tripsCount': shift.tripsCount,
      'platform': shift.platform,
      'notes': shift.notes,
      'createdAt': shift.createdAt.toUtc().toIso8601String(),
      'updatedAt': shift.updatedAt.toUtc().toIso8601String(),
    };
  }

  static Map<String, Object?> _encodeExpense(Expense expense) {
    return <String, Object?>{
      'id': expense.id,
      'vehicleId': expense.vehicleId,
      'shiftId': expense.shiftId,
      'category': expense.category.sqlValue,
      'amountMinor': expense.amountMinor,
      'occurredAt': expense.occurredAt.toUtc().toIso8601String(),
      'odometerKm': expense.odometerKm,
      'fuelQuantityMilliUnits': expense.fuelQuantityMilliUnits,
      'fuelUnitPriceMinor': expense.fuelUnitPriceMinor,
      'isFullTank': expense.isFullTank,
      'paidBy': expense.paidBy.sqlValue,
      'stationOrVendor': expense.stationOrVendor,
      'notes': expense.notes,
      'createdAt': expense.createdAt.toUtc().toIso8601String(),
      'updatedAt': expense.updatedAt.toUtc().toIso8601String(),
    };
  }

  static VehicleProfile _decodeProfile(Object? raw) {
    final map = _requireObject(raw, 'vehicleProfiles[]');
    final id = _requireNonEmptyString(map, 'id');
    final name = _requireNonEmptyString(map, 'name');
    final plate = _optionalString(map, 'plate');
    final driverName = _requireNonEmptyString(map, 'driverName');
    final ownerName = _requireNonEmptyString(map, 'ownerName');
    final currencyCode = _requireNonEmptyString(map, 'currencyCode');
    final currencySymbol = _requireNonEmptyString(map, 'currencySymbol');

    final fuelUnit = _parseEnum(
      _requireNonEmptyString(map, 'fuelUnit'),
      FuelUnit.fromSql,
      'fuelUnit',
    );
    final splitMode = _parseEnum(
      _requireNonEmptyString(map, 'splitMode'),
      SplitMode.fromSql,
      'splitMode',
    );
    final ownerShareBps = _requireInt(map, 'ownerShareBps');
    if (ownerShareBps < 0 || ownerShareBps > 10000) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        'ownerShareBps out of range: $ownerShareBps',
      );
    }
    final fixedDailyQuotaMinor = _requireNonNegativeInt(
      map,
      'fixedDailyQuotaMinor',
      isMoney: true,
    );
    final currentOdometerKm = _requireNonNegativeInt(
      map,
      'currentOdometerKm',
      isOdometer: true,
    );

    return VehicleProfile(
      id: id,
      name: name,
      plate: plate,
      driverName: driverName,
      ownerName: ownerName,
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      fuelUnit: fuelUnit,
      splitMode: splitMode,
      ownerShareBps: ownerShareBps,
      fixedDailyQuotaMinor: fixedDailyQuotaMinor,
      currentOdometerKm: currentOdometerKm,
      createdAt: _requireDateTime(map, 'createdAt'),
      updatedAt: _requireDateTime(map, 'updatedAt'),
    );
  }

  static Shift _decodeShift(
    Object? raw, {
    required Set<String> validVehicleIds,
  }) {
    final map = _requireObject(raw, 'shifts[]');
    final id = _requireNonEmptyString(map, 'id');
    final vehicleId = _requireNonEmptyString(map, 'vehicleId');
    if (!validVehicleIds.contains(vehicleId)) {
      throw BackupFormatException(
        BackupValidationErrorCode.brokenForeignKey,
        'shift:$id -> vehicle:$vehicleId',
      );
    }

    final status = _parseEnum(
      _requireNonEmptyString(map, 'status'),
      ShiftStatus.fromSql,
      'status',
    );
    final startedAt = _requireDateTime(map, 'startedAt');
    final endedAt = _optionalDateTime(map, 'endedAt');
    final startOdometerKm = _requireNonNegativeInt(
      map,
      'startOdometerKm',
      isOdometer: true,
    );
    final endOdometerKm = _optionalInt(map, 'endOdometerKm');
    if (endOdometerKm != null && endOdometerKm < startOdometerKm) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidOdometer,
        'endOdometerKm ($endOdometerKm) < startOdometerKm ($startOdometerKm)',
      );
    }
    if (endedAt != null && endedAt.isBefore(startedAt)) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidTimestamp,
        'shift:$id endedAt before startedAt',
      );
    }
    if (status == ShiftStatus.closed &&
        (endOdometerKm == null || endedAt == null)) {
      throw BackupFormatException(
        BackupValidationErrorCode.missingField,
        'closed shift:$id missing endedAt or endOdometerKm',
      );
    }

    final grossEarningsMinor = _requireNonNegativeInt(
      map,
      'grossEarningsMinor',
      isMoney: true,
    );
    final cashEarningsMinor = _requireNonNegativeInt(
      map,
      'cashEarningsMinor',
      isMoney: true,
    );
    final digitalEarningsMinor = _requireNonNegativeInt(
      map,
      'digitalEarningsMinor',
      isMoney: true,
    );
    final tipsMinor = _requireNonNegativeInt(map, 'tipsMinor', isMoney: true);
    final tripsCount = _optionalInt(map, 'tripsCount');
    if (tripsCount != null && tripsCount < 0) {
      throw BackupFormatException(
        BackupValidationErrorCode.negativeAmount,
        'tripsCount: $tripsCount',
      );
    }

    return Shift(
      id: id,
      vehicleId: vehicleId,
      status: status,
      startedAt: startedAt,
      endedAt: endedAt,
      startOdometerKm: startOdometerKm,
      endOdometerKm: endOdometerKm,
      grossEarningsMinor: grossEarningsMinor,
      cashEarningsMinor: cashEarningsMinor,
      digitalEarningsMinor: digitalEarningsMinor,
      tipsMinor: tipsMinor,
      tripsCount: tripsCount,
      platform: _requireNonEmptyString(map, 'platform'),
      notes: _optionalString(map, 'notes'),
      createdAt: _requireDateTime(map, 'createdAt'),
      updatedAt: _requireDateTime(map, 'updatedAt'),
    );
  }

  static Expense _decodeExpense(
    Object? raw, {
    required Set<String> validVehicleIds,
    required Map<String, Shift> shiftsById,
  }) {
    final map = _requireObject(raw, 'expenses[]');
    final id = _requireNonEmptyString(map, 'id');
    final vehicleId = _requireNonEmptyString(map, 'vehicleId');
    if (!validVehicleIds.contains(vehicleId)) {
      throw BackupFormatException(
        BackupValidationErrorCode.brokenForeignKey,
        'expense:$id -> vehicle:$vehicleId',
      );
    }

    final shiftId = _optionalString(map, 'shiftId');
    if (shiftId != null) {
      final linkedShift = shiftsById[shiftId];
      if (linkedShift == null || linkedShift.vehicleId != vehicleId) {
        throw BackupFormatException(
          BackupValidationErrorCode.brokenForeignKey,
          'expense:$id -> shift:$shiftId',
        );
      }
    }

    final category = _parseEnum(
      _requireNonEmptyString(map, 'category'),
      ExpenseCategory.fromSql,
      'category',
    );
    final paidBy = _parseEnum(
      _requireNonEmptyString(map, 'paidBy'),
      ExpensePaidBy.fromSql,
      'paidBy',
    );

    final amountMinor = _requireInt(map, 'amountMinor');
    if (amountMinor <= 0) {
      throw BackupFormatException(
        BackupValidationErrorCode.nonPositiveExpenseAmount,
        'amountMinor: $amountMinor',
      );
    }

    final odometerKm = _optionalInt(map, 'odometerKm');
    if (odometerKm != null && odometerKm < 0) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidOdometer,
        'odometerKm: $odometerKm',
      );
    }

    final fuelQuantityMilliUnits = _optionalInt(map, 'fuelQuantityMilliUnits');
    if (fuelQuantityMilliUnits != null && fuelQuantityMilliUnits <= 0) {
      throw BackupFormatException(
        BackupValidationErrorCode.nonPositiveExpenseAmount,
        'fuelQuantityMilliUnits: $fuelQuantityMilliUnits',
      );
    }

    final fuelUnitPriceMinor = _optionalInt(map, 'fuelUnitPriceMinor');
    if (fuelUnitPriceMinor != null && fuelUnitPriceMinor <= 0) {
      throw BackupFormatException(
        BackupValidationErrorCode.nonPositiveExpenseAmount,
        'fuelUnitPriceMinor: $fuelUnitPriceMinor',
      );
    }

    return Expense(
      id: id,
      vehicleId: vehicleId,
      shiftId: shiftId,
      category: category,
      amountMinor: amountMinor,
      occurredAt: _requireDateTime(map, 'occurredAt'),
      odometerKm: odometerKm,
      fuelQuantityMilliUnits: fuelQuantityMilliUnits,
      fuelUnitPriceMinor: fuelUnitPriceMinor,
      isFullTank: _requireBool(map, 'isFullTank'),
      paidBy: paidBy,
      stationOrVendor: _optionalString(map, 'stationOrVendor'),
      notes: _optionalString(map, 'notes'),
      createdAt: _requireDateTime(map, 'createdAt'),
      updatedAt: _requireDateTime(map, 'updatedAt'),
    );
  }

  static Map<String, Object?> _requireObject(Object? raw, String field) {
    if (raw is! Map<String, Object?>) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$field must be an object',
      );
    }
    return raw;
  }

  static List<Object?> _requireList(Map<String, Object?> map, String key) {
    if (!map.containsKey(key) || map[key] == null) {
      throw BackupFormatException(BackupValidationErrorCode.missingField, key);
    }
    final value = map[key];
    if (value is! List<Object?>) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$key must be an array',
      );
    }
    return value;
  }

  static String _requireNonEmptyString(Map<String, Object?> map, String key) {
    if (!map.containsKey(key) || map[key] == null) {
      throw BackupFormatException(BackupValidationErrorCode.missingField, key);
    }
    final value = map[key];
    if (value is! String) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$key must be a string',
      );
    }
    if (value.trim().isEmpty) {
      throw BackupFormatException(BackupValidationErrorCode.missingField, key);
    }
    return value;
  }

  static String? _optionalString(Map<String, Object?> map, String key) {
    final value = map[key];
    if (value == null) {
      return null;
    }
    if (value is! String) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$key must be a string or null',
      );
    }
    return value;
  }

  static int _requireInt(Map<String, Object?> map, String key) {
    if (!map.containsKey(key) || map[key] == null) {
      throw BackupFormatException(BackupValidationErrorCode.missingField, key);
    }
    final value = map[key];
    if (value is! int) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$key must be an integer',
      );
    }
    return value;
  }

  static int _requireNonNegativeInt(
    Map<String, Object?> map,
    String key, {
    bool isMoney = false,
    bool isOdometer = false,
  }) {
    final value = _requireInt(map, key);
    if (value < 0) {
      throw BackupFormatException(
        isOdometer
            ? BackupValidationErrorCode.invalidOdometer
            : (isMoney
                  ? BackupValidationErrorCode.negativeAmount
                  : BackupValidationErrorCode.invalidFieldType),
        '$key: $value',
      );
    }
    return value;
  }

  static int? _optionalInt(Map<String, Object?> map, String key) {
    final value = map[key];
    if (value == null) {
      return null;
    }
    if (value is! int) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$key must be an integer or null',
      );
    }
    return value;
  }

  static bool _requireBool(Map<String, Object?> map, String key) {
    if (!map.containsKey(key) || map[key] == null) {
      throw BackupFormatException(BackupValidationErrorCode.missingField, key);
    }
    final value = map[key];
    if (value is! bool) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$key must be a boolean',
      );
    }
    return value;
  }

  static DateTime _requireDateTime(Map<String, Object?> map, String key) {
    final raw = _requireNonEmptyString(map, key);
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidTimestamp,
        '$key: $raw',
      );
    }
    return parsed.toLocal();
  }

  static DateTime? _optionalDateTime(Map<String, Object?> map, String key) {
    final raw = _optionalString(map, key);
    if (raw == null) {
      return null;
    }
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidTimestamp,
        '$key: $raw',
      );
    }
    return parsed.toLocal();
  }

  static T _parseEnum<T>(String raw, T Function(String) parser, String field) {
    try {
      return parser(raw);
    } on ArgumentError {
      throw BackupFormatException(
        BackupValidationErrorCode.invalidFieldType,
        '$field: $raw',
      );
    }
  }
}
