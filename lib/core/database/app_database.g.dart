// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $VehicleProfilesTable extends VehicleProfiles
    with TableInfo<$VehicleProfilesTable, VehicleProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plateMeta = const VerificationMeta('plate');
  @override
  late final GeneratedColumn<String> plate = GeneratedColumn<String>(
    'plate',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _driverNameMeta = const VerificationMeta(
    'driverName',
  );
  @override
  late final GeneratedColumn<String> driverName = GeneratedColumn<String>(
    'driver_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('Driver'),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('Owner'),
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('COP'),
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>(r'$'),
  );
  static const VerificationMeta _fuelUnitMeta = const VerificationMeta(
    'fuelUnit',
  );
  @override
  late final GeneratedColumn<String> fuelUnit = GeneratedColumn<String>(
    'fuel_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('gal'),
  );
  static const VerificationMeta _splitModeMeta = const VerificationMeta(
    'splitMode',
  );
  @override
  late final GeneratedColumn<String> splitMode = GeneratedColumn<String>(
    'split_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('percentage_net'),
  );
  static const VerificationMeta _ownerShareBpsMeta = const VerificationMeta(
    'ownerShareBps',
  );
  @override
  late final GeneratedColumn<int> ownerShareBps = GeneratedColumn<int>(
    'owner_share_bps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(5000),
  );
  static const VerificationMeta _fixedDailyQuotaMinorMeta =
      const VerificationMeta('fixedDailyQuotaMinor');
  @override
  late final GeneratedColumn<int> fixedDailyQuotaMinor = GeneratedColumn<int>(
    'fixed_daily_quota_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(0),
  );
  static const VerificationMeta _currentOdometerKmMeta = const VerificationMeta(
    'currentOdometerKm',
  );
  @override
  late final GeneratedColumn<int> currentOdometerKm = GeneratedColumn<int>(
    'current_odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('plate')) {
      context.handle(
        _plateMeta,
        plate.isAcceptableOrUnknown(data['plate']!, _plateMeta),
      );
    }
    if (data.containsKey('driver_name')) {
      context.handle(
        _driverNameMeta,
        driverName.isAcceptableOrUnknown(data['driver_name']!, _driverNameMeta),
      );
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('fuel_unit')) {
      context.handle(
        _fuelUnitMeta,
        fuelUnit.isAcceptableOrUnknown(data['fuel_unit']!, _fuelUnitMeta),
      );
    }
    if (data.containsKey('split_mode')) {
      context.handle(
        _splitModeMeta,
        splitMode.isAcceptableOrUnknown(data['split_mode']!, _splitModeMeta),
      );
    }
    if (data.containsKey('owner_share_bps')) {
      context.handle(
        _ownerShareBpsMeta,
        ownerShareBps.isAcceptableOrUnknown(
          data['owner_share_bps']!,
          _ownerShareBpsMeta,
        ),
      );
    }
    if (data.containsKey('fixed_daily_quota_minor')) {
      context.handle(
        _fixedDailyQuotaMinorMeta,
        fixedDailyQuotaMinor.isAcceptableOrUnknown(
          data['fixed_daily_quota_minor']!,
          _fixedDailyQuotaMinorMeta,
        ),
      );
    }
    if (data.containsKey('current_odometer_km')) {
      context.handle(
        _currentOdometerKmMeta,
        currentOdometerKm.isAcceptableOrUnknown(
          data['current_odometer_km']!,
          _currentOdometerKmMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      plate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate'],
      ),
      driverName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}driver_name'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      fuelUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_unit'],
      )!,
      splitMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}split_mode'],
      )!,
      ownerShareBps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}owner_share_bps'],
      )!,
      fixedDailyQuotaMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_daily_quota_minor'],
      )!,
      currentOdometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_odometer_km'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VehicleProfilesTable createAlias(String alias) {
    return $VehicleProfilesTable(attachedDatabase, alias);
  }
}

