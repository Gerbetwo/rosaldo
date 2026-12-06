/// Categorized operational and fuel expense buckets.
enum ExpenseCategory {
  fuel('fuel', 'Fuel'),
  commission('commission', 'Commission'),
  maintenance('maintenance', 'Maintenance'),
  carWash('car_wash', 'Car Wash'),
  tolls('tolls', 'Tolls'),
  parking('parking', 'Parking'),
  fines('fines', 'Fines'),
  insurance('insurance', 'Insurance'),
  other('other', 'Other');

  const ExpenseCategory(this.sqlValue, this.label);

  /// Persisted database string value.
  final String sqlValue;

  /// Human-readable display label.
  final String label;

  /// All non-fuel operating expense categories shown in Quick Expense.
  static const List<ExpenseCategory> operatingCategories = <ExpenseCategory>[
    ExpenseCategory.commission,
    ExpenseCategory.maintenance,
    ExpenseCategory.carWash,
    ExpenseCategory.tolls,
    ExpenseCategory.parking,
    ExpenseCategory.fines,
    ExpenseCategory.insurance,
    ExpenseCategory.other,
  ];

  bool get isFuel => this == ExpenseCategory.fuel;

  /// Resolves an [ExpenseCategory] from its persisted [sqlValue].
  static ExpenseCategory fromSql(String value) {
    return switch (value) {
      'fuel' => ExpenseCategory.fuel,
      'commission' => ExpenseCategory.commission,
      'maintenance' => ExpenseCategory.maintenance,
      'car_wash' => ExpenseCategory.carWash,
      'tolls' => ExpenseCategory.tolls,
      'parking' => ExpenseCategory.parking,
      'fines' => ExpenseCategory.fines,
      'insurance' => ExpenseCategory.insurance,
      'other' => ExpenseCategory.other,
      _ => throw ArgumentError.value(value, 'value', 'Unknown ExpenseCategory'),
    };
  }
}

/// Who funded an expense out of pocket or from vehicle cash.
enum ExpensePaidBy {
  carCash('car_cash', 'Car Cash'),
  driver('driver', 'Driver'),
  owner('owner', 'Owner');

  const ExpensePaidBy(this.sqlValue, this.label);

  /// Persisted database string value.
  final String sqlValue;

  /// Human-readable display label.
  final String label;

  /// Resolves an [ExpensePaidBy] from its persisted [sqlValue].
  static ExpensePaidBy fromSql(String value) {
    return switch (value) {
      'car_cash' => ExpensePaidBy.carCash,
      'driver' => ExpensePaidBy.driver,
      'owner' => ExpensePaidBy.owner,
      _ => throw ArgumentError.value(value, 'value', 'Unknown ExpensePaidBy'),
    };
  }
}

/// Immutable domain entity representing a fuel refill or operating expense.
class Expense {
  const Expense({
    required this.id,
    required this.vehicleId,
    this.shiftId,
    required this.category,
    required this.amountMinor,
    required this.occurredAt,
    this.odometerKm,
    this.fuelQuantityMilliUnits,
    this.fuelUnitPriceMinor,
    required this.isFullTank,
    required this.paidBy,
    this.stationOrVendor,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String vehicleId;
  final String? shiftId;
  final ExpenseCategory category;

  /// Stored integer minor-unit cost (`> 0`).
  final int amountMinor;
  final DateTime occurredAt;
  final int? odometerKm;

  /// Scaled by 1000 (`5250` = `5.250` gal or L) to prevent floating-point drift.
  final int? fuelQuantityMilliUnits;
  final int? fuelUnitPriceMinor;
  final bool isFullTank;
  final ExpensePaidBy paidBy;
  final String? stationOrVendor;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Returns a copy with overridden fields.
  Expense copyWith({
    String? id,
    String? vehicleId,
    String? Function()? shiftId,
    ExpenseCategory? category,
    int? amountMinor,
    DateTime? occurredAt,
    int? Function()? odometerKm,
    int? Function()? fuelQuantityMilliUnits,
    int? Function()? fuelUnitPriceMinor,
    bool? isFullTank,
    ExpensePaidBy? paidBy,
    String? Function()? stationOrVendor,
    String? Function()? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Expense(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      shiftId: shiftId != null ? shiftId() : this.shiftId,
      category: category ?? this.category,
      amountMinor: amountMinor ?? this.amountMinor,
      occurredAt: occurredAt ?? this.occurredAt,
      odometerKm: odometerKm != null ? odometerKm() : this.odometerKm,
      fuelQuantityMilliUnits: fuelQuantityMilliUnits != null
          ? fuelQuantityMilliUnits()
          : this.fuelQuantityMilliUnits,
      fuelUnitPriceMinor: fuelUnitPriceMinor != null
          ? fuelUnitPriceMinor()
          : this.fuelUnitPriceMinor,
      isFullTank: isFullTank ?? this.isFullTank,
      paidBy: paidBy ?? this.paidBy,
      stationOrVendor: stationOrVendor != null
          ? stationOrVendor()
          : this.stationOrVendor,
      notes: notes != null ? notes() : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Expense &&
            other.id == id &&
            other.vehicleId == vehicleId &&
            other.shiftId == shiftId &&
            other.category == category &&
            other.amountMinor == amountMinor &&
            other.occurredAt == occurredAt &&
            other.odometerKm == odometerKm &&
            other.fuelQuantityMilliUnits == fuelQuantityMilliUnits &&
            other.fuelUnitPriceMinor == fuelUnitPriceMinor &&
            other.isFullTank == isFullTank &&
            other.paidBy == paidBy &&
            other.stationOrVendor == stationOrVendor &&
            other.notes == notes &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    shiftId,
    category,
    amountMinor,
    occurredAt,
    odometerKm,
    fuelQuantityMilliUnits,
    fuelUnitPriceMinor,
    isFullTank,
    paidBy,
    stationOrVendor,
    notes,
    createdAt,
    updatedAt,
  );
}
