import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../data/drift_expenses_repository.dart';
import '../../domain/expense.dart';
import '../../domain/expenses_repository.dart';

/// Provides the [ExpensesRepository] backed by local Drift SQLite.
final Provider<ExpensesRepository> expensesRepositoryProvider =
    Provider<ExpensesRepository>((Ref ref) {
      return DriftExpensesRepository(ref.watch(appDatabaseProvider));
    });

/// Streams all logged expenses ordered newest-first.
final StreamProvider<List<Expense>> expensesStreamProvider =
    StreamProvider<List<Expense>>((Ref ref) {
      return ref.watch(expensesRepositoryProvider).watchExpenses();
    });

/// Holds the active category filter for the Expenses tab (`null` = All).
class ExpenseCategoryFilterNotifier extends Notifier<ExpenseCategory?> {
  @override
  ExpenseCategory? build() => null;

  void selectCategory(ExpenseCategory? category) {
    state = category;
  }
}

final NotifierProvider<ExpenseCategoryFilterNotifier, ExpenseCategory?>
expenseCategoryFilterProvider =
    NotifierProvider<ExpenseCategoryFilterNotifier, ExpenseCategory?>(
      ExpenseCategoryFilterNotifier.new,
    );

/// Exposes expenses filtered by [expenseCategoryFilterProvider].
final Provider<AsyncValue<List<Expense>>> filteredExpensesProvider =
    Provider<AsyncValue<List<Expense>>>((Ref ref) {
      final selectedCategory = ref.watch(expenseCategoryFilterProvider);
      final expensesAsync = ref.watch(expensesStreamProvider);

      return expensesAsync.whenData((List<Expense> items) {
        if (selectedCategory == null) {
          return items;
        }
        return items
            .where((Expense item) => item.category == selectedCategory)
            .toList();
      });
    });

/// Controller for logging, updating, and deleting fuel and operating expenses.
class ExpensesController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<bool> addFuelExpense({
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
    return _runMutation(() async {
      await ref
          .read(expensesRepositoryProvider)
          .addFuelExpense(
            vehicleId: vehicleId,
            shiftId: shiftId,
            amountMinor: amountMinor,
            occurredAt: occurredAt,
            odometerKm: odometerKm,
            fuelQuantityMilliUnits: fuelQuantityMilliUnits,
            fuelUnitPriceMinor: fuelUnitPriceMinor,
            isFullTank: isFullTank,
            paidBy: paidBy,
            stationOrVendor: stationOrVendor,
            notes: notes,
          );
    });
  }

  Future<bool> addExpense({
    required String vehicleId,
    String? shiftId,
    required ExpenseCategory category,
    required int amountMinor,
    DateTime? occurredAt,
    int? odometerKm,
    ExpensePaidBy paidBy = ExpensePaidBy.carCash,
    String? stationOrVendor,
    String? notes,
  }) {
    return _runMutation(() async {
      await ref
          .read(expensesRepositoryProvider)
          .addExpense(
            vehicleId: vehicleId,
            shiftId: shiftId,
            category: category,
            amountMinor: amountMinor,
            occurredAt: occurredAt,
            odometerKm: odometerKm,
            paidBy: paidBy,
            stationOrVendor: stationOrVendor,
            notes: notes,
          );
    });
  }

  Future<bool> updateExpense(Expense expense) {
    return _runMutation(() async {
      await ref.read(expensesRepositoryProvider).updateExpense(expense);
    });
  }

  Future<bool> deleteExpense(String id) {
    return _runMutation(() async {
      await ref.read(expensesRepositoryProvider).deleteExpense(id);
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

final AsyncNotifierProvider<ExpensesController, void>
expensesControllerProvider = AsyncNotifierProvider<ExpensesController, void>(
  ExpensesController.new,
);
