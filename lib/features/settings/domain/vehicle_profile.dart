/// Supported fuel measurement units.
enum FuelUnit {
  gal('gal', 'Gallons'),
  liter('L', 'Liters');

  const FuelUnit(this.sqlValue, this.label);

  /// Persisted database string value (`'gal'` or `'L'`).
  final String sqlValue;

  /// Human-readable label for settings and metrics.
  final String label;

  /// Resolves a [FuelUnit] from its persisted [sqlValue].
  static FuelUnit fromSql(String value) {
    return switch (value) {
      'L' => FuelUnit.liter,
      'gal' => FuelUnit.gal,
      _ => throw ArgumentError.value(value, 'value', 'Unknown FuelUnit'),
    };
  }
}

/// Supported owner/driver revenue or profit settlement agreements.
enum SplitMode {
  percentageNet('percentage_net', '% of Net Profit'),
  percentageGross('percentage_gross', '% of Gross Revenue'),
  fixedDailyQuota('fixed_daily_quota', 'Fixed Daily Quota');

  const SplitMode(this.sqlValue, this.label);

  /// Persisted database string value.
  final String sqlValue;

  /// Human-readable label for Settings UI.
  final String label;

  /// Resolves a [SplitMode] from its persisted [sqlValue].
  static SplitMode fromSql(String value) {
    return switch (value) {
      'percentage_net' => SplitMode.percentageNet,
      'percentage_gross' => SplitMode.percentageGross,
      'fixed_daily_quota' => SplitMode.fixedDailyQuota,
      _ => throw ArgumentError.value(value, 'value', 'Unknown SplitMode'),
    };
  }
}

/// Immutable domain entity representing a vehicle profile and split agreement.
class VehicleProfile {
  const VehicleProfile({
    required this.id,
    required this.name,
    this.plate,
    required this.driverName,
    required this.ownerName,
    required this.currencyCode,
    required this.currencySymbol,
    required this.fuelUnit,
    required this.splitMode,
    required this.ownerShareBps,
    required this.fixedDailyQuotaMinor,
    required this.currentOdometerKm,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String? plate;
  final String driverName;
  final String ownerName;
  final String currencyCode;
  final String currencySymbol;
  final FuelUnit fuelUnit;
  final SplitMode splitMode;

  /// Owner share in basis points (`0`–`10000`, where `5000` = `50.00%`).
  final int ownerShareBps;

  /// Fixed quota per active shift in integer minor units.
  final int fixedDailyQuotaMinor;
  final int currentOdometerKm;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Presentation-only percentage value (`0.0`–`100.0`).
  double get ownerSharePercent => ownerShareBps / 100.0;

  /// Returns a copy with overridden fields.
  VehicleProfile copyWith({
    String? id,
    String? name,
    String? Function()? plate,
    String? driverName,
    String? ownerName,
    String? currencyCode,
    String? currencySymbol,
    FuelUnit? fuelUnit,
    SplitMode? splitMode,
    int? ownerShareBps,
    int? fixedDailyQuotaMinor,
    int? currentOdometerKm,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VehicleProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      plate: plate != null ? plate() : this.plate,
      driverName: driverName ?? this.driverName,
      ownerName: ownerName ?? this.ownerName,
      currencyCode: currencyCode ?? this.currencyCode,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      fuelUnit: fuelUnit ?? this.fuelUnit,
      splitMode: splitMode ?? this.splitMode,
      ownerShareBps: ownerShareBps ?? this.ownerShareBps,
      fixedDailyQuotaMinor: fixedDailyQuotaMinor ?? this.fixedDailyQuotaMinor,
      currentOdometerKm: currentOdometerKm ?? this.currentOdometerKm,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is VehicleProfile &&
            other.id == id &&
            other.name == name &&
            other.plate == plate &&
            other.driverName == driverName &&
            other.ownerName == ownerName &&
            other.currencyCode == currencyCode &&
            other.currencySymbol == currencySymbol &&
            other.fuelUnit == fuelUnit &&
            other.splitMode == splitMode &&
            other.ownerShareBps == ownerShareBps &&
            other.fixedDailyQuotaMinor == fixedDailyQuotaMinor &&
            other.currentOdometerKm == currentOdometerKm &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    plate,
    driverName,
    ownerName,
    currencyCode,
    currencySymbol,
    fuelUnit,
    splitMode,
    ownerShareBps,
    fixedDailyQuotaMinor,
    currentOdometerKm,
    createdAt,
    updatedAt,
  );
}
