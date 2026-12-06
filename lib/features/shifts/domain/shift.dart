/// Lifecycle status of a work shift.
enum ShiftStatus {
  open('open'),
  closed('closed');

  const ShiftStatus(this.sqlValue);

  /// Persisted database string value.
  final String sqlValue;

  /// Resolves a [ShiftStatus] from its persisted [sqlValue].
  static ShiftStatus fromSql(String value) {
    return switch (value) {
      'open' => ShiftStatus.open,
      'closed' => ShiftStatus.closed,
      _ => throw ArgumentError.value(value, 'value', 'Unknown ShiftStatus'),
    };
  }
}

/// Common ride-hailing platform tags for quick shift selection.
abstract final class ShiftPlatforms {
  static const List<String> options = <String>[
    'InDrive',
    'Uber',
    'DiDi',
    'Mixed',
  ];
}

/// Immutable domain entity representing a driver work shift.
class Shift {
  const Shift({
    required this.id,
    required this.vehicleId,
    required this.status,
    required this.startedAt,
    this.endedAt,
    required this.startOdometerKm,
    this.endOdometerKm,
    required this.grossEarningsMinor,
    required this.cashEarningsMinor,
    required this.digitalEarningsMinor,
    required this.tipsMinor,
    this.tripsCount,
    required this.platform,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String vehicleId;
  final ShiftStatus status;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int startOdometerKm;
  final int? endOdometerKm;
  final int grossEarningsMinor;
  final int cashEarningsMinor;
  final int digitalEarningsMinor;
  final int tipsMinor;
  final int? tripsCount;
  final String platform;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isOpen => status == ShiftStatus.open;

  bool get isClosed => status == ShiftStatus.closed;

  /// Total gross revenue collected in integer minor units (fares + tips).
  int get totalRevenueMinor => grossEarningsMinor + tipsMinor;

  /// Distance driven in km for closed shifts (`0` if open or incomplete).
  int get distanceKm {
    final end = endOdometerKm;
    if (end == null || end < startOdometerKm) {
      return 0;
    }
    return end - startOdometerKm;
  }

  /// Elapsed duration for closed shifts, or [Duration.zero] if open.
  Duration get duration {
    final end = endedAt;
    if (end == null || end.isBefore(startedAt)) {
      return Duration.zero;
    }
    return end.difference(startedAt);
  }

  /// Returns a copy with overridden fields.
  Shift copyWith({
    String? id,
    String? vehicleId,
    ShiftStatus? status,
    DateTime? startedAt,
    DateTime? Function()? endedAt,
    int? startOdometerKm,
    int? Function()? endOdometerKm,
    int? grossEarningsMinor,
    int? cashEarningsMinor,
    int? digitalEarningsMinor,
    int? tipsMinor,
    int? Function()? tripsCount,
    String? platform,
    String? Function()? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Shift(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt != null ? endedAt() : this.endedAt,
      startOdometerKm: startOdometerKm ?? this.startOdometerKm,
      endOdometerKm: endOdometerKm != null
          ? endOdometerKm()
          : this.endOdometerKm,
      grossEarningsMinor: grossEarningsMinor ?? this.grossEarningsMinor,
      cashEarningsMinor: cashEarningsMinor ?? this.cashEarningsMinor,
      digitalEarningsMinor: digitalEarningsMinor ?? this.digitalEarningsMinor,
      tipsMinor: tipsMinor ?? this.tipsMinor,
      tripsCount: tripsCount != null ? tripsCount() : this.tripsCount,
      platform: platform ?? this.platform,
      notes: notes != null ? notes() : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Shift &&
            other.id == id &&
            other.vehicleId == vehicleId &&
            other.status == status &&
            other.startedAt == startedAt &&
            other.endedAt == endedAt &&
            other.startOdometerKm == startOdometerKm &&
            other.endOdometerKm == endOdometerKm &&
            other.grossEarningsMinor == grossEarningsMinor &&
            other.cashEarningsMinor == cashEarningsMinor &&
            other.digitalEarningsMinor == digitalEarningsMinor &&
            other.tipsMinor == tipsMinor &&
            other.tripsCount == tripsCount &&
            other.platform == platform &&
            other.notes == notes &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    status,
    startedAt,
    endedAt,
    startOdometerKm,
    endOdometerKm,
    grossEarningsMinor,
    cashEarningsMinor,
    digitalEarningsMinor,
    tipsMinor,
    tripsCount,
    platform,
    notes,
    createdAt,
    updatedAt,
  );
}
