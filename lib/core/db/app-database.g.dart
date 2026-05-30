// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app-database.dart';

// ignore_for_file: type=lint
class $LunarMonthsTable extends LunarMonths
    with TableInfo<$LunarMonthsTable, LunarMonth> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LunarMonthsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _lunarYearMeta = const VerificationMeta(
    'lunarYear',
  );
  @override
  late final GeneratedColumn<int> lunarYear = GeneratedColumn<int>(
    'lunar_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lunarMonthMeta = const VerificationMeta(
    'lunarMonth',
  );
  @override
  late final GeneratedColumn<int> lunarMonth = GeneratedColumn<int>(
    'lunar_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isLeapMeta = const VerificationMeta('isLeap');
  @override
  late final GeneratedColumn<bool> isLeap = GeneratedColumn<bool>(
    'is_leap',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_leap" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _startJdnMeta = const VerificationMeta(
    'startJdn',
  );
  @override
  late final GeneratedColumn<int> startJdn = GeneratedColumn<int>(
    'start_jdn',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayCountMeta = const VerificationMeta(
    'dayCount',
  );
  @override
  late final GeneratedColumn<int> dayCount = GeneratedColumn<int>(
    'day_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lunarYear,
    lunarMonth,
    isLeap,
    startJdn,
    dayCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lunar_months';
  @override
  VerificationContext validateIntegrity(
    Insertable<LunarMonth> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('lunar_year')) {
      context.handle(
        _lunarYearMeta,
        lunarYear.isAcceptableOrUnknown(data['lunar_year']!, _lunarYearMeta),
      );
    } else if (isInserting) {
      context.missing(_lunarYearMeta);
    }
    if (data.containsKey('lunar_month')) {
      context.handle(
        _lunarMonthMeta,
        lunarMonth.isAcceptableOrUnknown(data['lunar_month']!, _lunarMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_lunarMonthMeta);
    }
    if (data.containsKey('is_leap')) {
      context.handle(
        _isLeapMeta,
        isLeap.isAcceptableOrUnknown(data['is_leap']!, _isLeapMeta),
      );
    }
    if (data.containsKey('start_jdn')) {
      context.handle(
        _startJdnMeta,
        startJdn.isAcceptableOrUnknown(data['start_jdn']!, _startJdnMeta),
      );
    } else if (isInserting) {
      context.missing(_startJdnMeta);
    }
    if (data.containsKey('day_count')) {
      context.handle(
        _dayCountMeta,
        dayCount.isAcceptableOrUnknown(data['day_count']!, _dayCountMeta),
      );
    } else if (isInserting) {
      context.missing(_dayCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {lunarYear, lunarMonth, isLeap},
  ];
  @override
  LunarMonth map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LunarMonth(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lunarYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lunar_year'],
      )!,
      lunarMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lunar_month'],
      )!,
      isLeap: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_leap'],
      )!,
      startJdn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_jdn'],
      )!,
      dayCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_count'],
      )!,
    );
  }

  @override
  $LunarMonthsTable createAlias(String alias) {
    return $LunarMonthsTable(attachedDatabase, alias);
  }
}

class LunarMonth extends DataClass implements Insertable<LunarMonth> {
  final int id;
  final int lunarYear;
  final int lunarMonth;
  final bool isLeap;

  /// Julian Day Number of the first day (mùng 1) of this lunar month.
  final int startJdn;

