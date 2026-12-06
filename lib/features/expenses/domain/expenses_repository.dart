import 'expense.dart';

/// Repository contract for managing fuel refills and operating expenses.
abstract interface class ExpensesRepository {
  /// Streams all expenses (newest first), optionally scoped to [vehicleId].
  Stream<List<Expense>> watchExpenses({String? vehicleId});

  /// Logs a fuel refill, computing missing fields when two of cost/qty/price exist
  /// and auto-linking to the open shift when [shiftId] is omitted.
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
  });

  /// Logs a general operating expense and auto-links to the open shift if any.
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
  });

  /// Updates an existing expense record and advances odometer if higher.
  Future<Expense> updateExpense(Expense expense);

  /// Permanently removes an expense by [id].
  Future<void> deleteExpense(String id);
}