class VehicleProfileRow extends DataClass
    implements Insertable<VehicleProfileRow> {
  final String id;
  final String name;
  final String? plate;
  final String driverName;
  final String ownerName;
  final String currencyCode;
  final String currencySymbol;
  final String fuelUnit;
  final String splitMode;
  final int ownerShareBps;
  final int fixedDailyQuotaMinor;
  final int currentOdometerKm;
  final DateTime createdAt;
  final DateTime updatedAt;
  const VehicleProfileRow({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || plate != null) {
      map['plate'] = Variable<String>(plate);
    }
    map['driver_name'] = Variable<String>(driverName);
    map['owner_name'] = Variable<String>(ownerName);
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['fuel_unit'] = Variable<String>(fuelUnit);
    map['split_mode'] = Variable<String>(splitMode);
    map['owner_share_bps'] = Variable<int>(ownerShareBps);
    map['fixed_daily_quota_minor'] = Variable<int>(fixedDailyQuotaMinor);
    map['current_odometer_km'] = Variable<int>(currentOdometerKm);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VehicleProfilesCompanion toCompanion(bool nullToAbsent) {
    return VehicleProfilesCompanion(
      id: Value(id),
      name: Value(name),
      plate: plate == null && nullToAbsent
          ? const Value.absent()
          : Value(plate),
      driverName: Value(driverName),
      ownerName: Value(ownerName),
      currencyCode: Value(currencyCode),
      currencySymbol: Value(currencySymbol),
      fuelUnit: Value(fuelUnit),
      splitMode: Value(splitMode),
      ownerShareBps: Value(ownerShareBps),
      fixedDailyQuotaMinor: Value(fixedDailyQuotaMinor),
      currentOdometerKm: Value(currentOdometerKm),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VehicleProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleProfileRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      plate: serializer.fromJson<String?>(json['plate']),
      driverName: serializer.fromJson<String>(json['driverName']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      fuelUnit: serializer.fromJson<String>(json['fuelUnit']),
      splitMode: serializer.fromJson<String>(json['splitMode']),
      ownerShareBps: serializer.fromJson<int>(json['ownerShareBps']),
      fixedDailyQuotaMinor: serializer.fromJson<int>(
        json['fixedDailyQuotaMinor'],
      ),
      currentOdometerKm: serializer.fromJson<int>(json['currentOdometerKm']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'plate': serializer.toJson<String?>(plate),
      'driverName': serializer.toJson<String>(driverName),
      'ownerName': serializer.toJson<String>(ownerName),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'fuelUnit': serializer.toJson<String>(fuelUnit),
      'splitMode': serializer.toJson<String>(splitMode),
      'ownerShareBps': serializer.toJson<int>(ownerShareBps),
      'fixedDailyQuotaMinor': serializer.toJson<int>(fixedDailyQuotaMinor),
      'currentOdometerKm': serializer.toJson<int>(currentOdometerKm),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VehicleProfileRow copyWith({
    String? id,
    String? name,
    Value<String?> plate = const Value.absent(),
    String? driverName,
    String? ownerName,
    String? currencyCode,
    String? currencySymbol,
    String? fuelUnit,
    String? splitMode,
    int? ownerShareBps,
    int? fixedDailyQuotaMinor,
    int? currentOdometerKm,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => VehicleProfileRow(
    id: id ?? this.id,
    name: name ?? this.name,
    plate: plate.present ? plate.value : this.plate,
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
  VehicleProfileRow copyWithCompanion(VehicleProfilesCompanion data) {
    return VehicleProfileRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      plate: data.plate.present ? data.plate.value : this.plate,
      driverName: data.driverName.present
          ? data.driverName.value
          : this.driverName,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      fuelUnit: data.fuelUnit.present ? data.fuelUnit.value : this.fuelUnit,
      splitMode: data.splitMode.present ? data.splitMode.value : this.splitMode,
      ownerShareBps: data.ownerShareBps.present
          ? data.ownerShareBps.value
          : this.ownerShareBps,
      fixedDailyQuotaMinor: data.fixedDailyQuotaMinor.present
          ? data.fixedDailyQuotaMinor.value
          : this.fixedDailyQuotaMinor,
      currentOdometerKm: data.currentOdometerKm.present
          ? data.currentOdometerKm.value
          : this.currentOdometerKm,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleProfileRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('driverName: $driverName, ')
          ..write('ownerName: $ownerName, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('fuelUnit: $fuelUnit, ')
          ..write('splitMode: $splitMode, ')
          ..write('ownerShareBps: $ownerShareBps, ')
          ..write('fixedDailyQuotaMinor: $fixedDailyQuotaMinor, ')
          ..write('currentOdometerKm: $currentOdometerKm, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleProfileRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.plate == this.plate &&
          other.driverName == this.driverName &&
          other.ownerName == this.ownerName &&
          other.currencyCode == this.currencyCode &&
          other.currencySymbol == this.currencySymbol &&
          other.fuelUnit == this.fuelUnit &&
          other.splitMode == this.splitMode &&
          other.ownerShareBps == this.ownerShareBps &&
          other.fixedDailyQuotaMinor == this.fixedDailyQuotaMinor &&
          other.currentOdometerKm == this.currentOdometerKm &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VehicleProfilesCompanion extends UpdateCompanion<VehicleProfileRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> plate;
  final Value<String> driverName;
  final Value<String> ownerName;
  final Value<String> currencyCode;
  final Value<String> currencySymbol;
  final Value<String> fuelUnit;
  final Value<String> splitMode;
  final Value<int> ownerShareBps;
  final Value<int> fixedDailyQuotaMinor;
  final Value<int> currentOdometerKm;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const VehicleProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.plate = const Value.absent(),
    this.driverName = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.fuelUnit = const Value.absent(),
    this.splitMode = const Value.absent(),
    this.ownerShareBps = const Value.absent(),
    this.fixedDailyQuotaMinor = const Value.absent(),
    this.currentOdometerKm = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleProfilesCompanion.insert({
    required String id,
    required String name,
    this.plate = const Value.absent(),
    this.driverName = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.fuelUnit = const Value.absent(),
    this.splitMode = const Value.absent(),
    this.ownerShareBps = const Value.absent(),
    this.fixedDailyQuotaMinor = const Value.absent(),
    this.currentOdometerKm = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<VehicleProfileRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? plate,
    Expression<String>? driverName,
    Expression<String>? ownerName,
    Expression<String>? currencyCode,
    Expression<String>? currencySymbol,
    Expression<String>? fuelUnit,
    Expression<String>? splitMode,
    Expression<int>? ownerShareBps,
    Expression<int>? fixedDailyQuotaMinor,
    Expression<int>? currentOdometerKm,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (plate != null) 'plate': plate,
      if (driverName != null) 'driver_name': driverName,
      if (ownerName != null) 'owner_name': ownerName,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (fuelUnit != null) 'fuel_unit': fuelUnit,
      if (splitMode != null) 'split_mode': splitMode,
      if (ownerShareBps != null) 'owner_share_bps': ownerShareBps,
      if (fixedDailyQuotaMinor != null)
        'fixed_daily_quota_minor': fixedDailyQuotaMinor,
      if (currentOdometerKm != null) 'current_odometer_km': currentOdometerKm,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? plate,
    Value<String>? driverName,
    Value<String>? ownerName,
    Value<String>? currencyCode,
    Value<String>? currencySymbol,
    Value<String>? fuelUnit,
    Value<String>? splitMode,
    Value<int>? ownerShareBps,
    Value<int>? fixedDailyQuotaMinor,
    Value<int>? currentOdometerKm,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return VehicleProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      plate: plate ?? this.plate,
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (plate.present) {
      map['plate'] = Variable<String>(plate.value);
    }
    if (driverName.present) {
      map['driver_name'] = Variable<String>(driverName.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (fuelUnit.present) {
      map['fuel_unit'] = Variable<String>(fuelUnit.value);
    }
    if (splitMode.present) {
      map['split_mode'] = Variable<String>(splitMode.value);
    }
    if (ownerShareBps.present) {
      map['owner_share_bps'] = Variable<int>(ownerShareBps.value);
    }
    if (fixedDailyQuotaMinor.present) {
      map['fixed_daily_quota_minor'] = Variable<int>(
        fixedDailyQuotaMinor.value,
      );
    }
    if (currentOdometerKm.present) {
      map['current_odometer_km'] = Variable<int>(currentOdometerKm.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('driverName: $driverName, ')
          ..write('ownerName: $ownerName, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('fuelUnit: $fuelUnit, ')
          ..write('splitMode: $splitMode, ')
          ..write('ownerShareBps: $ownerShareBps, ')
          ..write('fixedDailyQuotaMinor: $fixedDailyQuotaMinor, ')
          ..write('currentOdometerKm: $currentOdometerKm, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShiftsTable extends Shifts with TableInfo<$ShiftsTable, ShiftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicle_profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startOdometerKmMeta = const VerificationMeta(
    'startOdometerKm',
  );
  @override
  late final GeneratedColumn<int> startOdometerKm = GeneratedColumn<int>(
    'start_odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endOdometerKmMeta = const VerificationMeta(
    'endOdometerKm',
  );
  @override
  late final GeneratedColumn<int> endOdometerKm = GeneratedColumn<int>(
    'end_odometer_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grossEarningsMinorMeta =
      const VerificationMeta('grossEarningsMinor');
  @override
  late final GeneratedColumn<int> grossEarningsMinor = GeneratedColumn<int>(
    'gross_earnings_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(0),
  );
  static const VerificationMeta _cashEarningsMinorMeta = const VerificationMeta(
    'cashEarningsMinor',
  );
  @override
  late final GeneratedColumn<int> cashEarningsMinor = GeneratedColumn<int>(
    'cash_earnings_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(0),
  );
  static const VerificationMeta _digitalEarningsMinorMeta =
      const VerificationMeta('digitalEarningsMinor');
  @override
  late final GeneratedColumn<int> digitalEarningsMinor = GeneratedColumn<int>(
    'digital_earnings_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(0),
  );
  static const VerificationMeta _tipsMinorMeta = const VerificationMeta(
    'tipsMinor',
  );
  @override
  late final GeneratedColumn<int> tipsMinor = GeneratedColumn<int>(
    'tips_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant<int>(0),
  );
  static const VerificationMeta _tripsCountMeta = const VerificationMeta(
    'tripsCount',
  );
  @override
  late final GeneratedColumn<int> tripsCount = GeneratedColumn<int>(
    'trips_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('InDrive'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shifts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShiftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('start_odometer_km')) {
      context.handle(
        _startOdometerKmMeta,
        startOdometerKm.isAcceptableOrUnknown(
          data['start_odometer_km']!,
          _startOdometerKmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startOdometerKmMeta);
    }
    if (data.containsKey('end_odometer_km')) {
      context.handle(
        _endOdometerKmMeta,
        endOdometerKm.isAcceptableOrUnknown(
          data['end_odometer_km']!,
          _endOdometerKmMeta,
        ),
      );
    }
    if (data.containsKey('gross_earnings_minor')) {
      context.handle(
        _grossEarningsMinorMeta,
        grossEarningsMinor.isAcceptableOrUnknown(
          data['gross_earnings_minor']!,
          _grossEarningsMinorMeta,
        ),
      );
    }
    if (data.containsKey('cash_earnings_minor')) {
      context.handle(
        _cashEarningsMinorMeta,
        cashEarningsMinor.isAcceptableOrUnknown(
          data['cash_earnings_minor']!,
          _cashEarningsMinorMeta,
        ),
      );
    }
    if (data.containsKey('digital_earnings_minor')) {
      context.handle(
        _digitalEarningsMinorMeta,
        digitalEarningsMinor.isAcceptableOrUnknown(
          data['digital_earnings_minor']!,
          _digitalEarningsMinorMeta,
        ),
      );
    }
    if (data.containsKey('tips_minor')) {
      context.handle(
        _tipsMinorMeta,
        tipsMinor.isAcceptableOrUnknown(data['tips_minor']!, _tipsMinorMeta),
      );
    }
    if (data.containsKey('trips_count')) {
      context.handle(
        _tripsCountMeta,
        tripsCount.isAcceptableOrUnknown(data['trips_count']!, _tripsCountMeta),
      );
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShiftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShiftRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      startOdometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_odometer_km'],
      )!,
      endOdometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_odometer_km'],
      ),
      grossEarningsMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_earnings_minor'],
      )!,
      cashEarningsMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cash_earnings_minor'],
      )!,
      digitalEarningsMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}digital_earnings_minor'],
      )!,
      tipsMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tips_minor'],
      )!,
      tripsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trips_count'],
      ),
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ShiftsTable createAlias(String alias) {
    return $ShiftsTable(attachedDatabase, alias);
  }
}

class ShiftRow extends DataClass implements Insertable<ShiftRow> {
  final String id;
  final String vehicleId;
  final String status;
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
  const ShiftRow({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['status'] = Variable<String>(status);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['start_odometer_km'] = Variable<int>(startOdometerKm);
    if (!nullToAbsent || endOdometerKm != null) {
      map['end_odometer_km'] = Variable<int>(endOdometerKm);
    }
    map['gross_earnings_minor'] = Variable<int>(grossEarningsMinor);
    map['cash_earnings_minor'] = Variable<int>(cashEarningsMinor);
    map['digital_earnings_minor'] = Variable<int>(digitalEarningsMinor);
    map['tips_minor'] = Variable<int>(tipsMinor);
    if (!nullToAbsent || tripsCount != null) {
      map['trips_count'] = Variable<int>(tripsCount);
    }
    map['platform'] = Variable<String>(platform);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ShiftsCompanion toCompanion(bool nullToAbsent) {
    return ShiftsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      status: Value(status),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      startOdometerKm: Value(startOdometerKm),
      endOdometerKm: endOdometerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(endOdometerKm),
      grossEarningsMinor: Value(grossEarningsMinor),
      cashEarningsMinor: Value(cashEarningsMinor),
      digitalEarningsMinor: Value(digitalEarningsMinor),
      tipsMinor: Value(tipsMinor),
      tripsCount: tripsCount == null && nullToAbsent
          ? const Value.absent()
          : Value(tripsCount),
      platform: Value(platform),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ShiftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShiftRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      startOdometerKm: serializer.fromJson<int>(json['startOdometerKm']),
      endOdometerKm: serializer.fromJson<int?>(json['endOdometerKm']),
      grossEarningsMinor: serializer.fromJson<int>(json['grossEarningsMinor']),
      cashEarningsMinor: serializer.fromJson<int>(json['cashEarningsMinor']),
      digitalEarningsMinor: serializer.fromJson<int>(
        json['digitalEarningsMinor'],
      ),
      tipsMinor: serializer.fromJson<int>(json['tipsMinor']),
      tripsCount: serializer.fromJson<int?>(json['tripsCount']),
      platform: serializer.fromJson<String>(json['platform']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'startOdometerKm': serializer.toJson<int>(startOdometerKm),
      'endOdometerKm': serializer.toJson<int?>(endOdometerKm),
      'grossEarningsMinor': serializer.toJson<int>(grossEarningsMinor),
      'cashEarningsMinor': serializer.toJson<int>(cashEarningsMinor),
      'digitalEarningsMinor': serializer.toJson<int>(digitalEarningsMinor),
      'tipsMinor': serializer.toJson<int>(tipsMinor),
      'tripsCount': serializer.toJson<int?>(tripsCount),
      'platform': serializer.toJson<String>(platform),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ShiftRow copyWith({
    String? id,
    String? vehicleId,
    String? status,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    int? startOdometerKm,
    Value<int?> endOdometerKm = const Value.absent(),
    int? grossEarningsMinor,
    int? cashEarningsMinor,
    int? digitalEarningsMinor,
    int? tipsMinor,
    Value<int?> tripsCount = const Value.absent(),
    String? platform,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ShiftRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    status: status ?? this.status,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    startOdometerKm: startOdometerKm ?? this.startOdometerKm,
    endOdometerKm: endOdometerKm.present
        ? endOdometerKm.value
        : this.endOdometerKm,
    grossEarningsMinor: grossEarningsMinor ?? this.grossEarningsMinor,
    cashEarningsMinor: cashEarningsMinor ?? this.cashEarningsMinor,
    digitalEarningsMinor: digitalEarningsMinor ?? this.digitalEarningsMinor,
    tipsMinor: tipsMinor ?? this.tipsMinor,
    tripsCount: tripsCount.present ? tripsCount.value : this.tripsCount,
    platform: platform ?? this.platform,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ShiftRow copyWithCompanion(ShiftsCompanion data) {
    return ShiftRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      startOdometerKm: data.startOdometerKm.present
          ? data.startOdometerKm.value
          : this.startOdometerKm,
      endOdometerKm: data.endOdometerKm.present
          ? data.endOdometerKm.value
          : this.endOdometerKm,
      grossEarningsMinor: data.grossEarningsMinor.present
          ? data.grossEarningsMinor.value
          : this.grossEarningsMinor,
      cashEarningsMinor: data.cashEarningsMinor.present
          ? data.cashEarningsMinor.value
          : this.cashEarningsMinor,
      digitalEarningsMinor: data.digitalEarningsMinor.present
          ? data.digitalEarningsMinor.value
          : this.digitalEarningsMinor,
      tipsMinor: data.tipsMinor.present ? data.tipsMinor.value : this.tipsMinor,
      tripsCount: data.tripsCount.present
          ? data.tripsCount.value
          : this.tripsCount,
      platform: data.platform.present ? data.platform.value : this.platform,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShiftRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('startOdometerKm: $startOdometerKm, ')
          ..write('endOdometerKm: $endOdometerKm, ')
          ..write('grossEarningsMinor: $grossEarningsMinor, ')
          ..write('cashEarningsMinor: $cashEarningsMinor, ')
          ..write('digitalEarningsMinor: $digitalEarningsMinor, ')
          ..write('tipsMinor: $tipsMinor, ')
          ..write('tripsCount: $tripsCount, ')
          ..write('platform: $platform, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShiftRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.startOdometerKm == this.startOdometerKm &&
          other.endOdometerKm == this.endOdometerKm &&
          other.grossEarningsMinor == this.grossEarningsMinor &&
          other.cashEarningsMinor == this.cashEarningsMinor &&
          other.digitalEarningsMinor == this.digitalEarningsMinor &&
          other.tipsMinor == this.tipsMinor &&
          other.tripsCount == this.tripsCount &&
          other.platform == this.platform &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ShiftsCompanion extends UpdateCompanion<ShiftRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> status;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<int> startOdometerKm;
  final Value<int?> endOdometerKm;
  final Value<int> grossEarningsMinor;
  final Value<int> cashEarningsMinor;
  final Value<int> digitalEarningsMinor;
  final Value<int> tipsMinor;
  final Value<int?> tripsCount;
  final Value<String> platform;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ShiftsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.startOdometerKm = const Value.absent(),
    this.endOdometerKm = const Value.absent(),
    this.grossEarningsMinor = const Value.absent(),
    this.cashEarningsMinor = const Value.absent(),
    this.digitalEarningsMinor = const Value.absent(),
    this.tipsMinor = const Value.absent(),
    this.tripsCount = const Value.absent(),
    this.platform = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShiftsCompanion.insert({
    required String id,
    required String vehicleId,
    required String status,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    required int startOdometerKm,
    this.endOdometerKm = const Value.absent(),
    this.grossEarningsMinor = const Value.absent(),
    this.cashEarningsMinor = const Value.absent(),
    this.digitalEarningsMinor = const Value.absent(),
    this.tipsMinor = const Value.absent(),
    this.tripsCount = const Value.absent(),
    this.platform = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       status = Value(status),
       startedAt = Value(startedAt),
       startOdometerKm = Value(startOdometerKm),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ShiftRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? status,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? startOdometerKm,
    Expression<int>? endOdometerKm,
    Expression<int>? grossEarningsMinor,
    Expression<int>? cashEarningsMinor,
    Expression<int>? digitalEarningsMinor,
    Expression<int>? tipsMinor,
    Expression<int>? tripsCount,
    Expression<String>? platform,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (startOdometerKm != null) 'start_odometer_km': startOdometerKm,
      if (endOdometerKm != null) 'end_odometer_km': endOdometerKm,
      if (grossEarningsMinor != null)
        'gross_earnings_minor': grossEarningsMinor,
      if (cashEarningsMinor != null) 'cash_earnings_minor': cashEarningsMinor,
      if (digitalEarningsMinor != null)
        'digital_earnings_minor': digitalEarningsMinor,
      if (tipsMinor != null) 'tips_minor': tipsMinor,
      if (tripsCount != null) 'trips_count': tripsCount,
      if (platform != null) 'platform': platform,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShiftsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? status,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<int>? startOdometerKm,
    Value<int?>? endOdometerKm,
    Value<int>? grossEarningsMinor,
    Value<int>? cashEarningsMinor,
    Value<int>? digitalEarningsMinor,
    Value<int>? tipsMinor,
    Value<int?>? tripsCount,
    Value<String>? platform,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ShiftsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      startOdometerKm: startOdometerKm ?? this.startOdometerKm,
      endOdometerKm: endOdometerKm ?? this.endOdometerKm,
      grossEarningsMinor: grossEarningsMinor ?? this.grossEarningsMinor,
      cashEarningsMinor: cashEarningsMinor ?? this.cashEarningsMinor,
      digitalEarningsMinor: digitalEarningsMinor ?? this.digitalEarningsMinor,
      tipsMinor: tipsMinor ?? this.tipsMinor,
      tripsCount: tripsCount ?? this.tripsCount,
      platform: platform ?? this.platform,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (startOdometerKm.present) {
      map['start_odometer_km'] = Variable<int>(startOdometerKm.value);
    }
    if (endOdometerKm.present) {
      map['end_odometer_km'] = Variable<int>(endOdometerKm.value);
    }
    if (grossEarningsMinor.present) {
      map['gross_earnings_minor'] = Variable<int>(grossEarningsMinor.value);
    }
    if (cashEarningsMinor.present) {
      map['cash_earnings_minor'] = Variable<int>(cashEarningsMinor.value);
    }
    if (digitalEarningsMinor.present) {
      map['digital_earnings_minor'] = Variable<int>(digitalEarningsMinor.value);
    }
    if (tipsMinor.present) {
      map['tips_minor'] = Variable<int>(tipsMinor.value);
    }
    if (tripsCount.present) {
      map['trips_count'] = Variable<int>(tripsCount.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('startOdometerKm: $startOdometerKm, ')
          ..write('endOdometerKm: $endOdometerKm, ')
          ..write('grossEarningsMinor: $grossEarningsMinor, ')
          ..write('cashEarningsMinor: $cashEarningsMinor, ')
          ..write('digitalEarningsMinor: $digitalEarningsMinor, ')
          ..write('tipsMinor: $tipsMinor, ')
          ..write('tripsCount: $tripsCount, ')
          ..write('platform: $platform, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses
    with TableInfo<$ExpensesTable, ExpenseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicle_profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _shiftIdMeta = const VerificationMeta(
    'shiftId',
  );
  @override
  late final GeneratedColumn<String> shiftId = GeneratedColumn<String>(
    'shift_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shifts (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerKmMeta = const VerificationMeta(
    'odometerKm',
  );
  @override
  late final GeneratedColumn<int> odometerKm = GeneratedColumn<int>(
    'odometer_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fuelQuantityMilliUnitsMeta =
      const VerificationMeta('fuelQuantityMilliUnits');
  @override
  late final GeneratedColumn<int> fuelQuantityMilliUnits = GeneratedColumn<int>(
    'fuel_quantity_milli_units',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fuelUnitPriceMinorMeta =
      const VerificationMeta('fuelUnitPriceMinor');
  @override
  late final GeneratedColumn<int> fuelUnitPriceMinor = GeneratedColumn<int>(
    'fuel_unit_price_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFullTankMeta = const VerificationMeta(
    'isFullTank',
  );
  @override
  late final GeneratedColumn<bool> isFullTank = GeneratedColumn<bool>(
    'is_full_tank',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_full_tank" IN (0, 1))',
    ),
    defaultValue: const Constant<bool>(false),
  );
  static const VerificationMeta _paidByMeta = const VerificationMeta('paidBy');
  @override
  late final GeneratedColumn<String> paidBy = GeneratedColumn<String>(
    'paid_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('car_cash'),
  );
  static const VerificationMeta _stationOrVendorMeta = const VerificationMeta(
    'stationOrVendor',
  );
  @override
  late final GeneratedColumn<String> stationOrVendor = GeneratedColumn<String>(
    'station_or_vendor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('shift_id')) {
      context.handle(
        _shiftIdMeta,
        shiftId.isAcceptableOrUnknown(data['shift_id']!, _shiftIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('odometer_km')) {
      context.handle(
        _odometerKmMeta,
        odometerKm.isAcceptableOrUnknown(data['odometer_km']!, _odometerKmMeta),
      );
    }
    if (data.containsKey('fuel_quantity_milli_units')) {
      context.handle(
        _fuelQuantityMilliUnitsMeta,
        fuelQuantityMilliUnits.isAcceptableOrUnknown(
          data['fuel_quantity_milli_units']!,
          _fuelQuantityMilliUnitsMeta,
        ),
      );
    }
    if (data.containsKey('fuel_unit_price_minor')) {
      context.handle(
        _fuelUnitPriceMinorMeta,
        fuelUnitPriceMinor.isAcceptableOrUnknown(
          data['fuel_unit_price_minor']!,
          _fuelUnitPriceMinorMeta,
        ),
      );
    }
    if (data.containsKey('is_full_tank')) {
      context.handle(
        _isFullTankMeta,
        isFullTank.isAcceptableOrUnknown(
          data['is_full_tank']!,
          _isFullTankMeta,
        ),
      );
    }
    if (data.containsKey('paid_by')) {
      context.handle(
        _paidByMeta,
        paidBy.isAcceptableOrUnknown(data['paid_by']!, _paidByMeta),
      );
    }
    if (data.containsKey('station_or_vendor')) {
      context.handle(
        _stationOrVendorMeta,
        stationOrVendor.isAcceptableOrUnknown(
          data['station_or_vendor']!,
          _stationOrVendorMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      shiftId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
      odometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_km'],
      ),
      fuelQuantityMilliUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fuel_quantity_milli_units'],
      ),
      fuelUnitPriceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fuel_unit_price_minor'],
      ),
      isFullTank: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_full_tank'],
      )!,
      paidBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paid_by'],
      )!,
      stationOrVendor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}station_or_vendor'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }
}

class ExpenseRow extends DataClass implements Insertable<ExpenseRow> {
  final String id;
  final String vehicleId;
  final String? shiftId;
  final String category;
  final int amountMinor;
  final DateTime occurredAt;
  final int? odometerKm;
  final int? fuelQuantityMilliUnits;
  final int? fuelUnitPriceMinor;
  final bool isFullTank;
  final String paidBy;
  final String? stationOrVendor;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ExpenseRow({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    if (!nullToAbsent || shiftId != null) {
      map['shift_id'] = Variable<String>(shiftId);
    }
    map['category'] = Variable<String>(category);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    if (!nullToAbsent || odometerKm != null) {
      map['odometer_km'] = Variable<int>(odometerKm);
    }
    if (!nullToAbsent || fuelQuantityMilliUnits != null) {
      map['fuel_quantity_milli_units'] = Variable<int>(fuelQuantityMilliUnits);
    }
    if (!nullToAbsent || fuelUnitPriceMinor != null) {
      map['fuel_unit_price_minor'] = Variable<int>(fuelUnitPriceMinor);
    }
    map['is_full_tank'] = Variable<bool>(isFullTank);
    map['paid_by'] = Variable<String>(paidBy);
    if (!nullToAbsent || stationOrVendor != null) {
      map['station_or_vendor'] = Variable<String>(stationOrVendor);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      shiftId: shiftId == null && nullToAbsent
          ? const Value.absent()
          : Value(shiftId),
      category: Value(category),
      amountMinor: Value(amountMinor),
      occurredAt: Value(occurredAt),
      odometerKm: odometerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(odometerKm),
      fuelQuantityMilliUnits: fuelQuantityMilliUnits == null && nullToAbsent
          ? const Value.absent()
          : Value(fuelQuantityMilliUnits),
      fuelUnitPriceMinor: fuelUnitPriceMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(fuelUnitPriceMinor),
      isFullTank: Value(isFullTank),
      paidBy: Value(paidBy),
      stationOrVendor: stationOrVendor == null && nullToAbsent
          ? const Value.absent()
          : Value(stationOrVendor),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExpenseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      shiftId: serializer.fromJson<String?>(json['shiftId']),
      category: serializer.fromJson<String>(json['category']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      odometerKm: serializer.fromJson<int?>(json['odometerKm']),
      fuelQuantityMilliUnits: serializer.fromJson<int?>(
        json['fuelQuantityMilliUnits'],
      ),
      fuelUnitPriceMinor: serializer.fromJson<int?>(json['fuelUnitPriceMinor']),
      isFullTank: serializer.fromJson<bool>(json['isFullTank']),
      paidBy: serializer.fromJson<String>(json['paidBy']),
      stationOrVendor: serializer.fromJson<String?>(json['stationOrVendor']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'shiftId': serializer.toJson<String?>(shiftId),
      'category': serializer.toJson<String>(category),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'odometerKm': serializer.toJson<int?>(odometerKm),
      'fuelQuantityMilliUnits': serializer.toJson<int?>(fuelQuantityMilliUnits),
      'fuelUnitPriceMinor': serializer.toJson<int?>(fuelUnitPriceMinor),
      'isFullTank': serializer.toJson<bool>(isFullTank),
      'paidBy': serializer.toJson<String>(paidBy),
      'stationOrVendor': serializer.toJson<String?>(stationOrVendor),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ExpenseRow copyWith({
    String? id,
    String? vehicleId,
    Value<String?> shiftId = const Value.absent(),
    String? category,
    int? amountMinor,
    DateTime? occurredAt,
    Value<int?> odometerKm = const Value.absent(),
    Value<int?> fuelQuantityMilliUnits = const Value.absent(),
    Value<int?> fuelUnitPriceMinor = const Value.absent(),
    bool? isFullTank,
    String? paidBy,
    Value<String?> stationOrVendor = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ExpenseRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    shiftId: shiftId.present ? shiftId.value : this.shiftId,
    category: category ?? this.category,
    amountMinor: amountMinor ?? this.amountMinor,
    occurredAt: occurredAt ?? this.occurredAt,
    odometerKm: odometerKm.present ? odometerKm.value : this.odometerKm,
    fuelQuantityMilliUnits: fuelQuantityMilliUnits.present
        ? fuelQuantityMilliUnits.value
        : this.fuelQuantityMilliUnits,
    fuelUnitPriceMinor: fuelUnitPriceMinor.present
        ? fuelUnitPriceMinor.value
        : this.fuelUnitPriceMinor,
    isFullTank: isFullTank ?? this.isFullTank,
    paidBy: paidBy ?? this.paidBy,
    stationOrVendor: stationOrVendor.present
        ? stationOrVendor.value
        : this.stationOrVendor,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ExpenseRow copyWithCompanion(ExpensesCompanion data) {
    return ExpenseRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      shiftId: data.shiftId.present ? data.shiftId.value : this.shiftId,
      category: data.category.present ? data.category.value : this.category,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      odometerKm: data.odometerKm.present
          ? data.odometerKm.value
          : this.odometerKm,
      fuelQuantityMilliUnits: data.fuelQuantityMilliUnits.present
          ? data.fuelQuantityMilliUnits.value
          : this.fuelQuantityMilliUnits,
      fuelUnitPriceMinor: data.fuelUnitPriceMinor.present
          ? data.fuelUnitPriceMinor.value
          : this.fuelUnitPriceMinor,
      isFullTank: data.isFullTank.present
          ? data.isFullTank.value
          : this.isFullTank,
      paidBy: data.paidBy.present ? data.paidBy.value : this.paidBy,
      stationOrVendor: data.stationOrVendor.present
          ? data.stationOrVendor.value
          : this.stationOrVendor,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('shiftId: $shiftId, ')
          ..write('category: $category, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('fuelQuantityMilliUnits: $fuelQuantityMilliUnits, ')
          ..write('fuelUnitPriceMinor: $fuelUnitPriceMinor, ')
          ..write('isFullTank: $isFullTank, ')
          ..write('paidBy: $paidBy, ')
          ..write('stationOrVendor: $stationOrVendor, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.shiftId == this.shiftId &&
          other.category == this.category &&
          other.amountMinor == this.amountMinor &&
          other.occurredAt == this.occurredAt &&
          other.odometerKm == this.odometerKm &&
          other.fuelQuantityMilliUnits == this.fuelQuantityMilliUnits &&
          other.fuelUnitPriceMinor == this.fuelUnitPriceMinor &&
          other.isFullTank == this.isFullTank &&
          other.paidBy == this.paidBy &&
          other.stationOrVendor == this.stationOrVendor &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExpensesCompanion extends UpdateCompanion<ExpenseRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String?> shiftId;
  final Value<String> category;
  final Value<int> amountMinor;
  final Value<DateTime> occurredAt;
  final Value<int?> odometerKm;
  final Value<int?> fuelQuantityMilliUnits;
  final Value<int?> fuelUnitPriceMinor;
  final Value<bool> isFullTank;
  final Value<String> paidBy;
  final Value<String?> stationOrVendor;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.shiftId = const Value.absent(),
    this.category = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.odometerKm = const Value.absent(),
    this.fuelQuantityMilliUnits = const Value.absent(),
    this.fuelUnitPriceMinor = const Value.absent(),
    this.isFullTank = const Value.absent(),
    this.paidBy = const Value.absent(),
    this.stationOrVendor = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpensesCompanion.insert({
    required String id,
    required String vehicleId,
    this.shiftId = const Value.absent(),
    required String category,
    required int amountMinor,
    required DateTime occurredAt,
    this.odometerKm = const Value.absent(),
    this.fuelQuantityMilliUnits = const Value.absent(),
    this.fuelUnitPriceMinor = const Value.absent(),
    this.isFullTank = const Value.absent(),
    this.paidBy = const Value.absent(),
    this.stationOrVendor = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       category = Value(category),
       amountMinor = Value(amountMinor),
       occurredAt = Value(occurredAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExpenseRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? shiftId,
    Expression<String>? category,
    Expression<int>? amountMinor,
    Expression<DateTime>? occurredAt,
    Expression<int>? odometerKm,
    Expression<int>? fuelQuantityMilliUnits,
    Expression<int>? fuelUnitPriceMinor,
    Expression<bool>? isFullTank,
    Expression<String>? paidBy,
    Expression<String>? stationOrVendor,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (shiftId != null) 'shift_id': shiftId,
      if (category != null) 'category': category,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (odometerKm != null) 'odometer_km': odometerKm,
      if (fuelQuantityMilliUnits != null)
        'fuel_quantity_milli_units': fuelQuantityMilliUnits,
      if (fuelUnitPriceMinor != null)
        'fuel_unit_price_minor': fuelUnitPriceMinor,
      if (isFullTank != null) 'is_full_tank': isFullTank,
      if (paidBy != null) 'paid_by': paidBy,
      if (stationOrVendor != null) 'station_or_vendor': stationOrVendor,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpensesCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String?>? shiftId,
    Value<String>? category,
    Value<int>? amountMinor,
    Value<DateTime>? occurredAt,
    Value<int?>? odometerKm,
    Value<int?>? fuelQuantityMilliUnits,
    Value<int?>? fuelUnitPriceMinor,
    Value<bool>? isFullTank,
    Value<String>? paidBy,
    Value<String?>? stationOrVendor,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ExpensesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      shiftId: shiftId ?? this.shiftId,
      category: category ?? this.category,
      amountMinor: amountMinor ?? this.amountMinor,
      occurredAt: occurredAt ?? this.occurredAt,
      odometerKm: odometerKm ?? this.odometerKm,
      fuelQuantityMilliUnits:
          fuelQuantityMilliUnits ?? this.fuelQuantityMilliUnits,
      fuelUnitPriceMinor: fuelUnitPriceMinor ?? this.fuelUnitPriceMinor,
      isFullTank: isFullTank ?? this.isFullTank,
      paidBy: paidBy ?? this.paidBy,
      stationOrVendor: stationOrVendor ?? this.stationOrVendor,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (shiftId.present) {
      map['shift_id'] = Variable<String>(shiftId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (odometerKm.present) {
      map['odometer_km'] = Variable<int>(odometerKm.value);
    }
    if (fuelQuantityMilliUnits.present) {
      map['fuel_quantity_milli_units'] = Variable<int>(
        fuelQuantityMilliUnits.value,
      );
    }
    if (fuelUnitPriceMinor.present) {
      map['fuel_unit_price_minor'] = Variable<int>(fuelUnitPriceMinor.value);
    }
    if (isFullTank.present) {
      map['is_full_tank'] = Variable<bool>(isFullTank.value);
    }
    if (paidBy.present) {
      map['paid_by'] = Variable<String>(paidBy.value);
    }
    if (stationOrVendor.present) {
      map['station_or_vendor'] = Variable<String>(stationOrVendor.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('shiftId: $shiftId, ')
          ..write('category: $category, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('fuelQuantityMilliUnits: $fuelQuantityMilliUnits, ')
          ..write('fuelUnitPriceMinor: $fuelUnitPriceMinor, ')
          ..write('isFullTank: $isFullTank, ')
          ..write('paidBy: $paidBy, ')
          ..write('stationOrVendor: $stationOrVendor, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTable extends AppPreferences
    with TableInfo<$AppPreferencesTable, AppPreferenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('default'),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('system'),
  );
  static const VerificationMeta _localeCodeMeta = const VerificationMeta(
    'localeCode',
  );
  @override
  late final GeneratedColumn<String> localeCode = GeneratedColumn<String>(
    'locale_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant<String>('system'),
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themeMode,
    localeCode,
    lastBackupAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppPreferenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('locale_code')) {
      context.handle(
        _localeCodeMeta,
        localeCode.isAcceptableOrUnknown(data['locale_code']!, _localeCodeMeta),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppPreferenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreferenceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      localeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale_code'],
      )!,
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppPreferencesTable createAlias(String alias) {
    return $AppPreferencesTable(attachedDatabase, alias);
  }
}

class AppPreferenceRow extends DataClass
    implements Insertable<AppPreferenceRow> {
  final String id;
  final String themeMode;
  final String localeCode;
  final DateTime? lastBackupAt;
  final DateTime updatedAt;
  const AppPreferenceRow({
    required this.id,
    required this.themeMode,
    required this.localeCode,
    this.lastBackupAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['theme_mode'] = Variable<String>(themeMode);
    map['locale_code'] = Variable<String>(localeCode);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppPreferencesCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesCompanion(
      id: Value(id),
      themeMode: Value(themeMode),
      localeCode: Value(localeCode),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppPreferenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreferenceRow(
      id: serializer.fromJson<String>(json['id']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      localeCode: serializer.fromJson<String>(json['localeCode']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'themeMode': serializer.toJson<String>(themeMode),
      'localeCode': serializer.toJson<String>(localeCode),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppPreferenceRow copyWith({
    String? id,
    String? themeMode,
    String? localeCode,
    Value<DateTime?> lastBackupAt = const Value.absent(),
    DateTime? updatedAt,
  }) => AppPreferenceRow(
    id: id ?? this.id,
    themeMode: themeMode ?? this.themeMode,
    localeCode: localeCode ?? this.localeCode,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppPreferenceRow copyWithCompanion(AppPreferencesCompanion data) {
    return AppPreferenceRow(
      id: data.id.present ? data.id.value : this.id,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      localeCode: data.localeCode.present
          ? data.localeCode.value
          : this.localeCode,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferenceRow(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('localeCode: $localeCode, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, themeMode, localeCode, lastBackupAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreferenceRow &&
          other.id == this.id &&
          other.themeMode == this.themeMode &&
          other.localeCode == this.localeCode &&
          other.lastBackupAt == this.lastBackupAt &&
          other.updatedAt == this.updatedAt);
}

class AppPreferencesCompanion extends UpdateCompanion<AppPreferenceRow> {
  final Value<String> id;
  final Value<String> themeMode;
  final Value<String> localeCode;
  final Value<DateTime?> lastBackupAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppPreferencesCompanion({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppPreferencesCompanion.insert({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : updatedAt = Value(updatedAt);
  static Insertable<AppPreferenceRow> custom({
    Expression<String>? id,
    Expression<String>? themeMode,
    Expression<String>? localeCode,
    Expression<DateTime>? lastBackupAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (themeMode != null) 'theme_mode': themeMode,
      if (localeCode != null) 'locale_code': localeCode,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppPreferencesCompanion copyWith({
    Value<String>? id,
    Value<String>? themeMode,
    Value<String>? localeCode,
    Value<DateTime?>? lastBackupAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppPreferencesCompanion(
      id: id ?? this.id,
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (localeCode.present) {
      map['locale_code'] = Variable<String>(localeCode.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('localeCode: $localeCode, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VehicleProfilesTable vehicleProfiles = $VehicleProfilesTable(
    this,
  );
  late final $ShiftsTable shifts = $ShiftsTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $AppPreferencesTable appPreferences = $AppPreferencesTable(this);
  late final Index idxShiftsStartedAt = Index(
    'idx_shifts_started_at',
    'CREATE INDEX idx_shifts_started_at ON shifts (started_at)',
  );
  late final Index idxShiftsVehicleStatus = Index(
    'idx_shifts_vehicle_status',
    'CREATE INDEX idx_shifts_vehicle_status ON shifts (vehicle_id, status)',
  );
  late final Index idxExpensesOccurredAt = Index(
    'idx_expenses_occurred_at',
    'CREATE INDEX idx_expenses_occurred_at ON expenses (occurred_at)',
  );
  late final Index idxExpensesShiftId = Index(
    'idx_expenses_shift_id',
    'CREATE INDEX idx_expenses_shift_id ON expenses (shift_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    vehicleProfiles,
    shifts,
    expenses,
    appPreferences,
    idxShiftsStartedAt,
    idxShiftsVehicleStatus,
    idxExpensesOccurredAt,
    idxExpensesShiftId,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicle_profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('shifts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicle_profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('expenses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'shifts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('expenses', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$VehicleProfilesTableCreateCompanionBuilder =
    VehicleProfilesCompanion Function({
      required String id,
      required String name,
      Value<String?> plate,
      Value<String> driverName,
      Value<String> ownerName,
      Value<String> currencyCode,
      Value<String> currencySymbol,
      Value<String> fuelUnit,
      Value<String> splitMode,
      Value<int> ownerShareBps,
      Value<int> fixedDailyQuotaMinor,
      Value<int> currentOdometerKm,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$VehicleProfilesTableUpdateCompanionBuilder =
    VehicleProfilesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> plate,
      Value<String> driverName,
      Value<String> ownerName,
      Value<String> currencyCode,
      Value<String> currencySymbol,
      Value<String> fuelUnit,
      Value<String> splitMode,
      Value<int> ownerShareBps,
      Value<int> fixedDailyQuotaMinor,
      Value<int> currentOdometerKm,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$VehicleProfilesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VehicleProfilesTable,
          VehicleProfileRow
        > {
  $$VehicleProfilesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ShiftsTable, List<ShiftRow>> _shiftsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.shifts,
    aliasName: 'vehicle_profiles__id__shifts__vehicle_id',
  );

  $$ShiftsTableProcessedTableManager get shiftsRefs {
    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_shiftsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExpensesTable, List<ExpenseRow>>
  _expensesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.expenses,
    aliasName: 'vehicle_profiles__id__expenses__vehicle_id',
  );

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager(
      $_db,
      $_db.expenses,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehicleProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleProfilesTable> {
  $$VehicleProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelUnit => $composableBuilder(
    column: $table.fuelUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get splitMode => $composableBuilder(
    column: $table.splitMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ownerShareBps => $composableBuilder(
    column: $table.ownerShareBps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedDailyQuotaMinor => $composableBuilder(
    column: $table.fixedDailyQuotaMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentOdometerKm => $composableBuilder(
    column: $table.currentOdometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> shiftsRefs(
    Expression<bool> Function($$ShiftsTableFilterComposer f) f,
  ) {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> expensesRefs(
    Expression<bool> Function($$ExpensesTableFilterComposer f) f,
  ) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableFilterComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehicleProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleProfilesTable> {
  $$VehicleProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelUnit => $composableBuilder(
    column: $table.fuelUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get splitMode => $composableBuilder(
    column: $table.splitMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ownerShareBps => $composableBuilder(
    column: $table.ownerShareBps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedDailyQuotaMinor => $composableBuilder(
    column: $table.fixedDailyQuotaMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentOdometerKm => $composableBuilder(
    column: $table.currentOdometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehicleProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleProfilesTable> {
  $$VehicleProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);

  GeneratedColumn<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fuelUnit =>
      $composableBuilder(column: $table.fuelUnit, builder: (column) => column);

  GeneratedColumn<String> get splitMode =>
      $composableBuilder(column: $table.splitMode, builder: (column) => column);

  GeneratedColumn<int> get ownerShareBps => $composableBuilder(
    column: $table.ownerShareBps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedDailyQuotaMinor => $composableBuilder(
    column: $table.fixedDailyQuotaMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentOdometerKm => $composableBuilder(
    column: $table.currentOdometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> shiftsRefs<T extends Object>(
    Expression<T> Function($$ShiftsTableAnnotationComposer a) f,
  ) {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> expensesRefs<T extends Object>(
    Expression<T> Function($$ExpensesTableAnnotationComposer a) f,
  ) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehicleProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleProfilesTable,
          VehicleProfileRow,
          $$VehicleProfilesTableFilterComposer,
          $$VehicleProfilesTableOrderingComposer,
          $$VehicleProfilesTableAnnotationComposer,
          $$VehicleProfilesTableCreateCompanionBuilder,
          $$VehicleProfilesTableUpdateCompanionBuilder,
          (VehicleProfileRow, $$VehicleProfilesTableReferences),
          VehicleProfileRow,
          PrefetchHooks Function({bool shiftsRefs, bool expensesRefs})
        > {
  $$VehicleProfilesTableTableManager(
    _$AppDatabase db,
    $VehicleProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> plate = const Value.absent(),
                Value<String> driverName = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<String> fuelUnit = const Value.absent(),
                Value<String> splitMode = const Value.absent(),
                Value<int> ownerShareBps = const Value.absent(),
                Value<int> fixedDailyQuotaMinor = const Value.absent(),
                Value<int> currentOdometerKm = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleProfilesCompanion(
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
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> plate = const Value.absent(),
                Value<String> driverName = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<String> fuelUnit = const Value.absent(),
                Value<String> splitMode = const Value.absent(),
                Value<int> ownerShareBps = const Value.absent(),
                Value<int> fixedDailyQuotaMinor = const Value.absent(),
                Value<int> currentOdometerKm = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VehicleProfilesCompanion.insert(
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
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehicleProfilesTable, VehicleProfileRow>(table),
                  $$VehicleProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({shiftsRefs = false, expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (shiftsRefs) db.shifts,
                if (expensesRefs) db.expenses,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (shiftsRefs)
                    await $_getPrefetchedDataByColumns<
                      VehicleProfileRow,
                      $VehicleProfilesTable,
                      ShiftRow,
                      $ShiftsTable
                    >(
                      currentTable: table,
                      referencedTable: $$VehicleProfilesTableReferences
                          ._shiftsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$VehicleProfilesTableReferences(
                            db,
                            table,
                            p0,
                          ).shiftsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'vehicle_id',
                      typedResults: items,
                    ),
                  if (expensesRefs)
                    await $_getPrefetchedDataByColumns<
                      VehicleProfileRow,
                      $VehicleProfilesTable,
                      ExpenseRow,
                      $ExpensesTable
                    >(
                      currentTable: table,
                      referencedTable: $$VehicleProfilesTableReferences
                          ._expensesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$VehicleProfilesTableReferences(
                            db,
                            table,
                            p0,
                          ).expensesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'vehicle_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$VehicleProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleProfilesTable,
      VehicleProfileRow,
      $$VehicleProfilesTableFilterComposer,
      $$VehicleProfilesTableOrderingComposer,
      $$VehicleProfilesTableAnnotationComposer,
      $$VehicleProfilesTableCreateCompanionBuilder,
      $$VehicleProfilesTableUpdateCompanionBuilder,
      (VehicleProfileRow, $$VehicleProfilesTableReferences),
      VehicleProfileRow,
      PrefetchHooks Function({bool shiftsRefs, bool expensesRefs})
    >;
typedef $$ShiftsTableCreateCompanionBuilder = ShiftsCompanion Function({
  required String id,
  required String vehicleId,
  required String status,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  required int startOdometerKm,
  Value<int?> endOdometerKm,
  Value<int> grossEarningsMinor,
  Value<int> cashEarningsMinor,
  Value<int> digitalEarningsMinor,
  Value<int> tipsMinor,
  Value<int?> tripsCount,
  Value<String> platform,
  Value<String?> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$ShiftsTableUpdateCompanionBuilder = ShiftsCompanion Function({
  Value<String> id,
  Value<String> vehicleId,
  Value<String> status,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<int> startOdometerKm,
  Value<int?> endOdometerKm,
  Value<int> grossEarningsMinor,
  Value<int> cashEarningsMinor,
  Value<int> digitalEarningsMinor,
  Value<int> tipsMinor,
  Value<int?> tripsCount,
  Value<String> platform,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$ShiftsTableReferences
    extends BaseReferences<_$AppDatabase, $ShiftsTable, ShiftRow> {
  $$ShiftsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehicleProfilesTable _vehicleIdTable(_$AppDatabase db) => db
      .vehicleProfiles
      .createAlias('shifts__vehicle_id__vehicle_profiles__id');

  $$VehicleProfilesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehicleProfilesTableTableManager(
      $_db,
      $_db.vehicleProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ExpensesTable, List<ExpenseRow>>
  _expensesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.expenses,
    aliasName: 'shifts__id__expenses__shift_id',
  );

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager(
      $_db,
      $_db.expenses,
    ).filter((f) => f.shiftId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ShiftsTableFilterComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startOdometerKm => $composableBuilder(
    column: $table.startOdometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endOdometerKm => $composableBuilder(
    column: $table.endOdometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossEarningsMinor => $composableBuilder(
    column: $table.grossEarningsMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cashEarningsMinor => $composableBuilder(
    column: $table.cashEarningsMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get digitalEarningsMinor => $composableBuilder(
    column: $table.digitalEarningsMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipsMinor => $composableBuilder(
    column: $table.tipsMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tripsCount => $composableBuilder(
    column: $table.tripsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehicleProfilesTableFilterComposer get vehicleId {
    final $$VehicleProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicleProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleProfilesTableFilterComposer(
            $db: $db,
            $table: $db.vehicleProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> expensesRefs(
    Expression<bool> Function($$ExpensesTableFilterComposer f) f,
  ) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableFilterComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ShiftsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startOdometerKm => $composableBuilder(
    column: $table.startOdometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endOdometerKm => $composableBuilder(
    column: $table.endOdometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossEarningsMinor => $composableBuilder(
    column: $table.grossEarningsMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cashEarningsMinor => $composableBuilder(
    column: $table.cashEarningsMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get digitalEarningsMinor => $composableBuilder(
    column: $table.digitalEarningsMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipsMinor => $composableBuilder(
    column: $table.tipsMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tripsCount => $composableBuilder(
    column: $table.tripsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehicleProfilesTableOrderingComposer get vehicleId {
    final $$VehicleProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicleProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicleProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get startOdometerKm => $composableBuilder(
    column: $table.startOdometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endOdometerKm => $composableBuilder(
    column: $table.endOdometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grossEarningsMinor => $composableBuilder(
    column: $table.grossEarningsMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cashEarningsMinor => $composableBuilder(
    column: $table.cashEarningsMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get digitalEarningsMinor => $composableBuilder(
    column: $table.digitalEarningsMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tipsMinor =>
      $composableBuilder(column: $table.tipsMinor, builder: (column) => column);

  GeneratedColumn<int> get tripsCount => $composableBuilder(
    column: $table.tripsCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$VehicleProfilesTableAnnotationComposer get vehicleId {
    final $$VehicleProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicleProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicleProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> expensesRefs<T extends Object>(
    Expression<T> Function($$ExpensesTableAnnotationComposer a) f,
  ) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ShiftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShiftsTable,
          ShiftRow,
          $$ShiftsTableFilterComposer,
          $$ShiftsTableOrderingComposer,
          $$ShiftsTableAnnotationComposer,
          $$ShiftsTableCreateCompanionBuilder,
          $$ShiftsTableUpdateCompanionBuilder,
          (ShiftRow, $$ShiftsTableReferences),
          ShiftRow,
          PrefetchHooks Function({bool vehicleId, bool expensesRefs})
        > {
  $$ShiftsTableTableManager(_$AppDatabase db, $ShiftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<int> startOdometerKm = const Value.absent(),
                Value<int?> endOdometerKm = const Value.absent(),
                Value<int> grossEarningsMinor = const Value.absent(),
                Value<int> cashEarningsMinor = const Value.absent(),
                Value<int> digitalEarningsMinor = const Value.absent(),
                Value<int> tipsMinor = const Value.absent(),
                Value<int?> tripsCount = const Value.absent(),
                Value<String> platform = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion(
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
                platform: platform,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String status,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                required int startOdometerKm,
                Value<int?> endOdometerKm = const Value.absent(),
                Value<int> grossEarningsMinor = const Value.absent(),
                Value<int> cashEarningsMinor = const Value.absent(),
                Value<int> digitalEarningsMinor = const Value.absent(),
                Value<int> tipsMinor = const Value.absent(),
                Value<int?> tripsCount = const Value.absent(),
                Value<String> platform = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion.insert(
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
                platform: platform,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShiftsTable, ShiftRow>(table),
                  $$ShiftsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false, expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (expensesRefs) db.expenses],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$ShiftsTableReferences
                            ._vehicleIdTable(db),
                        referencedColumn: $$ShiftsTableReferences
                            ._vehicleIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (expensesRefs)
                    await $_getPrefetchedDataByColumns<
                      ShiftRow,
                      $ShiftsTable,
                      ExpenseRow,
                      $ExpensesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ShiftsTableReferences
                          ._expensesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ShiftsTableReferences(db, table, p0).expensesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'shift_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ShiftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShiftsTable,
      ShiftRow,
      $$ShiftsTableFilterComposer,
      $$ShiftsTableOrderingComposer,
      $$ShiftsTableAnnotationComposer,
      $$ShiftsTableCreateCompanionBuilder,
      $$ShiftsTableUpdateCompanionBuilder,
      (ShiftRow, $$ShiftsTableReferences),
      ShiftRow,
      PrefetchHooks Function({bool vehicleId, bool expensesRefs})
    >;
typedef $$ExpensesTableCreateCompanionBuilder = ExpensesCompanion Function({
  required String id,
  required String vehicleId,
  Value<String?> shiftId,
  required String category,
  required int amountMinor,
  required DateTime occurredAt,
  Value<int?> odometerKm,
  Value<int?> fuelQuantityMilliUnits,
  Value<int?> fuelUnitPriceMinor,
  Value<bool> isFullTank,
  Value<String> paidBy,
  Value<String?> stationOrVendor,
  Value<String?> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$ExpensesTableUpdateCompanionBuilder = ExpensesCompanion Function({
  Value<String> id,
  Value<String> vehicleId,
  Value<String?> shiftId,
  Value<String> category,
  Value<int> amountMinor,
  Value<DateTime> occurredAt,
  Value<int?> odometerKm,
  Value<int?> fuelQuantityMilliUnits,
  Value<int?> fuelUnitPriceMinor,
  Value<bool> isFullTank,
  Value<String> paidBy,
  Value<String?> stationOrVendor,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$ExpensesTableReferences
    extends BaseReferences<_$AppDatabase, $ExpensesTable, ExpenseRow> {
  $$ExpensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehicleProfilesTable _vehicleIdTable(_$AppDatabase db) => db
      .vehicleProfiles
      .createAlias('expenses__vehicle_id__vehicle_profiles__id');

  $$VehicleProfilesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehicleProfilesTableTableManager(
      $_db,
      $_db.vehicleProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ShiftsTable _shiftIdTable(_$AppDatabase db) =>
      db.shifts.createAlias('expenses__shift_id__shifts__id');

  $$ShiftsTableProcessedTableManager? get shiftId {
    final $_column = $_itemColumn<String>('shift_id');
    if ($_column == null) return null;
    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shiftIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerKm => $composableBuilder(
    column: $table.odometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fuelQuantityMilliUnits => $composableBuilder(
    column: $table.fuelQuantityMilliUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fuelUnitPriceMinor => $composableBuilder(
    column: $table.fuelUnitPriceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paidBy => $composableBuilder(
    column: $table.paidBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stationOrVendor => $composableBuilder(
    column: $table.stationOrVendor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehicleProfilesTableFilterComposer get vehicleId {
    final $$VehicleProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicleProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleProfilesTableFilterComposer(
            $db: $db,
            $table: $db.vehicleProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShiftsTableFilterComposer get shiftId {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerKm => $composableBuilder(
    column: $table.odometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fuelQuantityMilliUnits => $composableBuilder(
    column: $table.fuelQuantityMilliUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fuelUnitPriceMinor => $composableBuilder(
    column: $table.fuelUnitPriceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paidBy => $composableBuilder(
    column: $table.paidBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stationOrVendor => $composableBuilder(
    column: $table.stationOrVendor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehicleProfilesTableOrderingComposer get vehicleId {
    final $$VehicleProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicleProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicleProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShiftsTableOrderingComposer get shiftId {
    final $$ShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerKm => $composableBuilder(
    column: $table.odometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fuelQuantityMilliUnits => $composableBuilder(
    column: $table.fuelQuantityMilliUnits,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fuelUnitPriceMinor => $composableBuilder(
    column: $table.fuelUnitPriceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paidBy =>
      $composableBuilder(column: $table.paidBy, builder: (column) => column);

  GeneratedColumn<String> get stationOrVendor => $composableBuilder(
    column: $table.stationOrVendor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$VehicleProfilesTableAnnotationComposer get vehicleId {
    final $$VehicleProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicleProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicleProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShiftsTableAnnotationComposer get shiftId {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTable,
          ExpenseRow,
          $$ExpensesTableFilterComposer,
          $$ExpensesTableOrderingComposer,
          $$ExpensesTableAnnotationComposer,
          $$ExpensesTableCreateCompanionBuilder,
          $$ExpensesTableUpdateCompanionBuilder,
          (ExpenseRow, $$ExpensesTableReferences),
          ExpenseRow,
          PrefetchHooks Function({bool vehicleId, bool shiftId})
        > {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String?> shiftId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<int?> odometerKm = const Value.absent(),
                Value<int?> fuelQuantityMilliUnits = const Value.absent(),
                Value<int?> fuelUnitPriceMinor = const Value.absent(),
                Value<bool> isFullTank = const Value.absent(),
                Value<String> paidBy = const Value.absent(),
                Value<String?> stationOrVendor = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion(
                id: id,
                vehicleId: vehicleId,
                shiftId: shiftId,
                category: category,
                amountMinor: amountMinor,
                occurredAt: occurredAt,
                odometerKm: odometerKm,
                fuelQuantityMilliUnits: fuelQuantityMilliUnits,
                fuelUnitPriceMinor: fuelUnitPriceMinor,
                isFullTank: isFullTank,
                paidBy: paidBy,
                stationOrVendor: stationOrVendor,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                Value<String?> shiftId = const Value.absent(),
                required String category,
                required int amountMinor,
                required DateTime occurredAt,
                Value<int?> odometerKm = const Value.absent(),
                Value<int?> fuelQuantityMilliUnits = const Value.absent(),
                Value<int?> fuelUnitPriceMinor = const Value.absent(),
                Value<bool> isFullTank = const Value.absent(),
                Value<String> paidBy = const Value.absent(),
                Value<String?> stationOrVendor = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                shiftId: shiftId,
                category: category,
                amountMinor: amountMinor,
                occurredAt: occurredAt,
                odometerKm: odometerKm,
                fuelQuantityMilliUnits: fuelQuantityMilliUnits,
                fuelUnitPriceMinor: fuelUnitPriceMinor,
                isFullTank: isFullTank,
                paidBy: paidBy,
                stationOrVendor: stationOrVendor,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpensesTable, ExpenseRow>(table),
                  $$ExpensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false, shiftId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$ExpensesTableReferences
                            ._vehicleIdTable(db),
                        referencedColumn: $$ExpensesTableReferences
                            ._vehicleIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (shiftId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.shiftId,
                        referencedTable: $$ExpensesTableReferences
                            ._shiftIdTable(db),
                        referencedColumn: $$ExpensesTableReferences
                            ._shiftIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTable,
      ExpenseRow,
      $$ExpensesTableFilterComposer,
      $$ExpensesTableOrderingComposer,
      $$ExpensesTableAnnotationComposer,
      $$ExpensesTableCreateCompanionBuilder,
      $$ExpensesTableUpdateCompanionBuilder,
      (ExpenseRow, $$ExpensesTableReferences),
      ExpenseRow,
      PrefetchHooks Function({bool vehicleId, bool shiftId})
    >;
typedef $$AppPreferencesTableCreateCompanionBuilder =
    AppPreferencesCompanion Function({
      Value<String> id,
      Value<String> themeMode,
      Value<String> localeCode,
      Value<DateTime?> lastBackupAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AppPreferencesTableUpdateCompanionBuilder =
    AppPreferencesCompanion Function({
      Value<String> id,
      Value<String> themeMode,
      Value<String> localeCode,
      Value<DateTime?> lastBackupAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AppPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppPreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppPreferencesTable,
          AppPreferenceRow,
          $$AppPreferencesTableFilterComposer,
          $$AppPreferencesTableOrderingComposer,
          $$AppPreferencesTableAnnotationComposer,
          $$AppPreferencesTableCreateCompanionBuilder,
          $$AppPreferencesTableUpdateCompanionBuilder,
          (
            AppPreferenceRow,
            BaseReferences<
              _$AppDatabase,
              $AppPreferencesTable,
              AppPreferenceRow
            >,
          ),
          AppPreferenceRow,
          PrefetchHooks Function()
        > {
  $$AppPreferencesTableTableManager(
    _$AppDatabase db,
    $AppPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> localeCode = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppPreferencesCompanion(
                id: id,
                themeMode: themeMode,
                localeCode: localeCode,
                lastBackupAt: lastBackupAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> localeCode = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppPreferencesCompanion.insert(
                id: id,
                themeMode: themeMode,
                localeCode: localeCode,
                lastBackupAt: lastBackupAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppPreferencesTable, AppPreferenceRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppPreferencesTable,
                    AppPreferenceRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppPreferencesTable,
      AppPreferenceRow,
      $$AppPreferencesTableFilterComposer,
      $$AppPreferencesTableOrderingComposer,
      $$AppPreferencesTableAnnotationComposer,
      $$AppPreferencesTableCreateCompanionBuilder,
      $$AppPreferencesTableUpdateCompanionBuilder,
      (
        AppPreferenceRow,
        BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreferenceRow>,
      ),
      AppPreferenceRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VehicleProfilesTableTableManager get vehicleProfiles =>
      $$VehicleProfilesTableTableManager(_db, _db.vehicleProfiles);
  $$ShiftsTableTableManager get shifts =>
      $$ShiftsTableTableManager(_db, _db.shifts);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$AppPreferencesTableTableManager get appPreferences =>
      $$AppPreferencesTableTableManager(_db, _db.appPreferences);
}