  /// Number of days in this lunar month (29 or 30).
  final int dayCount;
  const LunarMonth({
    required this.id,
    required this.lunarYear,
    required this.lunarMonth,
    required this.isLeap,
    required this.startJdn,
    required this.dayCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['lunar_year'] = Variable<int>(lunarYear);
    map['lunar_month'] = Variable<int>(lunarMonth);
    map['is_leap'] = Variable<bool>(isLeap);
    map['start_jdn'] = Variable<int>(startJdn);
    map['day_count'] = Variable<int>(dayCount);
    return map;
  }

  LunarMonthsCompanion toCompanion(bool nullToAbsent) {
    return LunarMonthsCompanion(
      id: Value(id),
      lunarYear: Value(lunarYear),
      lunarMonth: Value(lunarMonth),
      isLeap: Value(isLeap),
      startJdn: Value(startJdn),
      dayCount: Value(dayCount),
    );
  }

  factory LunarMonth.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LunarMonth(
      id: serializer.fromJson<int>(json['id']),
      lunarYear: serializer.fromJson<int>(json['lunarYear']),
      lunarMonth: serializer.fromJson<int>(json['lunarMonth']),
      isLeap: serializer.fromJson<bool>(json['isLeap']),
      startJdn: serializer.fromJson<int>(json['startJdn']),
      dayCount: serializer.fromJson<int>(json['dayCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lunarYear': serializer.toJson<int>(lunarYear),
      'lunarMonth': serializer.toJson<int>(lunarMonth),
      'isLeap': serializer.toJson<bool>(isLeap),
      'startJdn': serializer.toJson<int>(startJdn),
      'dayCount': serializer.toJson<int>(dayCount),
    };
  }

  LunarMonth copyWith({
    int? id,
    int? lunarYear,
    int? lunarMonth,
    bool? isLeap,
    int? startJdn,
    int? dayCount,
  }) => LunarMonth(
    id: id ?? this.id,
    lunarYear: lunarYear ?? this.lunarYear,
    lunarMonth: lunarMonth ?? this.lunarMonth,
    isLeap: isLeap ?? this.isLeap,
    startJdn: startJdn ?? this.startJdn,
    dayCount: dayCount ?? this.dayCount,
  );
  LunarMonth copyWithCompanion(LunarMonthsCompanion data) {
    return LunarMonth(
      id: data.id.present ? data.id.value : this.id,
      lunarYear: data.lunarYear.present ? data.lunarYear.value : this.lunarYear,
      lunarMonth: data.lunarMonth.present
          ? data.lunarMonth.value
          : this.lunarMonth,
      isLeap: data.isLeap.present ? data.isLeap.value : this.isLeap,
      startJdn: data.startJdn.present ? data.startJdn.value : this.startJdn,
      dayCount: data.dayCount.present ? data.dayCount.value : this.dayCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LunarMonth(')
          ..write('id: $id, ')
          ..write('lunarYear: $lunarYear, ')
          ..write('lunarMonth: $lunarMonth, ')
          ..write('isLeap: $isLeap, ')
          ..write('startJdn: $startJdn, ')
          ..write('dayCount: $dayCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, lunarYear, lunarMonth, isLeap, startJdn, dayCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LunarMonth &&
          other.id == this.id &&
          other.lunarYear == this.lunarYear &&
          other.lunarMonth == this.lunarMonth &&
          other.isLeap == this.isLeap &&
          other.startJdn == this.startJdn &&
          other.dayCount == this.dayCount);
}

class LunarMonthsCompanion extends UpdateCompanion<LunarMonth> {
  final Value<int> id;
  final Value<int> lunarYear;
  final Value<int> lunarMonth;
  final Value<bool> isLeap;
  final Value<int> startJdn;
  final Value<int> dayCount;
  const LunarMonthsCompanion({
    this.id = const Value.absent(),
    this.lunarYear = const Value.absent(),
    this.lunarMonth = const Value.absent(),
    this.isLeap = const Value.absent(),
    this.startJdn = const Value.absent(),
    this.dayCount = const Value.absent(),
  });
  LunarMonthsCompanion.insert({
    this.id = const Value.absent(),
    required int lunarYear,
    required int lunarMonth,
    this.isLeap = const Value.absent(),
    required int startJdn,
    required int dayCount,
  }) : lunarYear = Value(lunarYear),
       lunarMonth = Value(lunarMonth),
       startJdn = Value(startJdn),
       dayCount = Value(dayCount);
  static Insertable<LunarMonth> custom({
    Expression<int>? id,
    Expression<int>? lunarYear,
    Expression<int>? lunarMonth,
    Expression<bool>? isLeap,
    Expression<int>? startJdn,
    Expression<int>? dayCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lunarYear != null) 'lunar_year': lunarYear,
      if (lunarMonth != null) 'lunar_month': lunarMonth,
      if (isLeap != null) 'is_leap': isLeap,
      if (startJdn != null) 'start_jdn': startJdn,
      if (dayCount != null) 'day_count': dayCount,
    });
  }

  LunarMonthsCompanion copyWith({
    Value<int>? id,
    Value<int>? lunarYear,
    Value<int>? lunarMonth,
    Value<bool>? isLeap,
    Value<int>? startJdn,
    Value<int>? dayCount,
  }) {
    return LunarMonthsCompanion(
      id: id ?? this.id,
      lunarYear: lunarYear ?? this.lunarYear,
      lunarMonth: lunarMonth ?? this.lunarMonth,
      isLeap: isLeap ?? this.isLeap,
      startJdn: startJdn ?? this.startJdn,
      dayCount: dayCount ?? this.dayCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lunarYear.present) {
      map['lunar_year'] = Variable<int>(lunarYear.value);
    }
    if (lunarMonth.present) {
      map['lunar_month'] = Variable<int>(lunarMonth.value);
    }
    if (isLeap.present) {
      map['is_leap'] = Variable<bool>(isLeap.value);
    }
    if (startJdn.present) {
      map['start_jdn'] = Variable<int>(startJdn.value);
    }
    if (dayCount.present) {
      map['day_count'] = Variable<int>(dayCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LunarMonthsCompanion(')
          ..write('id: $id, ')
          ..write('lunarYear: $lunarYear, ')
          ..write('lunarMonth: $lunarMonth, ')
          ..write('isLeap: $isLeap, ')
          ..write('startJdn: $startJdn, ')
          ..write('dayCount: $dayCount')
          ..write(')'))
        .toString();
  }
}

class $AnniversariesTable extends Anniversaries
    with TableInfo<$AnniversariesTable, Anniversary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnniversariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lunarDayMeta = const VerificationMeta(
    'lunarDay',
  );
  @override
  late final GeneratedColumn<int> lunarDay = GeneratedColumn<int>(
    'lunar_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lunarMonthMeta = const VerificationMeta(
    'lunarMonth',
  );
  @override
  late final GeneratedColumn<int> lunarMonth = GeneratedColumn<int>(
    'lunar_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isLeapMonthMeta = const VerificationMeta(
    'isLeapMonth',
  );
  @override
  late final GeneratedColumn<bool> isLeapMonth = GeneratedColumn<bool>(
    'is_leap_month',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_leap_month" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _advanceDaysMeta = const VerificationMeta(
    'advanceDays',
  );
  @override
  late final GeneratedColumn<int> advanceDays = GeneratedColumn<int>(
    'advance_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
    title,
    lunarDay,
    lunarMonth,
    isLeapMonth,
    note,
    advanceDays,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anniversaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<Anniversary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('lunar_day')) {
      context.handle(
        _lunarDayMeta,
        lunarDay.isAcceptableOrUnknown(data['lunar_day']!, _lunarDayMeta),
      );
    } else if (isInserting) {
      context.missing(_lunarDayMeta);
    }
    if (data.containsKey('lunar_month')) {
      context.handle(
        _lunarMonthMeta,
        lunarMonth.isAcceptableOrUnknown(data['lunar_month']!, _lunarMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_lunarMonthMeta);
    }
    if (data.containsKey('is_leap_month')) {
      context.handle(
        _isLeapMonthMeta,
        isLeapMonth.isAcceptableOrUnknown(
          data['is_leap_month']!,
          _isLeapMonthMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('advance_days')) {
      context.handle(
        _advanceDaysMeta,
        advanceDays.isAcceptableOrUnknown(
          data['advance_days']!,
          _advanceDaysMeta,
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
  Anniversary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Anniversary(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      lunarDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lunar_day'],
      )!,
      lunarMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lunar_month'],
      )!,
      isLeapMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_leap_month'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      advanceDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}advance_days'],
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
  $AnniversariesTable createAlias(String alias) {
    return $AnniversariesTable(attachedDatabase, alias);
  }
}

class Anniversary extends DataClass implements Insertable<Anniversary> {
  final int id;
  final String title;
  final int lunarDay;
  final int lunarMonth;
  final bool isLeapMonth;
  final String? note;

  /// Per-anniversary reminder lead time (days). Null → use global default.
  final int? advanceDays;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Anniversary({
    required this.id,
    required this.title,
    required this.lunarDay,
    required this.lunarMonth,
    required this.isLeapMonth,
    this.note,
    this.advanceDays,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['lunar_day'] = Variable<int>(lunarDay);
    map['lunar_month'] = Variable<int>(lunarMonth);
    map['is_leap_month'] = Variable<bool>(isLeapMonth);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || advanceDays != null) {
      map['advance_days'] = Variable<int>(advanceDays);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AnniversariesCompanion toCompanion(bool nullToAbsent) {
    return AnniversariesCompanion(
      id: Value(id),
      title: Value(title),
      lunarDay: Value(lunarDay),
      lunarMonth: Value(lunarMonth),
      isLeapMonth: Value(isLeapMonth),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      advanceDays: advanceDays == null && nullToAbsent
          ? const Value.absent()
          : Value(advanceDays),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Anniversary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Anniversary(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      lunarDay: serializer.fromJson<int>(json['lunarDay']),
      lunarMonth: serializer.fromJson<int>(json['lunarMonth']),
      isLeapMonth: serializer.fromJson<bool>(json['isLeapMonth']),
      note: serializer.fromJson<String?>(json['note']),
      advanceDays: serializer.fromJson<int?>(json['advanceDays']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'lunarDay': serializer.toJson<int>(lunarDay),
      'lunarMonth': serializer.toJson<int>(lunarMonth),
      'isLeapMonth': serializer.toJson<bool>(isLeapMonth),
      'note': serializer.toJson<String?>(note),
      'advanceDays': serializer.toJson<int?>(advanceDays),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Anniversary copyWith({
    int? id,
    String? title,
    int? lunarDay,
    int? lunarMonth,
    bool? isLeapMonth,
    Value<String?> note = const Value.absent(),
    Value<int?> advanceDays = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Anniversary(
    id: id ?? this.id,
    title: title ?? this.title,
    lunarDay: lunarDay ?? this.lunarDay,
    lunarMonth: lunarMonth ?? this.lunarMonth,
    isLeapMonth: isLeapMonth ?? this.isLeapMonth,
    note: note.present ? note.value : this.note,
    advanceDays: advanceDays.present ? advanceDays.value : this.advanceDays,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Anniversary copyWithCompanion(AnniversariesCompanion data) {
    return Anniversary(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      lunarDay: data.lunarDay.present ? data.lunarDay.value : this.lunarDay,
      lunarMonth: data.lunarMonth.present
          ? data.lunarMonth.value
          : this.lunarMonth,
      isLeapMonth: data.isLeapMonth.present
          ? data.isLeapMonth.value
          : this.isLeapMonth,
      note: data.note.present ? data.note.value : this.note,
      advanceDays: data.advanceDays.present
          ? data.advanceDays.value
          : this.advanceDays,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Anniversary(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('lunarDay: $lunarDay, ')
          ..write('lunarMonth: $lunarMonth, ')
          ..write('isLeapMonth: $isLeapMonth, ')
          ..write('note: $note, ')
          ..write('advanceDays: $advanceDays, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    lunarDay,
    lunarMonth,
    isLeapMonth,
    note,
    advanceDays,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Anniversary &&
          other.id == this.id &&
          other.title == this.title &&
          other.lunarDay == this.lunarDay &&
          other.lunarMonth == this.lunarMonth &&
          other.isLeapMonth == this.isLeapMonth &&
          other.note == this.note &&
          other.advanceDays == this.advanceDays &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AnniversariesCompanion extends UpdateCompanion<Anniversary> {
  final Value<int> id;
  final Value<String> title;
  final Value<int> lunarDay;
  final Value<int> lunarMonth;
  final Value<bool> isLeapMonth;
  final Value<String?> note;
  final Value<int?> advanceDays;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AnniversariesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.lunarDay = const Value.absent(),
    this.lunarMonth = const Value.absent(),
    this.isLeapMonth = const Value.absent(),
    this.note = const Value.absent(),
    this.advanceDays = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AnniversariesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int lunarDay,
    required int lunarMonth,
    this.isLeapMonth = const Value.absent(),
    this.note = const Value.absent(),
    this.advanceDays = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : title = Value(title),
       lunarDay = Value(lunarDay),
       lunarMonth = Value(lunarMonth),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Anniversary> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? lunarDay,
    Expression<int>? lunarMonth,
    Expression<bool>? isLeapMonth,
    Expression<String>? note,
    Expression<int>? advanceDays,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (lunarDay != null) 'lunar_day': lunarDay,
      if (lunarMonth != null) 'lunar_month': lunarMonth,
      if (isLeapMonth != null) 'is_leap_month': isLeapMonth,
      if (note != null) 'note': note,
      if (advanceDays != null) 'advance_days': advanceDays,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AnniversariesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<int>? lunarDay,
    Value<int>? lunarMonth,
    Value<bool>? isLeapMonth,
    Value<String?>? note,
    Value<int?>? advanceDays,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return AnniversariesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      lunarDay: lunarDay ?? this.lunarDay,
      lunarMonth: lunarMonth ?? this.lunarMonth,
      isLeapMonth: isLeapMonth ?? this.isLeapMonth,
      note: note ?? this.note,
      advanceDays: advanceDays ?? this.advanceDays,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (lunarDay.present) {
      map['lunar_day'] = Variable<int>(lunarDay.value);
    }
    if (lunarMonth.present) {
      map['lunar_month'] = Variable<int>(lunarMonth.value);
    }
    if (isLeapMonth.present) {
      map['is_leap_month'] = Variable<bool>(isLeapMonth.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (advanceDays.present) {
      map['advance_days'] = Variable<int>(advanceDays.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnniversariesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('lunarDay: $lunarDay, ')
          ..write('lunarMonth: $lunarMonth, ')
          ..write('isLeapMonth: $isLeapMonth, ')
          ..write('note: $note, ')
          ..write('advanceDays: $advanceDays, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTableTable extends AppSettingsTable
    with TableInfo<$AppSettingsTableTable, AppSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _defaultAdvanceDaysMeta =
      const VerificationMeta('defaultAdvanceDays');
  @override
  late final GeneratedColumn<int> defaultAdvanceDays = GeneratedColumn<int>(
    'default_advance_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _notificationHourMeta = const VerificationMeta(
    'notificationHour',
  );
  @override
  late final GeneratedColumn<int> notificationHour = GeneratedColumn<int>(
    'notification_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _notificationMinuteMeta =
      const VerificationMeta('notificationMinute');
  @override
  late final GeneratedColumn<int> notificationMinute = GeneratedColumn<int>(
    'notification_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    defaultAdvanceDays,
    notificationHour,
    notificationMinute,
    notificationsEnabled,
    languageCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('default_advance_days')) {
      context.handle(
        _defaultAdvanceDaysMeta,
        defaultAdvanceDays.isAcceptableOrUnknown(
          data['default_advance_days']!,
          _defaultAdvanceDaysMeta,
        ),
      );
    }
    if (data.containsKey('notification_hour')) {
      context.handle(
        _notificationHourMeta,
        notificationHour.isAcceptableOrUnknown(
          data['notification_hour']!,
          _notificationHourMeta,
        ),
      );
    }
    if (data.containsKey('notification_minute')) {
      context.handle(
        _notificationMinuteMeta,
        notificationMinute.isAcceptableOrUnknown(
          data['notification_minute']!,
          _notificationMinuteMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      defaultAdvanceDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_advance_days'],
      )!,
      notificationHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_hour'],
      )!,
      notificationMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_minute'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      ),
    );
  }

  @override
  $AppSettingsTableTable createAlias(String alias) {
    return $AppSettingsTableTable(attachedDatabase, alias);
  }
}

class AppSettingsTableData extends DataClass
    implements Insertable<AppSettingsTableData> {
  final int id;

  /// Global reminder lead time in days (overridable per anniversary).
  final int defaultAdvanceDays;

  /// Time of day reminders fire.
  final int notificationHour;
  final int notificationMinute;
  final bool notificationsEnabled;

  /// UI language code ('vi' | 'en'). Null → follow the device locale.
  final String? languageCode;
  const AppSettingsTableData({
    required this.id,
    required this.defaultAdvanceDays,
    required this.notificationHour,
    required this.notificationMinute,
    required this.notificationsEnabled,
    this.languageCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['default_advance_days'] = Variable<int>(defaultAdvanceDays);
    map['notification_hour'] = Variable<int>(notificationHour);
    map['notification_minute'] = Variable<int>(notificationMinute);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    if (!nullToAbsent || languageCode != null) {
      map['language_code'] = Variable<String>(languageCode);
    }
    return map;
  }

  AppSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsTableCompanion(
      id: Value(id),
      defaultAdvanceDays: Value(defaultAdvanceDays),
      notificationHour: Value(notificationHour),
      notificationMinute: Value(notificationMinute),
      notificationsEnabled: Value(notificationsEnabled),
      languageCode: languageCode == null && nullToAbsent
          ? const Value.absent()
          : Value(languageCode),
    );
  }

  factory AppSettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsTableData(
      id: serializer.fromJson<int>(json['id']),
      defaultAdvanceDays: serializer.fromJson<int>(json['defaultAdvanceDays']),
      notificationHour: serializer.fromJson<int>(json['notificationHour']),
      notificationMinute: serializer.fromJson<int>(json['notificationMinute']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      languageCode: serializer.fromJson<String?>(json['languageCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'defaultAdvanceDays': serializer.toJson<int>(defaultAdvanceDays),
      'notificationHour': serializer.toJson<int>(notificationHour),
      'notificationMinute': serializer.toJson<int>(notificationMinute),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'languageCode': serializer.toJson<String?>(languageCode),
    };
  }

  AppSettingsTableData copyWith({
    int? id,
    int? defaultAdvanceDays,
    int? notificationHour,
    int? notificationMinute,
    bool? notificationsEnabled,
    Value<String?> languageCode = const Value.absent(),
  }) => AppSettingsTableData(
    id: id ?? this.id,
    defaultAdvanceDays: defaultAdvanceDays ?? this.defaultAdvanceDays,
    notificationHour: notificationHour ?? this.notificationHour,
    notificationMinute: notificationMinute ?? this.notificationMinute,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    languageCode: languageCode.present ? languageCode.value : this.languageCode,
  );
  AppSettingsTableData copyWithCompanion(AppSettingsTableCompanion data) {
    return AppSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      defaultAdvanceDays: data.defaultAdvanceDays.present
          ? data.defaultAdvanceDays.value
          : this.defaultAdvanceDays,
      notificationHour: data.notificationHour.present
          ? data.notificationHour.value
          : this.notificationHour,
      notificationMinute: data.notificationMinute.present
          ? data.notificationMinute.value
          : this.notificationMinute,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableData(')
          ..write('id: $id, ')
          ..write('defaultAdvanceDays: $defaultAdvanceDays, ')
          ..write('notificationHour: $notificationHour, ')
          ..write('notificationMinute: $notificationMinute, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('languageCode: $languageCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    defaultAdvanceDays,
    notificationHour,
    notificationMinute,
    notificationsEnabled,
    languageCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsTableData &&
          other.id == this.id &&
          other.defaultAdvanceDays == this.defaultAdvanceDays &&
          other.notificationHour == this.notificationHour &&
          other.notificationMinute == this.notificationMinute &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.languageCode == this.languageCode);
}

class AppSettingsTableCompanion extends UpdateCompanion<AppSettingsTableData> {
  final Value<int> id;
  final Value<int> defaultAdvanceDays;
  final Value<int> notificationHour;
  final Value<int> notificationMinute;
  final Value<bool> notificationsEnabled;
  final Value<String?> languageCode;
  const AppSettingsTableCompanion({
    this.id = const Value.absent(),
    this.defaultAdvanceDays = const Value.absent(),
    this.notificationHour = const Value.absent(),
    this.notificationMinute = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.languageCode = const Value.absent(),
  });
  AppSettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.defaultAdvanceDays = const Value.absent(),
    this.notificationHour = const Value.absent(),
    this.notificationMinute = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.languageCode = const Value.absent(),
  });
  static Insertable<AppSettingsTableData> custom({
    Expression<int>? id,
    Expression<int>? defaultAdvanceDays,
    Expression<int>? notificationHour,
    Expression<int>? notificationMinute,
    Expression<bool>? notificationsEnabled,
    Expression<String>? languageCode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (defaultAdvanceDays != null)
        'default_advance_days': defaultAdvanceDays,
      if (notificationHour != null) 'notification_hour': notificationHour,
      if (notificationMinute != null) 'notification_minute': notificationMinute,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (languageCode != null) 'language_code': languageCode,
    });
  }

  AppSettingsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? defaultAdvanceDays,
    Value<int>? notificationHour,
    Value<int>? notificationMinute,
    Value<bool>? notificationsEnabled,
    Value<String?>? languageCode,
  }) {
    return AppSettingsTableCompanion(
      id: id ?? this.id,
      defaultAdvanceDays: defaultAdvanceDays ?? this.defaultAdvanceDays,
      notificationHour: notificationHour ?? this.notificationHour,
      notificationMinute: notificationMinute ?? this.notificationMinute,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      languageCode: languageCode ?? this.languageCode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (defaultAdvanceDays.present) {
      map['default_advance_days'] = Variable<int>(defaultAdvanceDays.value);
    }
    if (notificationHour.present) {
      map['notification_hour'] = Variable<int>(notificationHour.value);
    }
    if (notificationMinute.present) {
      map['notification_minute'] = Variable<int>(notificationMinute.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('defaultAdvanceDays: $defaultAdvanceDays, ')
          ..write('notificationHour: $notificationHour, ')
          ..write('notificationMinute: $notificationMinute, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('languageCode: $languageCode')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LunarMonthsTable lunarMonths = $LunarMonthsTable(this);
  late final $AnniversariesTable anniversaries = $AnniversariesTable(this);
  late final $AppSettingsTableTable appSettingsTable = $AppSettingsTableTable(
    this,
  );
  late final LunarDao lunarDao = LunarDao(this as AppDatabase);
  late final AnniversaryDao anniversaryDao = AnniversaryDao(
    this as AppDatabase,
  );
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    lunarMonths,
    anniversaries,
    appSettingsTable,
  ];
}

typedef $$LunarMonthsTableCreateCompanionBuilder =
    LunarMonthsCompanion Function({
      Value<int> id,
      required int lunarYear,
      required int lunarMonth,
      Value<bool> isLeap,
      required int startJdn,
      required int dayCount,
    });
typedef $$LunarMonthsTableUpdateCompanionBuilder =
    LunarMonthsCompanion Function({
      Value<int> id,
      Value<int> lunarYear,
      Value<int> lunarMonth,
      Value<bool> isLeap,
      Value<int> startJdn,
      Value<int> dayCount,
    });

class $$LunarMonthsTableFilterComposer
    extends Composer<_$AppDatabase, $LunarMonthsTable> {
  $$LunarMonthsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lunarYear => $composableBuilder(
    column: $table.lunarYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLeap => $composableBuilder(
    column: $table.isLeap,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startJdn => $composableBuilder(
    column: $table.startJdn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayCount => $composableBuilder(
    column: $table.dayCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LunarMonthsTableOrderingComposer
    extends Composer<_$AppDatabase, $LunarMonthsTable> {
  $$LunarMonthsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lunarYear => $composableBuilder(
    column: $table.lunarYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLeap => $composableBuilder(
    column: $table.isLeap,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startJdn => $composableBuilder(
    column: $table.startJdn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayCount => $composableBuilder(
    column: $table.dayCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LunarMonthsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LunarMonthsTable> {
  $$LunarMonthsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lunarYear =>
      $composableBuilder(column: $table.lunarYear, builder: (column) => column);

  GeneratedColumn<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLeap =>
      $composableBuilder(column: $table.isLeap, builder: (column) => column);

  GeneratedColumn<int> get startJdn =>
      $composableBuilder(column: $table.startJdn, builder: (column) => column);

  GeneratedColumn<int> get dayCount =>
      $composableBuilder(column: $table.dayCount, builder: (column) => column);
}

class $$LunarMonthsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LunarMonthsTable,
          LunarMonth,
          $$LunarMonthsTableFilterComposer,
          $$LunarMonthsTableOrderingComposer,
          $$LunarMonthsTableAnnotationComposer,
          $$LunarMonthsTableCreateCompanionBuilder,
          $$LunarMonthsTableUpdateCompanionBuilder,
          (
            LunarMonth,
            BaseReferences<_$AppDatabase, $LunarMonthsTable, LunarMonth>,
          ),
          LunarMonth,
          PrefetchHooks Function()
        > {
  $$LunarMonthsTableTableManager(_$AppDatabase db, $LunarMonthsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LunarMonthsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LunarMonthsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LunarMonthsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lunarYear = const Value.absent(),
                Value<int> lunarMonth = const Value.absent(),
                Value<bool> isLeap = const Value.absent(),
                Value<int> startJdn = const Value.absent(),
                Value<int> dayCount = const Value.absent(),
              }) => LunarMonthsCompanion(
                id: id,
                lunarYear: lunarYear,
                lunarMonth: lunarMonth,
                isLeap: isLeap,
                startJdn: startJdn,
                dayCount: dayCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int lunarYear,
                required int lunarMonth,
                Value<bool> isLeap = const Value.absent(),
                required int startJdn,
                required int dayCount,
              }) => LunarMonthsCompanion.insert(
                id: id,
                lunarYear: lunarYear,
                lunarMonth: lunarMonth,
                isLeap: isLeap,
                startJdn: startJdn,
                dayCount: dayCount,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LunarMonthsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LunarMonthsTable,
      LunarMonth,
      $$LunarMonthsTableFilterComposer,
      $$LunarMonthsTableOrderingComposer,
      $$LunarMonthsTableAnnotationComposer,
      $$LunarMonthsTableCreateCompanionBuilder,
      $$LunarMonthsTableUpdateCompanionBuilder,
      (
        LunarMonth,
        BaseReferences<_$AppDatabase, $LunarMonthsTable, LunarMonth>,
      ),
      LunarMonth,
      PrefetchHooks Function()
    >;
typedef $$AnniversariesTableCreateCompanionBuilder =
    AnniversariesCompanion Function({
      Value<int> id,
      required String title,
      required int lunarDay,
      required int lunarMonth,
      Value<bool> isLeapMonth,
      Value<String?> note,
      Value<int?> advanceDays,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$AnniversariesTableUpdateCompanionBuilder =
    AnniversariesCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<int> lunarDay,
      Value<int> lunarMonth,
      Value<bool> isLeapMonth,
      Value<String?> note,
      Value<int?> advanceDays,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$AnniversariesTableFilterComposer
    extends Composer<_$AppDatabase, $AnniversariesTable> {
  $$AnniversariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lunarDay => $composableBuilder(
    column: $table.lunarDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLeapMonth => $composableBuilder(
    column: $table.isLeapMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get advanceDays => $composableBuilder(
    column: $table.advanceDays,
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
}

class $$AnniversariesTableOrderingComposer
    extends Composer<_$AppDatabase, $AnniversariesTable> {
  $$AnniversariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lunarDay => $composableBuilder(
    column: $table.lunarDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLeapMonth => $composableBuilder(
    column: $table.isLeapMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get advanceDays => $composableBuilder(
    column: $table.advanceDays,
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

class $$AnniversariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnniversariesTable> {
  $$AnniversariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get lunarDay =>
      $composableBuilder(column: $table.lunarDay, builder: (column) => column);

  GeneratedColumn<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLeapMonth => $composableBuilder(
    column: $table.isLeapMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get advanceDays => $composableBuilder(
    column: $table.advanceDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AnniversariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnniversariesTable,
          Anniversary,
          $$AnniversariesTableFilterComposer,
          $$AnniversariesTableOrderingComposer,
          $$AnniversariesTableAnnotationComposer,
          $$AnniversariesTableCreateCompanionBuilder,
          $$AnniversariesTableUpdateCompanionBuilder,
          (
            Anniversary,
            BaseReferences<_$AppDatabase, $AnniversariesTable, Anniversary>,
          ),
          Anniversary,
          PrefetchHooks Function()
        > {
  $$AnniversariesTableTableManager(_$AppDatabase db, $AnniversariesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnniversariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnniversariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnniversariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> lunarDay = const Value.absent(),
                Value<int> lunarMonth = const Value.absent(),
                Value<bool> isLeapMonth = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> advanceDays = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AnniversariesCompanion(
                id: id,
                title: title,
                lunarDay: lunarDay,
                lunarMonth: lunarMonth,
                isLeapMonth: isLeapMonth,
                note: note,
                advanceDays: advanceDays,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required int lunarDay,
                required int lunarMonth,
                Value<bool> isLeapMonth = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> advanceDays = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => AnniversariesCompanion.insert(
                id: id,
                title: title,
                lunarDay: lunarDay,
                lunarMonth: lunarMonth,
                isLeapMonth: isLeapMonth,
                note: note,
                advanceDays: advanceDays,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnniversariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnniversariesTable,
      Anniversary,
      $$AnniversariesTableFilterComposer,
      $$AnniversariesTableOrderingComposer,
      $$AnniversariesTableAnnotationComposer,
      $$AnniversariesTableCreateCompanionBuilder,
      $$AnniversariesTableUpdateCompanionBuilder,
      (
        Anniversary,
        BaseReferences<_$AppDatabase, $AnniversariesTable, Anniversary>,
      ),
      Anniversary,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableTableCreateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<int> defaultAdvanceDays,
      Value<int> notificationHour,
      Value<int> notificationMinute,
      Value<bool> notificationsEnabled,
      Value<String?> languageCode,
    });
typedef $$AppSettingsTableTableUpdateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<int> defaultAdvanceDays,
      Value<int> notificationHour,
      Value<int> notificationMinute,
      Value<bool> notificationsEnabled,
      Value<String?> languageCode,
    });

class $$AppSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultAdvanceDays => $composableBuilder(
    column: $table.defaultAdvanceDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationHour => $composableBuilder(
    column: $table.notificationHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationMinute => $composableBuilder(
    column: $table.notificationMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultAdvanceDays => $composableBuilder(
    column: $table.defaultAdvanceDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationHour => $composableBuilder(
    column: $table.notificationHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationMinute => $composableBuilder(
    column: $table.notificationMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get defaultAdvanceDays => $composableBuilder(
    column: $table.defaultAdvanceDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notificationHour => $composableBuilder(
    column: $table.notificationHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notificationMinute => $composableBuilder(
    column: $table.notificationMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTableTable,
          AppSettingsTableData,
          $$AppSettingsTableTableFilterComposer,
          $$AppSettingsTableTableOrderingComposer,
          $$AppSettingsTableTableAnnotationComposer,
          $$AppSettingsTableTableCreateCompanionBuilder,
          $$AppSettingsTableTableUpdateCompanionBuilder,
          (
            AppSettingsTableData,
            BaseReferences<
              _$AppDatabase,
              $AppSettingsTableTable,
              AppSettingsTableData
            >,
          ),
          AppSettingsTableData,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableTableManager(
    _$AppDatabase db,
    $AppSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> defaultAdvanceDays = const Value.absent(),
                Value<int> notificationHour = const Value.absent(),
                Value<int> notificationMinute = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
              }) => AppSettingsTableCompanion(
                id: id,
                defaultAdvanceDays: defaultAdvanceDays,
                notificationHour: notificationHour,
                notificationMinute: notificationMinute,
                notificationsEnabled: notificationsEnabled,
                languageCode: languageCode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> defaultAdvanceDays = const Value.absent(),
                Value<int> notificationHour = const Value.absent(),
                Value<int> notificationMinute = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
              }) => AppSettingsTableCompanion.insert(
                id: id,
                defaultAdvanceDays: defaultAdvanceDays,
                notificationHour: notificationHour,
                notificationMinute: notificationMinute,
                notificationsEnabled: notificationsEnabled,
                languageCode: languageCode,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTableTable,
      AppSettingsTableData,
      $$AppSettingsTableTableFilterComposer,
      $$AppSettingsTableTableOrderingComposer,
      $$AppSettingsTableTableAnnotationComposer,
      $$AppSettingsTableTableCreateCompanionBuilder,
      $$AppSettingsTableTableUpdateCompanionBuilder,
      (
        AppSettingsTableData,
        BaseReferences<
          _$AppDatabase,
          $AppSettingsTableTable,
          AppSettingsTableData
        >,
      ),
      AppSettingsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LunarMonthsTableTableManager get lunarMonths =>
      $$LunarMonthsTableTableManager(_db, _db.lunarMonths);
  $$AnniversariesTableTableManager get anniversaries =>
      $$AnniversariesTableTableManager(_db, _db.anniversaries);
  $$AppSettingsTableTableTableManager get appSettingsTable =>
      $$AppSettingsTableTableTableManager(_db, _db.appSettingsTable);
}
