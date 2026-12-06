import 'package:drift/drift.dart';

import 'shifts.dart';
import 'vehicle_profiles.dart';

/// Drift table storing fuel refills and categorized operating expenses.
@DataClassName('ExpenseRow')
@TableIndex(name: 'idx_expenses_occurred_at', columns: <Symbol>{#occurredAt})
@TableIndex(name: 'idx_expenses_shift_id', columns: <Symbol>{#shiftId})
class Expenses extends Table {
  @override
  String get tableName => 'expenses';

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};

  @override
  List<String> get customConstraints => const <String>[
    "CHECK (category IN ('fuel', 'commission', 'maintenance', 'car_wash', 'tolls', 'parking', 'fines', 'insurance', 'other'))",
    'CHECK (amount_minor > 0)',
    'CHECK (fuel_quantity_milli_units IS NULL OR fuel_quantity_milli_units > 0)',
    'CHECK (fuel_unit_price_minor IS NULL OR fuel_unit_price_minor > 0)',
    "CHECK (paid_by IN ('driver', 'owner', 'car_cash'))",
  ];

  TextColumn get id => text()();

  TextColumn get vehicleId =>
      text().references(VehicleProfiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get shiftId =>
      text().nullable().references(Shifts, #id, onDelete: KeyAction.setNull)();

  TextColumn get category => text()();

  IntColumn get amountMinor => integer()();

  DateTimeColumn get occurredAt => dateTime()();

  IntColumn get odometerKm => integer().nullable()();

  IntColumn get fuelQuantityMilliUnits => integer().nullable()();

  IntColumn get fuelUnitPriceMinor => integer().nullable()();

  BoolColumn get isFullTank =>
      boolean().withDefault(const Constant<bool>(false))();

  TextColumn get paidBy =>
      text().withDefault(const Constant<String>('car_cash'))();

  TextColumn get stationOrVendor => text().nullable()();

  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();
}
