import 'package:material_ui/material_ui.dart';

import '../../domain/expense.dart';

/// Presentation-layer visual mapping for [ExpenseCategory].
abstract final class ExpenseCategoryUi {
  static IconData iconFor(ExpenseCategory category) {
    return switch (category) {
      ExpenseCategory.fuel => Icons.local_gas_station,
      ExpenseCategory.commission => Icons.percent,
      ExpenseCategory.maintenance => Icons.build,
      ExpenseCategory.carWash => Icons.local_car_wash,
      ExpenseCategory.tolls => Icons.toll,
      ExpenseCategory.parking => Icons.local_parking,
      ExpenseCategory.fines => Icons.gavel,
      ExpenseCategory.insurance => Icons.verified_user,
      ExpenseCategory.other => Icons.receipt_long,
    };
  }
}
