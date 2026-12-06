import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/expense.dart';

/// Maps between Drift [ExpenseRow] records and [Expense] domain entities.
abstract final class ExpenseMapper {
  static Expense toDomain(ExpenseRow row) {
    return Expense(
      id: row.id,
      vehicleId: row.vehicleId,
      shiftId: row.shiftId,
      category: ExpenseCategory.fromSql(row.category),
      amountMinor: row.amountMinor,
      occurredAt: row.occurredAt,
      odometerKm: row.odometerKm,
      fuelQuantityMilliUnits: row.fuelQuantityMilliUnits,
      fuelUnitPriceMinor: row.fuelUnitPriceMinor,
      isFullTank: row.isFullTank,
      paidBy: ExpensePaidBy.fromSql(row.paidBy),
      stationOrVendor: row.stationOrVendor,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static ExpensesCompanion toCompanion(Expense expense) {
    return ExpensesCompanion(
      id: Value<String>(expense.id),
      vehicleId: Value<String>(expense.vehicleId),
      shiftId: Value<String?>(expense.shiftId),
      category: Value<String>(expense.category.sqlValue),
      amountMinor: Value<int>(expense.amountMinor),
      occurredAt: Value<DateTime>(expense.occurredAt),
      odometerKm: Value<int?>(expense.odometerKm),
      fuelQuantityMilliUnits: Value<int?>(expense.fuelQuantityMilliUnits),
      fuelUnitPriceMinor: Value<int?>(expense.fuelUnitPriceMinor),
      isFullTank: Value<bool>(expense.isFullTank),
      paidBy: Value<String>(expense.paidBy.sqlValue),
      stationOrVendor: Value<String?>(expense.stationOrVendor),
      notes: Value<String?>(expense.notes),
      createdAt: Value<DateTime>(expense.createdAt),
      updatedAt: Value<DateTime>(expense.updatedAt),
    );
  }
}
