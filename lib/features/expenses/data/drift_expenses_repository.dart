import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_helpers.dart';
import '../domain/expense.dart';
import '../domain/expenses_repository.dart';
import '../domain/fuel_math.dart';
import 'expense_mapper.dart';

/// Drift-backed implementation of [ExpensesRepository].
class DriftExpensesRepository implements ExpensesRepository {
  DriftExpensesRepository(this._db, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  @override
  Stream<List<Expense>> watchExpenses({String? vehicleId}) {
    final query = _db.select(_db.expenses)
      ..orderBy(<OrderingTerm Function($ExpensesTable)>[
        (t) => OrderingTerm.desc(t.occurredAt),
      ]);
    if (vehicleId != null) {
      query.where((t) => t.vehicleId.equals(vehicleId));
    }
    return query.watch().map(
      (List<ExpenseRow> rows) => rows.map(ExpenseMapper.toDomain).toList(),
    );
  }

  @override
  Future<Expense> addFuelExpense({
    required String vehicleId,
    String? shiftId,
    int? amountMinor,
    DateTime? occurredAt,
    int? odometerKm,
    int? fuelQuantityMilliUnits,
    int? fuelUnitPriceMinor,
    bool isFullTank = false,
    ExpensePaidBy paidBy = ExpensePaidBy.carCash,
    String? stationOrVendor,
    String? notes,
  }) {
    var resolvedAmount = amountMinor;
    var resolvedQuantity = fuelQuantityMilliUnits;
    var resolvedUnitPrice = fuelUnitPriceMinor;

    if (resolvedAmount == null &&
        resolvedQuantity != null &&
        resolvedUnitPrice != null) {
      resolvedAmount = FuelMath.computeTotalCostMinor(
        quantityMilliUnits: resolvedQuantity,
        unitPriceMinor: resolvedUnitPrice,
      );
    } else if (resolvedQuantity == null &&
        resolvedAmount != null &&
        resolvedUnitPrice != null) {
      resolvedQuantity = FuelMath.computeQuantityMilliUnits(
        totalCostMinor: resolvedAmount,
        unitPriceMinor: resolvedUnitPrice,
      );
    } else if (resolvedUnitPrice == null &&
        resolvedAmount != null &&
        resolvedQuantity != null) {
      resolvedUnitPrice = FuelMath.computeUnitPriceMinor(
        totalCostMinor: resolvedAmount,
        quantityMilliUnits: resolvedQuantity,
      );
    }

    if (resolvedAmount == null || resolvedAmount <= 0) {
      throw ArgumentError.value(
        amountMinor,
        'amountMinor',
        'Total fuel cost must be greater than zero.',
      );
    }

    return addExpense(
      vehicleId: vehicleId,
      shiftId: shiftId,
      category: ExpenseCategory.fuel,
      amountMinor: resolvedAmount,
      occurredAt: occurredAt,
      odometerKm: odometerKm,
      fuelQuantityMilliUnits: resolvedQuantity,
      fuelUnitPriceMinor: resolvedUnitPrice,
      isFullTank: isFullTank,
      paidBy: paidBy,
      stationOrVendor: stationOrVendor,
      notes: notes,
    );
  }

  @override
  Future<Expense> addExpense({
    required String vehicleId,
    String? shiftId,
    required ExpenseCategory category,
    required int amountMinor,
    DateTime? occurredAt,
    int? odometerKm,
    int? fuelQuantityMilliUnits,
    int? fuelUnitPriceMinor,
    bool isFullTank = false,
    ExpensePaidBy paidBy = ExpensePaidBy.carCash,
    String? stationOrVendor,
    String? notes,
  }) async {
    _validateExpenseFields(
      amountMinor: amountMinor,
      odometerKm: odometerKm,
      fuelQuantityMilliUnits: fuelQuantityMilliUnits,
      fuelUnitPriceMinor: fuelUnitPriceMinor,
    );

    return _db.transaction(() async {
      final now = DateTime.now();
      final resolvedShiftId = shiftId ?? await _db.findOpenShiftId(vehicleId);

      final expense = Expense(
        id: _uuid.v4(),
        vehicleId: vehicleId,
        shiftId: resolvedShiftId,
        category: category,
        amountMinor: amountMinor,
        occurredAt: occurredAt ?? now,
        odometerKm: odometerKm,
        fuelQuantityMilliUnits: fuelQuantityMilliUnits,
        fuelUnitPriceMinor: fuelUnitPriceMinor,
        isFullTank: isFullTank,
        paidBy: paidBy,
        stationOrVendor: _normalizeOptionalText(stationOrVendor),
        notes: _normalizeOptionalText(notes),
        createdAt: now,
        updatedAt: now,
      );

      await _db.into(_db.expenses).insert(ExpenseMapper.toCompanion(expense));
      if (odometerKm != null) {
        await _db.advanceVehicleOdometerIfHigher(
          vehicleId: vehicleId,
          odometerKm: odometerKm,
          timestamp: now,
        );
      }
      return expense;
    });
  }

  @override
  Future<Expense> updateExpense(Expense expense) async {
    _validateExpenseFields(
      amountMinor: expense.amountMinor,
      odometerKm: expense.odometerKm,
      fuelQuantityMilliUnits: expense.fuelQuantityMilliUnits,
      fuelUnitPriceMinor: expense.fuelUnitPriceMinor,
    );

    return _db.transaction(() async {
      final now = DateTime.now();
      final normalized = expense.copyWith(
        stationOrVendor: () => _normalizeOptionalText(expense.stationOrVendor),
        notes: () => _normalizeOptionalText(expense.notes),
        updatedAt: now,
      );
      await _db
          .update(_db.expenses)
          .replace(ExpenseMapper.toCompanion(normalized));
      if (normalized.odometerKm != null) {
        await _db.advanceVehicleOdometerIfHigher(
          vehicleId: normalized.vehicleId,
          odometerKm: normalized.odometerKm!,
          timestamp: now,
        );
      }
      return normalized;
    });
  }

  @override
  Future<void> deleteExpense(String id) async {
    await (_db.delete(_db.expenses)..where((t) => t.id.equals(id))).go();
  }

  static void _validateExpenseFields({
    required int amountMinor,
    int? odometerKm,
    int? fuelQuantityMilliUnits,
    int? fuelUnitPriceMinor,
  }) {
    if (amountMinor <= 0) {
      throw ArgumentError.value(
        amountMinor,
        'amountMinor',
        'Amount must be greater than zero.',
      );
    }
    if (odometerKm != null && odometerKm < 0) {
      throw ArgumentError.value(
        odometerKm,
        'odometerKm',
        'Odometer cannot be negative.',
      );
    }
    if (fuelQuantityMilliUnits != null && fuelQuantityMilliUnits <= 0) {
      throw ArgumentError.value(
        fuelQuantityMilliUnits,
        'fuelQuantityMilliUnits',
        'Fuel quantity must be greater than zero.',
      );
    }
    if (fuelUnitPriceMinor != null && fuelUnitPriceMinor <= 0) {
      throw ArgumentError.value(
        fuelUnitPriceMinor,
        'fuelUnitPriceMinor',
        'Fuel unit price must be greater than zero.',
      );
    }
  }

  static String? _normalizeOptionalText(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
