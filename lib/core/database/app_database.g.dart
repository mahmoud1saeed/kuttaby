// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SchedulesTableTable extends SchedulesTable
    with TableInfo<$SchedulesTableTable, ScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchedulesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _daysMeta = const VerificationMeta('days');
  @override
  late final GeneratedColumn<String> days = GeneratedColumn<String>(
    'days',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<String> startTime = GeneratedColumn<String>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<String> endTime = GeneratedColumn<String>(
    'end_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    days,
    startTime,
    endTime,
    description,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('days')) {
      context.handle(
        _daysMeta,
        days.isAcceptableOrUnknown(data['days']!, _daysMeta),
      );
    } else if (isInserting) {
      context.missing(_daysMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScheduleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      days: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}days'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_time'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $SchedulesTableTable createAlias(String alias) {
    return $SchedulesTableTable(attachedDatabase, alias);
  }
}

class ScheduleRow extends DataClass implements Insertable<ScheduleRow> {
  final int id;
  final String name;
  final String category;
  final String days;
  final String startTime;
  final String endTime;
  final String? description;
  final bool isActive;
  const ScheduleRow({
    required this.id,
    required this.name,
    required this.category,
    required this.days,
    required this.startTime,
    required this.endTime,
    this.description,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['days'] = Variable<String>(days);
    map['start_time'] = Variable<String>(startTime);
    map['end_time'] = Variable<String>(endTime);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  SchedulesTableCompanion toCompanion(bool nullToAbsent) {
    return SchedulesTableCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      days: Value(days),
      startTime: Value(startTime),
      endTime: Value(endTime),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isActive: Value(isActive),
    );
  }

  factory ScheduleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduleRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      days: serializer.fromJson<String>(json['days']),
      startTime: serializer.fromJson<String>(json['startTime']),
      endTime: serializer.fromJson<String>(json['endTime']),
      description: serializer.fromJson<String?>(json['description']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'days': serializer.toJson<String>(days),
      'startTime': serializer.toJson<String>(startTime),
      'endTime': serializer.toJson<String>(endTime),
      'description': serializer.toJson<String?>(description),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  ScheduleRow copyWith({
    int? id,
    String? name,
    String? category,
    String? days,
    String? startTime,
    String? endTime,
    Value<String?> description = const Value.absent(),
    bool? isActive,
  }) => ScheduleRow(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    days: days ?? this.days,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    description: description.present ? description.value : this.description,
    isActive: isActive ?? this.isActive,
  );
  ScheduleRow copyWithCompanion(SchedulesTableCompanion data) {
    return ScheduleRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      days: data.days.present ? data.days.value : this.days,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      description: data.description.present
          ? data.description.value
          : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('days: $days, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    days,
    startTime,
    endTime,
    description,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduleRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.days == this.days &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.description == this.description &&
          other.isActive == this.isActive);
}

class SchedulesTableCompanion extends UpdateCompanion<ScheduleRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> category;
  final Value<String> days;
  final Value<String> startTime;
  final Value<String> endTime;
  final Value<String?> description;
  final Value<bool> isActive;
  const SchedulesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.days = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  SchedulesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String category,
    required String days,
    required String startTime,
    required String endTime,
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : name = Value(name),
       category = Value(category),
       days = Value(days),
       startTime = Value(startTime),
       endTime = Value(endTime);
  static Insertable<ScheduleRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? days,
    Expression<String>? startTime,
    Expression<String>? endTime,
    Expression<String>? description,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (days != null) 'days': days,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
    });
  }

  SchedulesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? category,
    Value<String>? days,
    Value<String>? startTime,
    Value<String>? endTime,
    Value<String?>? description,
    Value<bool>? isActive,
  }) {
    return SchedulesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      days: days ?? this.days,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (days.present) {
      map['days'] = Variable<String>(days.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<String>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<String>(endTime.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchedulesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('days: $days, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $FamiliesTableTable extends FamiliesTable
    with TableInfo<$FamiliesTableTable, FamilyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FamiliesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _parentNameMeta = const VerificationMeta(
    'parentName',
  );
  @override
  late final GeneratedColumn<String> parentName = GeneratedColumn<String>(
    'parent_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentPhoneMeta = const VerificationMeta(
    'parentPhone',
  );
  @override
  late final GeneratedColumn<String> parentPhone = GeneratedColumn<String>(
    'parent_phone',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 30,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alternativePhoneMeta = const VerificationMeta(
    'alternativePhone',
  );
  @override
  late final GeneratedColumn<String> alternativePhone = GeneratedColumn<String>(
    'alternative_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _relationshipMeta = const VerificationMeta(
    'relationship',
  );
  @override
  late final GeneratedColumn<String> relationship = GeneratedColumn<String>(
    'relationship',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountTypeMeta = const VerificationMeta(
    'discountType',
  );
  @override
  late final GeneratedColumn<String> discountType = GeneratedColumn<String>(
    'discount_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountValueMeta = const VerificationMeta(
    'discountValue',
  );
  @override
  late final GeneratedColumn<double> discountValue = GeneratedColumn<double>(
    'discount_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    parentName,
    parentPhone,
    alternativePhone,
    relationship,
    discountType,
    discountValue,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'families';
  @override
  VerificationContext validateIntegrity(
    Insertable<FamilyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('parent_name')) {
      context.handle(
        _parentNameMeta,
        parentName.isAcceptableOrUnknown(data['parent_name']!, _parentNameMeta),
      );
    } else if (isInserting) {
      context.missing(_parentNameMeta);
    }
    if (data.containsKey('parent_phone')) {
      context.handle(
        _parentPhoneMeta,
        parentPhone.isAcceptableOrUnknown(
          data['parent_phone']!,
          _parentPhoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parentPhoneMeta);
    }
    if (data.containsKey('alternative_phone')) {
      context.handle(
        _alternativePhoneMeta,
        alternativePhone.isAcceptableOrUnknown(
          data['alternative_phone']!,
          _alternativePhoneMeta,
        ),
      );
    }
    if (data.containsKey('relationship')) {
      context.handle(
        _relationshipMeta,
        relationship.isAcceptableOrUnknown(
          data['relationship']!,
          _relationshipMeta,
        ),
      );
    }
    if (data.containsKey('discount_type')) {
      context.handle(
        _discountTypeMeta,
        discountType.isAcceptableOrUnknown(
          data['discount_type']!,
          _discountTypeMeta,
        ),
      );
    }
    if (data.containsKey('discount_value')) {
      context.handle(
        _discountValueMeta,
        discountValue.isAcceptableOrUnknown(
          data['discount_value']!,
          _discountValueMeta,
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FamilyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FamilyRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      parentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_name'],
      )!,
      parentPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_phone'],
      )!,
      alternativePhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alternative_phone'],
      ),
      relationship: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relationship'],
      ),
      discountType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discount_type'],
      ),
      discountValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount_value'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FamiliesTableTable createAlias(String alias) {
    return $FamiliesTableTable(attachedDatabase, alias);
  }
}

class FamilyRow extends DataClass implements Insertable<FamilyRow> {
  final int id;
  final String parentName;
  final String parentPhone;
  final String? alternativePhone;
  final String? relationship;
  final String? discountType;
  final double? discountValue;
  final String? notes;
  final DateTime createdAt;
  const FamilyRow({
    required this.id,
    required this.parentName,
    required this.parentPhone,
    this.alternativePhone,
    this.relationship,
    this.discountType,
    this.discountValue,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['parent_name'] = Variable<String>(parentName);
    map['parent_phone'] = Variable<String>(parentPhone);
    if (!nullToAbsent || alternativePhone != null) {
      map['alternative_phone'] = Variable<String>(alternativePhone);
    }
    if (!nullToAbsent || relationship != null) {
      map['relationship'] = Variable<String>(relationship);
    }
    if (!nullToAbsent || discountType != null) {
      map['discount_type'] = Variable<String>(discountType);
    }
    if (!nullToAbsent || discountValue != null) {
      map['discount_value'] = Variable<double>(discountValue);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FamiliesTableCompanion toCompanion(bool nullToAbsent) {
    return FamiliesTableCompanion(
      id: Value(id),
      parentName: Value(parentName),
      parentPhone: Value(parentPhone),
      alternativePhone: alternativePhone == null && nullToAbsent
          ? const Value.absent()
          : Value(alternativePhone),
      relationship: relationship == null && nullToAbsent
          ? const Value.absent()
          : Value(relationship),
      discountType: discountType == null && nullToAbsent
          ? const Value.absent()
          : Value(discountType),
      discountValue: discountValue == null && nullToAbsent
          ? const Value.absent()
          : Value(discountValue),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory FamilyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FamilyRow(
      id: serializer.fromJson<int>(json['id']),
      parentName: serializer.fromJson<String>(json['parentName']),
      parentPhone: serializer.fromJson<String>(json['parentPhone']),
      alternativePhone: serializer.fromJson<String?>(json['alternativePhone']),
      relationship: serializer.fromJson<String?>(json['relationship']),
      discountType: serializer.fromJson<String?>(json['discountType']),
      discountValue: serializer.fromJson<double?>(json['discountValue']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'parentName': serializer.toJson<String>(parentName),
      'parentPhone': serializer.toJson<String>(parentPhone),
      'alternativePhone': serializer.toJson<String?>(alternativePhone),
      'relationship': serializer.toJson<String?>(relationship),
      'discountType': serializer.toJson<String?>(discountType),
      'discountValue': serializer.toJson<double?>(discountValue),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FamilyRow copyWith({
    int? id,
    String? parentName,
    String? parentPhone,
    Value<String?> alternativePhone = const Value.absent(),
    Value<String?> relationship = const Value.absent(),
    Value<String?> discountType = const Value.absent(),
    Value<double?> discountValue = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => FamilyRow(
    id: id ?? this.id,
    parentName: parentName ?? this.parentName,
    parentPhone: parentPhone ?? this.parentPhone,
    alternativePhone: alternativePhone.present
        ? alternativePhone.value
        : this.alternativePhone,
    relationship: relationship.present ? relationship.value : this.relationship,
    discountType: discountType.present ? discountType.value : this.discountType,
    discountValue: discountValue.present
        ? discountValue.value
        : this.discountValue,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  FamilyRow copyWithCompanion(FamiliesTableCompanion data) {
    return FamilyRow(
      id: data.id.present ? data.id.value : this.id,
      parentName: data.parentName.present
          ? data.parentName.value
          : this.parentName,
      parentPhone: data.parentPhone.present
          ? data.parentPhone.value
          : this.parentPhone,
      alternativePhone: data.alternativePhone.present
          ? data.alternativePhone.value
          : this.alternativePhone,
      relationship: data.relationship.present
          ? data.relationship.value
          : this.relationship,
      discountType: data.discountType.present
          ? data.discountType.value
          : this.discountType,
      discountValue: data.discountValue.present
          ? data.discountValue.value
          : this.discountValue,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FamilyRow(')
          ..write('id: $id, ')
          ..write('parentName: $parentName, ')
          ..write('parentPhone: $parentPhone, ')
          ..write('alternativePhone: $alternativePhone, ')
          ..write('relationship: $relationship, ')
          ..write('discountType: $discountType, ')
          ..write('discountValue: $discountValue, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    parentName,
    parentPhone,
    alternativePhone,
    relationship,
    discountType,
    discountValue,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FamilyRow &&
          other.id == this.id &&
          other.parentName == this.parentName &&
          other.parentPhone == this.parentPhone &&
          other.alternativePhone == this.alternativePhone &&
          other.relationship == this.relationship &&
          other.discountType == this.discountType &&
          other.discountValue == this.discountValue &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class FamiliesTableCompanion extends UpdateCompanion<FamilyRow> {
  final Value<int> id;
  final Value<String> parentName;
  final Value<String> parentPhone;
  final Value<String?> alternativePhone;
  final Value<String?> relationship;
  final Value<String?> discountType;
  final Value<double?> discountValue;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const FamiliesTableCompanion({
    this.id = const Value.absent(),
    this.parentName = const Value.absent(),
    this.parentPhone = const Value.absent(),
    this.alternativePhone = const Value.absent(),
    this.relationship = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountValue = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FamiliesTableCompanion.insert({
    this.id = const Value.absent(),
    required String parentName,
    required String parentPhone,
    this.alternativePhone = const Value.absent(),
    this.relationship = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountValue = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : parentName = Value(parentName),
       parentPhone = Value(parentPhone);
  static Insertable<FamilyRow> custom({
    Expression<int>? id,
    Expression<String>? parentName,
    Expression<String>? parentPhone,
    Expression<String>? alternativePhone,
    Expression<String>? relationship,
    Expression<String>? discountType,
    Expression<double>? discountValue,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (parentName != null) 'parent_name': parentName,
      if (parentPhone != null) 'parent_phone': parentPhone,
      if (alternativePhone != null) 'alternative_phone': alternativePhone,
      if (relationship != null) 'relationship': relationship,
      if (discountType != null) 'discount_type': discountType,
      if (discountValue != null) 'discount_value': discountValue,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FamiliesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? parentName,
    Value<String>? parentPhone,
    Value<String?>? alternativePhone,
    Value<String?>? relationship,
    Value<String?>? discountType,
    Value<double?>? discountValue,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return FamiliesTableCompanion(
      id: id ?? this.id,
      parentName: parentName ?? this.parentName,
      parentPhone: parentPhone ?? this.parentPhone,
      alternativePhone: alternativePhone ?? this.alternativePhone,
      relationship: relationship ?? this.relationship,
      discountType: discountType ?? this.discountType,
      discountValue: discountValue ?? this.discountValue,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (parentName.present) {
      map['parent_name'] = Variable<String>(parentName.value);
    }
    if (parentPhone.present) {
      map['parent_phone'] = Variable<String>(parentPhone.value);
    }
    if (alternativePhone.present) {
      map['alternative_phone'] = Variable<String>(alternativePhone.value);
    }
    if (relationship.present) {
      map['relationship'] = Variable<String>(relationship.value);
    }
    if (discountType.present) {
      map['discount_type'] = Variable<String>(discountType.value);
    }
    if (discountValue.present) {
      map['discount_value'] = Variable<double>(discountValue.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FamiliesTableCompanion(')
          ..write('id: $id, ')
          ..write('parentName: $parentName, ')
          ..write('parentPhone: $parentPhone, ')
          ..write('alternativePhone: $alternativePhone, ')
          ..write('relationship: $relationship, ')
          ..write('discountType: $discountType, ')
          ..write('discountValue: $discountValue, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PaymentPlansTableTable extends PaymentPlansTable
    with TableInfo<$PaymentPlansTableTable, PaymentPlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentPlansTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _defaultAmountMeta = const VerificationMeta(
    'defaultAmount',
  );
  @override
  late final GeneratedColumn<double> defaultAmount = GeneratedColumn<double>(
    'default_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysPerWeekMeta = const VerificationMeta(
    'daysPerWeek',
  );
  @override
  late final GeneratedColumn<int> daysPerWeek = GeneratedColumn<int>(
    'days_per_week',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    defaultAmount,
    daysPerWeek,
    description,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentPlanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('default_amount')) {
      context.handle(
        _defaultAmountMeta,
        defaultAmount.isAcceptableOrUnknown(
          data['default_amount']!,
          _defaultAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultAmountMeta);
    }
    if (data.containsKey('days_per_week')) {
      context.handle(
        _daysPerWeekMeta,
        daysPerWeek.isAcceptableOrUnknown(
          data['days_per_week']!,
          _daysPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentPlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentPlanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      defaultAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_amount'],
      )!,
      daysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_per_week'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $PaymentPlansTableTable createAlias(String alias) {
    return $PaymentPlansTableTable(attachedDatabase, alias);
  }
}

class PaymentPlanRow extends DataClass implements Insertable<PaymentPlanRow> {
  final int id;
  final String name;
  final double defaultAmount;
  final int? daysPerWeek;
  final String? description;
  final bool isActive;
  const PaymentPlanRow({
    required this.id,
    required this.name,
    required this.defaultAmount,
    this.daysPerWeek,
    this.description,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['default_amount'] = Variable<double>(defaultAmount);
    if (!nullToAbsent || daysPerWeek != null) {
      map['days_per_week'] = Variable<int>(daysPerWeek);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  PaymentPlansTableCompanion toCompanion(bool nullToAbsent) {
    return PaymentPlansTableCompanion(
      id: Value(id),
      name: Value(name),
      defaultAmount: Value(defaultAmount),
      daysPerWeek: daysPerWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(daysPerWeek),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isActive: Value(isActive),
    );
  }

  factory PaymentPlanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentPlanRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      defaultAmount: serializer.fromJson<double>(json['defaultAmount']),
      daysPerWeek: serializer.fromJson<int?>(json['daysPerWeek']),
      description: serializer.fromJson<String?>(json['description']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'defaultAmount': serializer.toJson<double>(defaultAmount),
      'daysPerWeek': serializer.toJson<int?>(daysPerWeek),
      'description': serializer.toJson<String?>(description),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  PaymentPlanRow copyWith({
    int? id,
    String? name,
    double? defaultAmount,
    Value<int?> daysPerWeek = const Value.absent(),
    Value<String?> description = const Value.absent(),
    bool? isActive,
  }) => PaymentPlanRow(
    id: id ?? this.id,
    name: name ?? this.name,
    defaultAmount: defaultAmount ?? this.defaultAmount,
    daysPerWeek: daysPerWeek.present ? daysPerWeek.value : this.daysPerWeek,
    description: description.present ? description.value : this.description,
    isActive: isActive ?? this.isActive,
  );
  PaymentPlanRow copyWithCompanion(PaymentPlansTableCompanion data) {
    return PaymentPlanRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      defaultAmount: data.defaultAmount.present
          ? data.defaultAmount.value
          : this.defaultAmount,
      daysPerWeek: data.daysPerWeek.present
          ? data.daysPerWeek.value
          : this.daysPerWeek,
      description: data.description.present
          ? data.description.value
          : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentPlanRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('defaultAmount: $defaultAmount, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, defaultAmount, daysPerWeek, description, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentPlanRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.defaultAmount == this.defaultAmount &&
          other.daysPerWeek == this.daysPerWeek &&
          other.description == this.description &&
          other.isActive == this.isActive);
}

class PaymentPlansTableCompanion extends UpdateCompanion<PaymentPlanRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> defaultAmount;
  final Value<int?> daysPerWeek;
  final Value<String?> description;
  final Value<bool> isActive;
  const PaymentPlansTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.defaultAmount = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  PaymentPlansTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double defaultAmount,
    this.daysPerWeek = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : name = Value(name),
       defaultAmount = Value(defaultAmount);
  static Insertable<PaymentPlanRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? defaultAmount,
    Expression<int>? daysPerWeek,
    Expression<String>? description,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (defaultAmount != null) 'default_amount': defaultAmount,
      if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
    });
  }

  PaymentPlansTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? defaultAmount,
    Value<int?>? daysPerWeek,
    Value<String?>? description,
    Value<bool>? isActive,
  }) {
    return PaymentPlansTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      defaultAmount: defaultAmount ?? this.defaultAmount,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (defaultAmount.present) {
      map['default_amount'] = Variable<double>(defaultAmount.value);
    }
    if (daysPerWeek.present) {
      map['days_per_week'] = Variable<int>(daysPerWeek.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentPlansTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('defaultAmount: $defaultAmount, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $StudentsTableTable extends StudentsTable
    with TableInfo<$StudentsTableTable, StudentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<int> scheduleId = GeneratedColumn<int>(
    'schedule_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES schedules (id)',
    ),
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<int> planId = GeneratedColumn<int>(
    'plan_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payment_plans (id)',
    ),
  );
  static const VerificationMeta _familyIdMeta = const VerificationMeta(
    'familyId',
  );
  @override
  late final GeneratedColumn<int> familyId = GeneratedColumn<int>(
    'family_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES families (id)',
    ),
  );
  static const VerificationMeta _feeTypeMeta = const VerificationMeta(
    'feeType',
  );
  @override
  late final GeneratedColumn<String> feeType = GeneratedColumn<String>(
    'fee_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('plan'),
  );
  static const VerificationMeta _customAmountMeta = const VerificationMeta(
    'customAmount',
  );
  @override
  late final GeneratedColumn<double> customAmount = GeneratedColumn<double>(
    'custom_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountTypeMeta = const VerificationMeta(
    'discountType',
  );
  @override
  late final GeneratedColumn<String> discountType = GeneratedColumn<String>(
    'discount_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountValueMeta = const VerificationMeta(
    'discountValue',
  );
  @override
  late final GeneratedColumn<double> discountValue = GeneratedColumn<double>(
    'discount_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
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
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    birthDate,
    phone,
    scheduleId,
    planId,
    familyId,
    feeType,
    customAmount,
    discountType,
    discountValue,
    notes,
    isActive,
    createdAt,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    }
    if (data.containsKey('family_id')) {
      context.handle(
        _familyIdMeta,
        familyId.isAcceptableOrUnknown(data['family_id']!, _familyIdMeta),
      );
    }
    if (data.containsKey('fee_type')) {
      context.handle(
        _feeTypeMeta,
        feeType.isAcceptableOrUnknown(data['fee_type']!, _feeTypeMeta),
      );
    }
    if (data.containsKey('custom_amount')) {
      context.handle(
        _customAmountMeta,
        customAmount.isAcceptableOrUnknown(
          data['custom_amount']!,
          _customAmountMeta,
        ),
      );
    }
    if (data.containsKey('discount_type')) {
      context.handle(
        _discountTypeMeta,
        discountType.isAcceptableOrUnknown(
          data['discount_type']!,
          _discountTypeMeta,
        ),
      );
    }
    if (data.containsKey('discount_value')) {
      context.handle(
        _discountValueMeta,
        discountValue.isAcceptableOrUnknown(
          data['discount_value']!,
          _discountValueMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schedule_id'],
      ),
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plan_id'],
      ),
      familyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}family_id'],
      ),
      feeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fee_type'],
      )!,
      customAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}custom_amount'],
      ),
      discountType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discount_type'],
      ),
      discountValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount_value'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $StudentsTableTable createAlias(String alias) {
    return $StudentsTableTable(attachedDatabase, alias);
  }
}

class StudentRow extends DataClass implements Insertable<StudentRow> {
  final int id;
  final String name;
  final DateTime? birthDate;
  final String? phone;
  final int? scheduleId;
  final int? planId;
  final int? familyId;
  final String feeType;
  final double? customAmount;
  final String? discountType;
  final double? discountValue;
  final String? notes;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? archivedAt;
  const StudentRow({
    required this.id,
    required this.name,
    this.birthDate,
    this.phone,
    this.scheduleId,
    this.planId,
    this.familyId,
    required this.feeType,
    this.customAmount,
    this.discountType,
    this.discountValue,
    this.notes,
    required this.isActive,
    required this.createdAt,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<DateTime>(birthDate);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || scheduleId != null) {
      map['schedule_id'] = Variable<int>(scheduleId);
    }
    if (!nullToAbsent || planId != null) {
      map['plan_id'] = Variable<int>(planId);
    }
    if (!nullToAbsent || familyId != null) {
      map['family_id'] = Variable<int>(familyId);
    }
    map['fee_type'] = Variable<String>(feeType);
    if (!nullToAbsent || customAmount != null) {
      map['custom_amount'] = Variable<double>(customAmount);
    }
    if (!nullToAbsent || discountType != null) {
      map['discount_type'] = Variable<String>(discountType);
    }
    if (!nullToAbsent || discountValue != null) {
      map['discount_value'] = Variable<double>(discountValue);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  StudentsTableCompanion toCompanion(bool nullToAbsent) {
    return StudentsTableCompanion(
      id: Value(id),
      name: Value(name),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      scheduleId: scheduleId == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleId),
      planId: planId == null && nullToAbsent
          ? const Value.absent()
          : Value(planId),
      familyId: familyId == null && nullToAbsent
          ? const Value.absent()
          : Value(familyId),
      feeType: Value(feeType),
      customAmount: customAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(customAmount),
      discountType: discountType == null && nullToAbsent
          ? const Value.absent()
          : Value(discountType),
      discountValue: discountValue == null && nullToAbsent
          ? const Value.absent()
          : Value(discountValue),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory StudentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      birthDate: serializer.fromJson<DateTime?>(json['birthDate']),
      phone: serializer.fromJson<String?>(json['phone']),
      scheduleId: serializer.fromJson<int?>(json['scheduleId']),
      planId: serializer.fromJson<int?>(json['planId']),
      familyId: serializer.fromJson<int?>(json['familyId']),
      feeType: serializer.fromJson<String>(json['feeType']),
      customAmount: serializer.fromJson<double?>(json['customAmount']),
      discountType: serializer.fromJson<String?>(json['discountType']),
      discountValue: serializer.fromJson<double?>(json['discountValue']),
      notes: serializer.fromJson<String?>(json['notes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'birthDate': serializer.toJson<DateTime?>(birthDate),
      'phone': serializer.toJson<String?>(phone),
      'scheduleId': serializer.toJson<int?>(scheduleId),
      'planId': serializer.toJson<int?>(planId),
      'familyId': serializer.toJson<int?>(familyId),
      'feeType': serializer.toJson<String>(feeType),
      'customAmount': serializer.toJson<double?>(customAmount),
      'discountType': serializer.toJson<String?>(discountType),
      'discountValue': serializer.toJson<double?>(discountValue),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  StudentRow copyWith({
    int? id,
    String? name,
    Value<DateTime?> birthDate = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<int?> scheduleId = const Value.absent(),
    Value<int?> planId = const Value.absent(),
    Value<int?> familyId = const Value.absent(),
    String? feeType,
    Value<double?> customAmount = const Value.absent(),
    Value<String?> discountType = const Value.absent(),
    Value<double?> discountValue = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => StudentRow(
    id: id ?? this.id,
    name: name ?? this.name,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    phone: phone.present ? phone.value : this.phone,
    scheduleId: scheduleId.present ? scheduleId.value : this.scheduleId,
    planId: planId.present ? planId.value : this.planId,
    familyId: familyId.present ? familyId.value : this.familyId,
    feeType: feeType ?? this.feeType,
    customAmount: customAmount.present ? customAmount.value : this.customAmount,
    discountType: discountType.present ? discountType.value : this.discountType,
    discountValue: discountValue.present
        ? discountValue.value
        : this.discountValue,
    notes: notes.present ? notes.value : this.notes,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  StudentRow copyWithCompanion(StudentsTableCompanion data) {
    return StudentRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      phone: data.phone.present ? data.phone.value : this.phone,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      planId: data.planId.present ? data.planId.value : this.planId,
      familyId: data.familyId.present ? data.familyId.value : this.familyId,
      feeType: data.feeType.present ? data.feeType.value : this.feeType,
      customAmount: data.customAmount.present
          ? data.customAmount.value
          : this.customAmount,
      discountType: data.discountType.present
          ? data.discountType.value
          : this.discountType,
      discountValue: data.discountValue.present
          ? data.discountValue.value
          : this.discountValue,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('phone: $phone, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('planId: $planId, ')
          ..write('familyId: $familyId, ')
          ..write('feeType: $feeType, ')
          ..write('customAmount: $customAmount, ')
          ..write('discountType: $discountType, ')
          ..write('discountValue: $discountValue, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    birthDate,
    phone,
    scheduleId,
    planId,
    familyId,
    feeType,
    customAmount,
    discountType,
    discountValue,
    notes,
    isActive,
    createdAt,
    archivedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.birthDate == this.birthDate &&
          other.phone == this.phone &&
          other.scheduleId == this.scheduleId &&
          other.planId == this.planId &&
          other.familyId == this.familyId &&
          other.feeType == this.feeType &&
          other.customAmount == this.customAmount &&
          other.discountType == this.discountType &&
          other.discountValue == this.discountValue &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.archivedAt == this.archivedAt);
}

class StudentsTableCompanion extends UpdateCompanion<StudentRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime?> birthDate;
  final Value<String?> phone;
  final Value<int?> scheduleId;
  final Value<int?> planId;
  final Value<int?> familyId;
  final Value<String> feeType;
  final Value<double?> customAmount;
  final Value<String?> discountType;
  final Value<double?> discountValue;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime?> archivedAt;
  const StudentsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.phone = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.planId = const Value.absent(),
    this.familyId = const Value.absent(),
    this.feeType = const Value.absent(),
    this.customAmount = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountValue = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  StudentsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.birthDate = const Value.absent(),
    this.phone = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.planId = const Value.absent(),
    this.familyId = const Value.absent(),
    this.feeType = const Value.absent(),
    this.customAmount = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountValue = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<StudentRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? birthDate,
    Expression<String>? phone,
    Expression<int>? scheduleId,
    Expression<int>? planId,
    Expression<int>? familyId,
    Expression<String>? feeType,
    Expression<double>? customAmount,
    Expression<String>? discountType,
    Expression<double>? discountValue,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (birthDate != null) 'birth_date': birthDate,
      if (phone != null) 'phone': phone,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (planId != null) 'plan_id': planId,
      if (familyId != null) 'family_id': familyId,
      if (feeType != null) 'fee_type': feeType,
      if (customAmount != null) 'custom_amount': customAmount,
      if (discountType != null) 'discount_type': discountType,
      if (discountValue != null) 'discount_value': discountValue,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  StudentsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime?>? birthDate,
    Value<String?>? phone,
    Value<int?>? scheduleId,
    Value<int?>? planId,
    Value<int?>? familyId,
    Value<String>? feeType,
    Value<double?>? customAmount,
    Value<String?>? discountType,
    Value<double?>? discountValue,
    Value<String?>? notes,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime?>? archivedAt,
  }) {
    return StudentsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      phone: phone ?? this.phone,
      scheduleId: scheduleId ?? this.scheduleId,
      planId: planId ?? this.planId,
      familyId: familyId ?? this.familyId,
      feeType: feeType ?? this.feeType,
      customAmount: customAmount ?? this.customAmount,
      discountType: discountType ?? this.discountType,
      discountValue: discountValue ?? this.discountValue,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<int>(scheduleId.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<int>(planId.value);
    }
    if (familyId.present) {
      map['family_id'] = Variable<int>(familyId.value);
    }
    if (feeType.present) {
      map['fee_type'] = Variable<String>(feeType.value);
    }
    if (customAmount.present) {
      map['custom_amount'] = Variable<double>(customAmount.value);
    }
    if (discountType.present) {
      map['discount_type'] = Variable<String>(discountType.value);
    }
    if (discountValue.present) {
      map['discount_value'] = Variable<double>(discountValue.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('phone: $phone, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('planId: $planId, ')
          ..write('familyId: $familyId, ')
          ..write('feeType: $feeType, ')
          ..write('customAmount: $customAmount, ')
          ..write('discountType: $discountType, ')
          ..write('discountValue: $discountValue, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $StudentNotesTableTable extends StudentNotesTable
    with TableInfo<$StudentNotesTableTable, StudentNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentNotesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    content,
    category,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentNoteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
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
  $StudentNotesTableTable createAlias(String alias) {
    return $StudentNotesTableTable(attachedDatabase, alias);
  }
}

class StudentNoteRow extends DataClass implements Insertable<StudentNoteRow> {
  final int id;
  final int studentId;
  final String content;
  final String category;
  final DateTime createdAt;
  final DateTime updatedAt;
  const StudentNoteRow({
    required this.id,
    required this.studentId,
    required this.content,
    required this.category,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['content'] = Variable<String>(content);
    map['category'] = Variable<String>(category);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StudentNotesTableCompanion toCompanion(bool nullToAbsent) {
    return StudentNotesTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      content: Value(content),
      category: Value(category),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory StudentNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentNoteRow(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      content: serializer.fromJson<String>(json['content']),
      category: serializer.fromJson<String>(json['category']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'content': serializer.toJson<String>(content),
      'category': serializer.toJson<String>(category),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StudentNoteRow copyWith({
    int? id,
    int? studentId,
    String? content,
    String? category,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => StudentNoteRow(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    content: content ?? this.content,
    category: category ?? this.category,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StudentNoteRow copyWithCompanion(StudentNotesTableCompanion data) {
    return StudentNoteRow(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      content: data.content.present ? data.content.value : this.content,
      category: data.category.present ? data.category.value : this.category,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentNoteRow(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('content: $content, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, studentId, content, category, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentNoteRow &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.content == this.content &&
          other.category == this.category &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StudentNotesTableCompanion extends UpdateCompanion<StudentNoteRow> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<String> content;
  final Value<String> category;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const StudentNotesTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.content = const Value.absent(),
    this.category = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  StudentNotesTableCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required String content,
    this.category = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : studentId = Value(studentId),
       content = Value(content);
  static Insertable<StudentNoteRow> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<String>? content,
    Expression<String>? category,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (content != null) 'content': content,
      if (category != null) 'category': category,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  StudentNotesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<String>? content,
    Value<String>? category,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return StudentNotesTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      content: content ?? this.content,
      category: category ?? this.category,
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
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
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
    return (StringBuffer('StudentNotesTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('content: $content, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MonthlyPaymentsTableTable extends MonthlyPaymentsTable
    with TableInfo<$MonthlyPaymentsTableTable, MonthlyPaymentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyPaymentsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _monthYearMeta = const VerificationMeta(
    'monthYear',
  );
  @override
  late final GeneratedColumn<String> monthYear = GeneratedColumn<String>(
    'month_year',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 7,
      maxTextLength: 7,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseAmountMeta = const VerificationMeta(
    'baseAmount',
  );
  @override
  late final GeneratedColumn<double> baseAmount = GeneratedColumn<double>(
    'base_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discountAmountMeta = const VerificationMeta(
    'discountAmount',
  );
  @override
  late final GeneratedColumn<double> discountAmount = GeneratedColumn<double>(
    'discount_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _requiredAmountMeta = const VerificationMeta(
    'requiredAmount',
  );
  @override
  late final GeneratedColumn<double> requiredAmount = GeneratedColumn<double>(
    'required_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unpaid'),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    monthYear,
    baseAmount,
    discountAmount,
    requiredAmount,
    paidAmount,
    status,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyPaymentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('month_year')) {
      context.handle(
        _monthYearMeta,
        monthYear.isAcceptableOrUnknown(data['month_year']!, _monthYearMeta),
      );
    } else if (isInserting) {
      context.missing(_monthYearMeta);
    }
    if (data.containsKey('base_amount')) {
      context.handle(
        _baseAmountMeta,
        baseAmount.isAcceptableOrUnknown(data['base_amount']!, _baseAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_baseAmountMeta);
    }
    if (data.containsKey('discount_amount')) {
      context.handle(
        _discountAmountMeta,
        discountAmount.isAcceptableOrUnknown(
          data['discount_amount']!,
          _discountAmountMeta,
        ),
      );
    }
    if (data.containsKey('required_amount')) {
      context.handle(
        _requiredAmountMeta,
        requiredAmount.isAcceptableOrUnknown(
          data['required_amount']!,
          _requiredAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requiredAmountMeta);
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {studentId, monthYear},
  ];
  @override
  MonthlyPaymentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyPaymentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      monthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month_year'],
      )!,
      baseAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}base_amount'],
      )!,
      discountAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount_amount'],
      )!,
      requiredAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}required_amount'],
      )!,
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MonthlyPaymentsTableTable createAlias(String alias) {
    return $MonthlyPaymentsTableTable(attachedDatabase, alias);
  }
}

class MonthlyPaymentRow extends DataClass
    implements Insertable<MonthlyPaymentRow> {
  final int id;
  final int studentId;
  final String monthYear;
  final double baseAmount;
  final double discountAmount;
  final double requiredAmount;
  final double paidAmount;
  final String status;
  final String? notes;
  final DateTime createdAt;
  const MonthlyPaymentRow({
    required this.id,
    required this.studentId,
    required this.monthYear,
    required this.baseAmount,
    required this.discountAmount,
    required this.requiredAmount,
    required this.paidAmount,
    required this.status,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['month_year'] = Variable<String>(monthYear);
    map['base_amount'] = Variable<double>(baseAmount);
    map['discount_amount'] = Variable<double>(discountAmount);
    map['required_amount'] = Variable<double>(requiredAmount);
    map['paid_amount'] = Variable<double>(paidAmount);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MonthlyPaymentsTableCompanion toCompanion(bool nullToAbsent) {
    return MonthlyPaymentsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      monthYear: Value(monthYear),
      baseAmount: Value(baseAmount),
      discountAmount: Value(discountAmount),
      requiredAmount: Value(requiredAmount),
      paidAmount: Value(paidAmount),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory MonthlyPaymentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyPaymentRow(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      monthYear: serializer.fromJson<String>(json['monthYear']),
      baseAmount: serializer.fromJson<double>(json['baseAmount']),
      discountAmount: serializer.fromJson<double>(json['discountAmount']),
      requiredAmount: serializer.fromJson<double>(json['requiredAmount']),
      paidAmount: serializer.fromJson<double>(json['paidAmount']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'monthYear': serializer.toJson<String>(monthYear),
      'baseAmount': serializer.toJson<double>(baseAmount),
      'discountAmount': serializer.toJson<double>(discountAmount),
      'requiredAmount': serializer.toJson<double>(requiredAmount),
      'paidAmount': serializer.toJson<double>(paidAmount),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MonthlyPaymentRow copyWith({
    int? id,
    int? studentId,
    String? monthYear,
    double? baseAmount,
    double? discountAmount,
    double? requiredAmount,
    double? paidAmount,
    String? status,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => MonthlyPaymentRow(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    monthYear: monthYear ?? this.monthYear,
    baseAmount: baseAmount ?? this.baseAmount,
    discountAmount: discountAmount ?? this.discountAmount,
    requiredAmount: requiredAmount ?? this.requiredAmount,
    paidAmount: paidAmount ?? this.paidAmount,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  MonthlyPaymentRow copyWithCompanion(MonthlyPaymentsTableCompanion data) {
    return MonthlyPaymentRow(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      monthYear: data.monthYear.present ? data.monthYear.value : this.monthYear,
      baseAmount: data.baseAmount.present
          ? data.baseAmount.value
          : this.baseAmount,
      discountAmount: data.discountAmount.present
          ? data.discountAmount.value
          : this.discountAmount,
      requiredAmount: data.requiredAmount.present
          ? data.requiredAmount.value
          : this.requiredAmount,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyPaymentRow(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('monthYear: $monthYear, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('requiredAmount: $requiredAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    monthYear,
    baseAmount,
    discountAmount,
    requiredAmount,
    paidAmount,
    status,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyPaymentRow &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.monthYear == this.monthYear &&
          other.baseAmount == this.baseAmount &&
          other.discountAmount == this.discountAmount &&
          other.requiredAmount == this.requiredAmount &&
          other.paidAmount == this.paidAmount &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class MonthlyPaymentsTableCompanion extends UpdateCompanion<MonthlyPaymentRow> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<String> monthYear;
  final Value<double> baseAmount;
  final Value<double> discountAmount;
  final Value<double> requiredAmount;
  final Value<double> paidAmount;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const MonthlyPaymentsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.monthYear = const Value.absent(),
    this.baseAmount = const Value.absent(),
    this.discountAmount = const Value.absent(),
    this.requiredAmount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MonthlyPaymentsTableCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required String monthYear,
    required double baseAmount,
    this.discountAmount = const Value.absent(),
    required double requiredAmount,
    this.paidAmount = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : studentId = Value(studentId),
       monthYear = Value(monthYear),
       baseAmount = Value(baseAmount),
       requiredAmount = Value(requiredAmount);
  static Insertable<MonthlyPaymentRow> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<String>? monthYear,
    Expression<double>? baseAmount,
    Expression<double>? discountAmount,
    Expression<double>? requiredAmount,
    Expression<double>? paidAmount,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (monthYear != null) 'month_year': monthYear,
      if (baseAmount != null) 'base_amount': baseAmount,
      if (discountAmount != null) 'discount_amount': discountAmount,
      if (requiredAmount != null) 'required_amount': requiredAmount,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MonthlyPaymentsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<String>? monthYear,
    Value<double>? baseAmount,
    Value<double>? discountAmount,
    Value<double>? requiredAmount,
    Value<double>? paidAmount,
    Value<String>? status,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return MonthlyPaymentsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      monthYear: monthYear ?? this.monthYear,
      baseAmount: baseAmount ?? this.baseAmount,
      discountAmount: discountAmount ?? this.discountAmount,
      requiredAmount: requiredAmount ?? this.requiredAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (monthYear.present) {
      map['month_year'] = Variable<String>(monthYear.value);
    }
    if (baseAmount.present) {
      map['base_amount'] = Variable<double>(baseAmount.value);
    }
    if (discountAmount.present) {
      map['discount_amount'] = Variable<double>(discountAmount.value);
    }
    if (requiredAmount.present) {
      map['required_amount'] = Variable<double>(requiredAmount.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyPaymentsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('monthYear: $monthYear, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('requiredAmount: $requiredAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PaymentTransactionsTableTable extends PaymentTransactionsTable
    with TableInfo<$PaymentTransactionsTableTable, PaymentTransactionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentTransactionsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _monthlyPaymentIdMeta = const VerificationMeta(
    'monthlyPaymentId',
  );
  @override
  late final GeneratedColumn<int> monthlyPaymentId = GeneratedColumn<int>(
    'monthly_payment_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES monthly_payments (id)',
    ),
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    monthlyPaymentId,
    batchId,
    amount,
    paidAt,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentTransactionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('monthly_payment_id')) {
      context.handle(
        _monthlyPaymentIdMeta,
        monthlyPaymentId.isAcceptableOrUnknown(
          data['monthly_payment_id']!,
          _monthlyPaymentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyPaymentIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentTransactionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentTransactionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monthlyPaymentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_payment_id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PaymentTransactionsTableTable createAlias(String alias) {
    return $PaymentTransactionsTableTable(attachedDatabase, alias);
  }
}

class PaymentTransactionRow extends DataClass
    implements Insertable<PaymentTransactionRow> {
  final int id;
  final int monthlyPaymentId;
  final String? batchId;
  final double amount;
  final DateTime paidAt;
  final String? notes;
  const PaymentTransactionRow({
    required this.id,
    required this.monthlyPaymentId,
    this.batchId,
    required this.amount,
    required this.paidAt,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['monthly_payment_id'] = Variable<int>(monthlyPaymentId);
    if (!nullToAbsent || batchId != null) {
      map['batch_id'] = Variable<String>(batchId);
    }
    map['amount'] = Variable<double>(amount);
    map['paid_at'] = Variable<DateTime>(paidAt);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PaymentTransactionsTableCompanion toCompanion(bool nullToAbsent) {
    return PaymentTransactionsTableCompanion(
      id: Value(id),
      monthlyPaymentId: Value(monthlyPaymentId),
      batchId: batchId == null && nullToAbsent
          ? const Value.absent()
          : Value(batchId),
      amount: Value(amount),
      paidAt: Value(paidAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PaymentTransactionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentTransactionRow(
      id: serializer.fromJson<int>(json['id']),
      monthlyPaymentId: serializer.fromJson<int>(json['monthlyPaymentId']),
      batchId: serializer.fromJson<String?>(json['batchId']),
      amount: serializer.fromJson<double>(json['amount']),
      paidAt: serializer.fromJson<DateTime>(json['paidAt']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthlyPaymentId': serializer.toJson<int>(monthlyPaymentId),
      'batchId': serializer.toJson<String?>(batchId),
      'amount': serializer.toJson<double>(amount),
      'paidAt': serializer.toJson<DateTime>(paidAt),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PaymentTransactionRow copyWith({
    int? id,
    int? monthlyPaymentId,
    Value<String?> batchId = const Value.absent(),
    double? amount,
    DateTime? paidAt,
    Value<String?> notes = const Value.absent(),
  }) => PaymentTransactionRow(
    id: id ?? this.id,
    monthlyPaymentId: monthlyPaymentId ?? this.monthlyPaymentId,
    batchId: batchId.present ? batchId.value : this.batchId,
    amount: amount ?? this.amount,
    paidAt: paidAt ?? this.paidAt,
    notes: notes.present ? notes.value : this.notes,
  );
  PaymentTransactionRow copyWithCompanion(
    PaymentTransactionsTableCompanion data,
  ) {
    return PaymentTransactionRow(
      id: data.id.present ? data.id.value : this.id,
      monthlyPaymentId: data.monthlyPaymentId.present
          ? data.monthlyPaymentId.value
          : this.monthlyPaymentId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentTransactionRow(')
          ..write('id: $id, ')
          ..write('monthlyPaymentId: $monthlyPaymentId, ')
          ..write('batchId: $batchId, ')
          ..write('amount: $amount, ')
          ..write('paidAt: $paidAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, monthlyPaymentId, batchId, amount, paidAt, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentTransactionRow &&
          other.id == this.id &&
          other.monthlyPaymentId == this.monthlyPaymentId &&
          other.batchId == this.batchId &&
          other.amount == this.amount &&
          other.paidAt == this.paidAt &&
          other.notes == this.notes);
}

class PaymentTransactionsTableCompanion
    extends UpdateCompanion<PaymentTransactionRow> {
  final Value<int> id;
  final Value<int> monthlyPaymentId;
  final Value<String?> batchId;
  final Value<double> amount;
  final Value<DateTime> paidAt;
  final Value<String?> notes;
  const PaymentTransactionsTableCompanion({
    this.id = const Value.absent(),
    this.monthlyPaymentId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.notes = const Value.absent(),
  });
  PaymentTransactionsTableCompanion.insert({
    this.id = const Value.absent(),
    required int monthlyPaymentId,
    this.batchId = const Value.absent(),
    required double amount,
    this.paidAt = const Value.absent(),
    this.notes = const Value.absent(),
  }) : monthlyPaymentId = Value(monthlyPaymentId),
       amount = Value(amount);
  static Insertable<PaymentTransactionRow> custom({
    Expression<int>? id,
    Expression<int>? monthlyPaymentId,
    Expression<String>? batchId,
    Expression<double>? amount,
    Expression<DateTime>? paidAt,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthlyPaymentId != null) 'monthly_payment_id': monthlyPaymentId,
      if (batchId != null) 'batch_id': batchId,
      if (amount != null) 'amount': amount,
      if (paidAt != null) 'paid_at': paidAt,
      if (notes != null) 'notes': notes,
    });
  }

  PaymentTransactionsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? monthlyPaymentId,
    Value<String?>? batchId,
    Value<double>? amount,
    Value<DateTime>? paidAt,
    Value<String?>? notes,
  }) {
    return PaymentTransactionsTableCompanion(
      id: id ?? this.id,
      monthlyPaymentId: monthlyPaymentId ?? this.monthlyPaymentId,
      batchId: batchId ?? this.batchId,
      amount: amount ?? this.amount,
      paidAt: paidAt ?? this.paidAt,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthlyPaymentId.present) {
      map['monthly_payment_id'] = Variable<int>(monthlyPaymentId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentTransactionsTableCompanion(')
          ..write('id: $id, ')
          ..write('monthlyPaymentId: $monthlyPaymentId, ')
          ..write('batchId: $batchId, ')
          ..write('amount: $amount, ')
          ..write('paidAt: $paidAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTableTable extends ExpensesTable
    with TableInfo<$ExpensesTableTable, ExpenseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTableTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: const Constant('supplies'),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    amount,
    category,
    date,
    notes,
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
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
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
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $ExpensesTableTable createAlias(String alias) {
    return $ExpensesTableTable(attachedDatabase, alias);
  }
}

class ExpenseRow extends DataClass implements Insertable<ExpenseRow> {
  final int id;
  final String title;
  final double amount;
  final String category;
  final String date;
  final String? notes;
  const ExpenseRow({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['amount'] = Variable<double>(amount);
    map['category'] = Variable<String>(category);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  ExpensesTableCompanion toCompanion(bool nullToAbsent) {
    return ExpensesTableCompanion(
      id: Value(id),
      title: Value(title),
      amount: Value(amount),
      category: Value(category),
      date: Value(date),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory ExpenseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      amount: serializer.fromJson<double>(json['amount']),
      category: serializer.fromJson<String>(json['category']),
      date: serializer.fromJson<String>(json['date']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'amount': serializer.toJson<double>(amount),
      'category': serializer.toJson<String>(category),
      'date': serializer.toJson<String>(date),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  ExpenseRow copyWith({
    int? id,
    String? title,
    double? amount,
    String? category,
    String? date,
    Value<String?> notes = const Value.absent(),
  }) => ExpenseRow(
    id: id ?? this.id,
    title: title ?? this.title,
    amount: amount ?? this.amount,
    category: category ?? this.category,
    date: date ?? this.date,
    notes: notes.present ? notes.value : this.notes,
  );
  ExpenseRow copyWithCompanion(ExpensesTableCompanion data) {
    return ExpenseRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      amount: data.amount.present ? data.amount.value : this.amount,
      category: data.category.present ? data.category.value : this.category,
      date: data.date.present ? data.date.value : this.date,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('date: $date, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, amount, category, date, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.amount == this.amount &&
          other.category == this.category &&
          other.date == this.date &&
          other.notes == this.notes);
}

class ExpensesTableCompanion extends UpdateCompanion<ExpenseRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<double> amount;
  final Value<String> category;
  final Value<String> date;
  final Value<String?> notes;
  const ExpensesTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.amount = const Value.absent(),
    this.category = const Value.absent(),
    this.date = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ExpensesTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required double amount,
    this.category = const Value.absent(),
    required String date,
    this.notes = const Value.absent(),
  }) : title = Value(title),
       amount = Value(amount),
       date = Value(date);
  static Insertable<ExpenseRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<double>? amount,
    Expression<String>? category,
    Expression<String>? date,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (amount != null) 'amount': amount,
      if (category != null) 'category': category,
      if (date != null) 'date': date,
      if (notes != null) 'notes': notes,
    });
  }

  ExpensesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<double>? amount,
    Value<String>? category,
    Value<String>? date,
    Value<String?>? notes,
  }) {
    return ExpensesTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      notes: notes ?? this.notes,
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
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('date: $date, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $StudentProgressTableTable extends StudentProgressTable
    with TableInfo<$StudentProgressTableTable, StudentProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentProgressTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memorizationLevelMeta = const VerificationMeta(
    'memorizationLevel',
  );
  @override
  late final GeneratedColumn<String> memorizationLevel =
      GeneratedColumn<String>(
        'memorization_level',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tajweedLevelMeta = const VerificationMeta(
    'tajweedLevel',
  );
  @override
  late final GeneratedColumn<String> tajweedLevel = GeneratedColumn<String>(
    'tajweed_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _readingLevelMeta = const VerificationMeta(
    'readingLevel',
  );
  @override
  late final GeneratedColumn<String> readingLevel = GeneratedColumn<String>(
    'reading_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _behaviorLevelMeta = const VerificationMeta(
    'behaviorLevel',
  );
  @override
  late final GeneratedColumn<String> behaviorLevel = GeneratedColumn<String>(
    'behavior_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _strengthsMeta = const VerificationMeta(
    'strengths',
  );
  @override
  late final GeneratedColumn<String> strengths = GeneratedColumn<String>(
    'strengths',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _improvementAreasMeta = const VerificationMeta(
    'improvementAreas',
  );
  @override
  late final GeneratedColumn<String> improvementAreas = GeneratedColumn<String>(
    'improvement_areas',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    date,
    memorizationLevel,
    tajweedLevel,
    readingLevel,
    behaviorLevel,
    strengths,
    improvementAreas,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentProgressRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('memorization_level')) {
      context.handle(
        _memorizationLevelMeta,
        memorizationLevel.isAcceptableOrUnknown(
          data['memorization_level']!,
          _memorizationLevelMeta,
        ),
      );
    }
    if (data.containsKey('tajweed_level')) {
      context.handle(
        _tajweedLevelMeta,
        tajweedLevel.isAcceptableOrUnknown(
          data['tajweed_level']!,
          _tajweedLevelMeta,
        ),
      );
    }
    if (data.containsKey('reading_level')) {
      context.handle(
        _readingLevelMeta,
        readingLevel.isAcceptableOrUnknown(
          data['reading_level']!,
          _readingLevelMeta,
        ),
      );
    }
    if (data.containsKey('behavior_level')) {
      context.handle(
        _behaviorLevelMeta,
        behaviorLevel.isAcceptableOrUnknown(
          data['behavior_level']!,
          _behaviorLevelMeta,
        ),
      );
    }
    if (data.containsKey('strengths')) {
      context.handle(
        _strengthsMeta,
        strengths.isAcceptableOrUnknown(data['strengths']!, _strengthsMeta),
      );
    }
    if (data.containsKey('improvement_areas')) {
      context.handle(
        _improvementAreasMeta,
        improvementAreas.isAcceptableOrUnknown(
          data['improvement_areas']!,
          _improvementAreasMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentProgressRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      memorizationLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memorization_level'],
      ),
      tajweedLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tajweed_level'],
      ),
      readingLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reading_level'],
      ),
      behaviorLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}behavior_level'],
      ),
      strengths: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strengths'],
      ),
      improvementAreas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}improvement_areas'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $StudentProgressTableTable createAlias(String alias) {
    return $StudentProgressTableTable(attachedDatabase, alias);
  }
}

class StudentProgressRow extends DataClass
    implements Insertable<StudentProgressRow> {
  final int id;
  final int studentId;
  final String date;
  final String? memorizationLevel;
  final String? tajweedLevel;
  final String? readingLevel;
  final String? behaviorLevel;
  final String? strengths;
  final String? improvementAreas;
  final String? notes;
  const StudentProgressRow({
    required this.id,
    required this.studentId,
    required this.date,
    this.memorizationLevel,
    this.tajweedLevel,
    this.readingLevel,
    this.behaviorLevel,
    this.strengths,
    this.improvementAreas,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || memorizationLevel != null) {
      map['memorization_level'] = Variable<String>(memorizationLevel);
    }
    if (!nullToAbsent || tajweedLevel != null) {
      map['tajweed_level'] = Variable<String>(tajweedLevel);
    }
    if (!nullToAbsent || readingLevel != null) {
      map['reading_level'] = Variable<String>(readingLevel);
    }
    if (!nullToAbsent || behaviorLevel != null) {
      map['behavior_level'] = Variable<String>(behaviorLevel);
    }
    if (!nullToAbsent || strengths != null) {
      map['strengths'] = Variable<String>(strengths);
    }
    if (!nullToAbsent || improvementAreas != null) {
      map['improvement_areas'] = Variable<String>(improvementAreas);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  StudentProgressTableCompanion toCompanion(bool nullToAbsent) {
    return StudentProgressTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      date: Value(date),
      memorizationLevel: memorizationLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(memorizationLevel),
      tajweedLevel: tajweedLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(tajweedLevel),
      readingLevel: readingLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(readingLevel),
      behaviorLevel: behaviorLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(behaviorLevel),
      strengths: strengths == null && nullToAbsent
          ? const Value.absent()
          : Value(strengths),
      improvementAreas: improvementAreas == null && nullToAbsent
          ? const Value.absent()
          : Value(improvementAreas),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory StudentProgressRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentProgressRow(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      date: serializer.fromJson<String>(json['date']),
      memorizationLevel: serializer.fromJson<String?>(
        json['memorizationLevel'],
      ),
      tajweedLevel: serializer.fromJson<String?>(json['tajweedLevel']),
      readingLevel: serializer.fromJson<String?>(json['readingLevel']),
      behaviorLevel: serializer.fromJson<String?>(json['behaviorLevel']),
      strengths: serializer.fromJson<String?>(json['strengths']),
      improvementAreas: serializer.fromJson<String?>(json['improvementAreas']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'date': serializer.toJson<String>(date),
      'memorizationLevel': serializer.toJson<String?>(memorizationLevel),
      'tajweedLevel': serializer.toJson<String?>(tajweedLevel),
      'readingLevel': serializer.toJson<String?>(readingLevel),
      'behaviorLevel': serializer.toJson<String?>(behaviorLevel),
      'strengths': serializer.toJson<String?>(strengths),
      'improvementAreas': serializer.toJson<String?>(improvementAreas),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  StudentProgressRow copyWith({
    int? id,
    int? studentId,
    String? date,
    Value<String?> memorizationLevel = const Value.absent(),
    Value<String?> tajweedLevel = const Value.absent(),
    Value<String?> readingLevel = const Value.absent(),
    Value<String?> behaviorLevel = const Value.absent(),
    Value<String?> strengths = const Value.absent(),
    Value<String?> improvementAreas = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => StudentProgressRow(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    date: date ?? this.date,
    memorizationLevel: memorizationLevel.present
        ? memorizationLevel.value
        : this.memorizationLevel,
    tajweedLevel: tajweedLevel.present ? tajweedLevel.value : this.tajweedLevel,
    readingLevel: readingLevel.present ? readingLevel.value : this.readingLevel,
    behaviorLevel: behaviorLevel.present
        ? behaviorLevel.value
        : this.behaviorLevel,
    strengths: strengths.present ? strengths.value : this.strengths,
    improvementAreas: improvementAreas.present
        ? improvementAreas.value
        : this.improvementAreas,
    notes: notes.present ? notes.value : this.notes,
  );
  StudentProgressRow copyWithCompanion(StudentProgressTableCompanion data) {
    return StudentProgressRow(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      date: data.date.present ? data.date.value : this.date,
      memorizationLevel: data.memorizationLevel.present
          ? data.memorizationLevel.value
          : this.memorizationLevel,
      tajweedLevel: data.tajweedLevel.present
          ? data.tajweedLevel.value
          : this.tajweedLevel,
      readingLevel: data.readingLevel.present
          ? data.readingLevel.value
          : this.readingLevel,
      behaviorLevel: data.behaviorLevel.present
          ? data.behaviorLevel.value
          : this.behaviorLevel,
      strengths: data.strengths.present ? data.strengths.value : this.strengths,
      improvementAreas: data.improvementAreas.present
          ? data.improvementAreas.value
          : this.improvementAreas,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentProgressRow(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('date: $date, ')
          ..write('memorizationLevel: $memorizationLevel, ')
          ..write('tajweedLevel: $tajweedLevel, ')
          ..write('readingLevel: $readingLevel, ')
          ..write('behaviorLevel: $behaviorLevel, ')
          ..write('strengths: $strengths, ')
          ..write('improvementAreas: $improvementAreas, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    date,
    memorizationLevel,
    tajweedLevel,
    readingLevel,
    behaviorLevel,
    strengths,
    improvementAreas,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentProgressRow &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.date == this.date &&
          other.memorizationLevel == this.memorizationLevel &&
          other.tajweedLevel == this.tajweedLevel &&
          other.readingLevel == this.readingLevel &&
          other.behaviorLevel == this.behaviorLevel &&
          other.strengths == this.strengths &&
          other.improvementAreas == this.improvementAreas &&
          other.notes == this.notes);
}

class StudentProgressTableCompanion
    extends UpdateCompanion<StudentProgressRow> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<String> date;
  final Value<String?> memorizationLevel;
  final Value<String?> tajweedLevel;
  final Value<String?> readingLevel;
  final Value<String?> behaviorLevel;
  final Value<String?> strengths;
  final Value<String?> improvementAreas;
  final Value<String?> notes;
  const StudentProgressTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.date = const Value.absent(),
    this.memorizationLevel = const Value.absent(),
    this.tajweedLevel = const Value.absent(),
    this.readingLevel = const Value.absent(),
    this.behaviorLevel = const Value.absent(),
    this.strengths = const Value.absent(),
    this.improvementAreas = const Value.absent(),
    this.notes = const Value.absent(),
  });
  StudentProgressTableCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required String date,
    this.memorizationLevel = const Value.absent(),
    this.tajweedLevel = const Value.absent(),
    this.readingLevel = const Value.absent(),
    this.behaviorLevel = const Value.absent(),
    this.strengths = const Value.absent(),
    this.improvementAreas = const Value.absent(),
    this.notes = const Value.absent(),
  }) : studentId = Value(studentId),
       date = Value(date);
  static Insertable<StudentProgressRow> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<String>? date,
    Expression<String>? memorizationLevel,
    Expression<String>? tajweedLevel,
    Expression<String>? readingLevel,
    Expression<String>? behaviorLevel,
    Expression<String>? strengths,
    Expression<String>? improvementAreas,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (date != null) 'date': date,
      if (memorizationLevel != null) 'memorization_level': memorizationLevel,
      if (tajweedLevel != null) 'tajweed_level': tajweedLevel,
      if (readingLevel != null) 'reading_level': readingLevel,
      if (behaviorLevel != null) 'behavior_level': behaviorLevel,
      if (strengths != null) 'strengths': strengths,
      if (improvementAreas != null) 'improvement_areas': improvementAreas,
      if (notes != null) 'notes': notes,
    });
  }

  StudentProgressTableCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<String>? date,
    Value<String?>? memorizationLevel,
    Value<String?>? tajweedLevel,
    Value<String?>? readingLevel,
    Value<String?>? behaviorLevel,
    Value<String?>? strengths,
    Value<String?>? improvementAreas,
    Value<String?>? notes,
  }) {
    return StudentProgressTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      date: date ?? this.date,
      memorizationLevel: memorizationLevel ?? this.memorizationLevel,
      tajweedLevel: tajweedLevel ?? this.tajweedLevel,
      readingLevel: readingLevel ?? this.readingLevel,
      behaviorLevel: behaviorLevel ?? this.behaviorLevel,
      strengths: strengths ?? this.strengths,
      improvementAreas: improvementAreas ?? this.improvementAreas,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (memorizationLevel.present) {
      map['memorization_level'] = Variable<String>(memorizationLevel.value);
    }
    if (tajweedLevel.present) {
      map['tajweed_level'] = Variable<String>(tajweedLevel.value);
    }
    if (readingLevel.present) {
      map['reading_level'] = Variable<String>(readingLevel.value);
    }
    if (behaviorLevel.present) {
      map['behavior_level'] = Variable<String>(behaviorLevel.value);
    }
    if (strengths.present) {
      map['strengths'] = Variable<String>(strengths.value);
    }
    if (improvementAreas.present) {
      map['improvement_areas'] = Variable<String>(improvementAreas.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentProgressTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('date: $date, ')
          ..write('memorizationLevel: $memorizationLevel, ')
          ..write('tajweedLevel: $tajweedLevel, ')
          ..write('readingLevel: $readingLevel, ')
          ..write('behaviorLevel: $behaviorLevel, ')
          ..write('strengths: $strengths, ')
          ..write('improvementAreas: $improvementAreas, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $SessionsTableTable extends SessionsTable
    with TableInfo<$SessionsTableTable, SessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<int> scheduleId = GeneratedColumn<int>(
    'schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES schedules (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('held'),
  );
  static const VerificationMeta _cancellationReasonMeta =
      const VerificationMeta('cancellationReason');
  @override
  late final GeneratedColumn<String> cancellationReason =
      GeneratedColumn<String>(
        'cancellation_reason',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scheduleId,
    date,
    status,
    cancellationReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('cancellation_reason')) {
      context.handle(
        _cancellationReasonMeta,
        cancellationReason.isAcceptableOrUnknown(
          data['cancellation_reason']!,
          _cancellationReasonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {scheduleId, date},
  ];
  @override
  SessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schedule_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      cancellationReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cancellation_reason'],
      ),
    );
  }

  @override
  $SessionsTableTable createAlias(String alias) {
    return $SessionsTableTable(attachedDatabase, alias);
  }
}

class SessionRow extends DataClass implements Insertable<SessionRow> {
  final int id;
  final int scheduleId;
  final String date;
  final String status;
  final String? cancellationReason;
  const SessionRow({
    required this.id,
    required this.scheduleId,
    required this.date,
    required this.status,
    this.cancellationReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['schedule_id'] = Variable<int>(scheduleId);
    map['date'] = Variable<String>(date);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || cancellationReason != null) {
      map['cancellation_reason'] = Variable<String>(cancellationReason);
    }
    return map;
  }

  SessionsTableCompanion toCompanion(bool nullToAbsent) {
    return SessionsTableCompanion(
      id: Value(id),
      scheduleId: Value(scheduleId),
      date: Value(date),
      status: Value(status),
      cancellationReason: cancellationReason == null && nullToAbsent
          ? const Value.absent()
          : Value(cancellationReason),
    );
  }

  factory SessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionRow(
      id: serializer.fromJson<int>(json['id']),
      scheduleId: serializer.fromJson<int>(json['scheduleId']),
      date: serializer.fromJson<String>(json['date']),
      status: serializer.fromJson<String>(json['status']),
      cancellationReason: serializer.fromJson<String?>(
        json['cancellationReason'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scheduleId': serializer.toJson<int>(scheduleId),
      'date': serializer.toJson<String>(date),
      'status': serializer.toJson<String>(status),
      'cancellationReason': serializer.toJson<String?>(cancellationReason),
    };
  }

  SessionRow copyWith({
    int? id,
    int? scheduleId,
    String? date,
    String? status,
    Value<String?> cancellationReason = const Value.absent(),
  }) => SessionRow(
    id: id ?? this.id,
    scheduleId: scheduleId ?? this.scheduleId,
    date: date ?? this.date,
    status: status ?? this.status,
    cancellationReason: cancellationReason.present
        ? cancellationReason.value
        : this.cancellationReason,
  );
  SessionRow copyWithCompanion(SessionsTableCompanion data) {
    return SessionRow(
      id: data.id.present ? data.id.value : this.id,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
      cancellationReason: data.cancellationReason.present
          ? data.cancellationReason.value
          : this.cancellationReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionRow(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('cancellationReason: $cancellationReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, scheduleId, date, status, cancellationReason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionRow &&
          other.id == this.id &&
          other.scheduleId == this.scheduleId &&
          other.date == this.date &&
          other.status == this.status &&
          other.cancellationReason == this.cancellationReason);
}

class SessionsTableCompanion extends UpdateCompanion<SessionRow> {
  final Value<int> id;
  final Value<int> scheduleId;
  final Value<String> date;
  final Value<String> status;
  final Value<String?> cancellationReason;
  const SessionsTableCompanion({
    this.id = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.cancellationReason = const Value.absent(),
  });
  SessionsTableCompanion.insert({
    this.id = const Value.absent(),
    required int scheduleId,
    required String date,
    this.status = const Value.absent(),
    this.cancellationReason = const Value.absent(),
  }) : scheduleId = Value(scheduleId),
       date = Value(date);
  static Insertable<SessionRow> custom({
    Expression<int>? id,
    Expression<int>? scheduleId,
    Expression<String>? date,
    Expression<String>? status,
    Expression<String>? cancellationReason,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (date != null) 'date': date,
      if (status != null) 'status': status,
      if (cancellationReason != null) 'cancellation_reason': cancellationReason,
    });
  }

  SessionsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? scheduleId,
    Value<String>? date,
    Value<String>? status,
    Value<String?>? cancellationReason,
  }) {
    return SessionsTableCompanion(
      id: id ?? this.id,
      scheduleId: scheduleId ?? this.scheduleId,
      date: date ?? this.date,
      status: status ?? this.status,
      cancellationReason: cancellationReason ?? this.cancellationReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<int>(scheduleId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (cancellationReason.present) {
      map['cancellation_reason'] = Variable<String>(cancellationReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('cancellationReason: $cancellationReason')
          ..write(')'))
        .toString();
  }
}

class $AttendanceRecordsTableTable extends AttendanceRecordsTable
    with TableInfo<$AttendanceRecordsTableTable, AttendanceRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceRecordsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<int> scheduleId = GeneratedColumn<int>(
    'schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES schedules (id)',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('present'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    scheduleId,
    sessionId,
    date,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttendanceRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {studentId, sessionId},
  ];
  @override
  AttendanceRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schedule_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $AttendanceRecordsTableTable createAlias(String alias) {
    return $AttendanceRecordsTableTable(attachedDatabase, alias);
  }
}

class AttendanceRecordRow extends DataClass
    implements Insertable<AttendanceRecordRow> {
  final int id;
  final int studentId;
  final int scheduleId;
  final int sessionId;
  final String date;
  final String status;
  const AttendanceRecordRow({
    required this.id,
    required this.studentId,
    required this.scheduleId,
    required this.sessionId,
    required this.date,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['schedule_id'] = Variable<int>(scheduleId);
    map['session_id'] = Variable<int>(sessionId);
    map['date'] = Variable<String>(date);
    map['status'] = Variable<String>(status);
    return map;
  }

  AttendanceRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return AttendanceRecordsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      scheduleId: Value(scheduleId),
      sessionId: Value(sessionId),
      date: Value(date),
      status: Value(status),
    );
  }

  factory AttendanceRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceRecordRow(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      scheduleId: serializer.fromJson<int>(json['scheduleId']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      date: serializer.fromJson<String>(json['date']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'scheduleId': serializer.toJson<int>(scheduleId),
      'sessionId': serializer.toJson<int>(sessionId),
      'date': serializer.toJson<String>(date),
      'status': serializer.toJson<String>(status),
    };
  }

  AttendanceRecordRow copyWith({
    int? id,
    int? studentId,
    int? scheduleId,
    int? sessionId,
    String? date,
    String? status,
  }) => AttendanceRecordRow(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    scheduleId: scheduleId ?? this.scheduleId,
    sessionId: sessionId ?? this.sessionId,
    date: date ?? this.date,
    status: status ?? this.status,
  );
  AttendanceRecordRow copyWithCompanion(AttendanceRecordsTableCompanion data) {
    return AttendanceRecordRow(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceRecordRow(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('sessionId: $sessionId, ')
          ..write('date: $date, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, studentId, scheduleId, sessionId, date, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceRecordRow &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.scheduleId == this.scheduleId &&
          other.sessionId == this.sessionId &&
          other.date == this.date &&
          other.status == this.status);
}

class AttendanceRecordsTableCompanion
    extends UpdateCompanion<AttendanceRecordRow> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<int> scheduleId;
  final Value<int> sessionId;
  final Value<String> date;
  final Value<String> status;
  const AttendanceRecordsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
  });
  AttendanceRecordsTableCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required int scheduleId,
    required int sessionId,
    required String date,
    this.status = const Value.absent(),
  }) : studentId = Value(studentId),
       scheduleId = Value(scheduleId),
       sessionId = Value(sessionId),
       date = Value(date);
  static Insertable<AttendanceRecordRow> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<int>? scheduleId,
    Expression<int>? sessionId,
    Expression<String>? date,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (sessionId != null) 'session_id': sessionId,
      if (date != null) 'date': date,
      if (status != null) 'status': status,
    });
  }

  AttendanceRecordsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<int>? scheduleId,
    Value<int>? sessionId,
    Value<String>? date,
    Value<String>? status,
  }) {
    return AttendanceRecordsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      scheduleId: scheduleId ?? this.scheduleId,
      sessionId: sessionId ?? this.sessionId,
      date: date ?? this.date,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<int>(scheduleId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('sessionId: $sessionId, ')
          ..write('date: $date, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $StudentAchievementsTableTable extends StudentAchievementsTable
    with TableInfo<$StudentAchievementsTableTable, StudentAchievementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentAchievementsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _riwayahMeta = const VerificationMeta(
    'riwayah',
  );
  @override
  late final GeneratedColumn<String> riwayah = GeneratedColumn<String>(
    'riwayah',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _achievedDateMeta = const VerificationMeta(
    'achievedDate',
  );
  @override
  late final GeneratedColumn<String> achievedDate = GeneratedColumn<String>(
    'achieved_date',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    type,
    riwayah,
    achievedDate,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_achievements';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentAchievementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('riwayah')) {
      context.handle(
        _riwayahMeta,
        riwayah.isAcceptableOrUnknown(data['riwayah']!, _riwayahMeta),
      );
    }
    if (data.containsKey('achieved_date')) {
      context.handle(
        _achievedDateMeta,
        achievedDate.isAcceptableOrUnknown(
          data['achieved_date']!,
          _achievedDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_achievedDateMeta);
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentAchievementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentAchievementRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      riwayah: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}riwayah'],
      ),
      achievedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achieved_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StudentAchievementsTableTable createAlias(String alias) {
    return $StudentAchievementsTableTable(attachedDatabase, alias);
  }
}

class StudentAchievementRow extends DataClass
    implements Insertable<StudentAchievementRow> {
  final int id;
  final int studentId;
  final String type;
  final String? riwayah;
  final String achievedDate;
  final String? notes;
  final DateTime createdAt;
  const StudentAchievementRow({
    required this.id,
    required this.studentId,
    required this.type,
    this.riwayah,
    required this.achievedDate,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || riwayah != null) {
      map['riwayah'] = Variable<String>(riwayah);
    }
    map['achieved_date'] = Variable<String>(achievedDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudentAchievementsTableCompanion toCompanion(bool nullToAbsent) {
    return StudentAchievementsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      type: Value(type),
      riwayah: riwayah == null && nullToAbsent
          ? const Value.absent()
          : Value(riwayah),
      achievedDate: Value(achievedDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory StudentAchievementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentAchievementRow(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      type: serializer.fromJson<String>(json['type']),
      riwayah: serializer.fromJson<String?>(json['riwayah']),
      achievedDate: serializer.fromJson<String>(json['achievedDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'type': serializer.toJson<String>(type),
      'riwayah': serializer.toJson<String?>(riwayah),
      'achievedDate': serializer.toJson<String>(achievedDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudentAchievementRow copyWith({
    int? id,
    int? studentId,
    String? type,
    Value<String?> riwayah = const Value.absent(),
    String? achievedDate,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => StudentAchievementRow(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    type: type ?? this.type,
    riwayah: riwayah.present ? riwayah.value : this.riwayah,
    achievedDate: achievedDate ?? this.achievedDate,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  StudentAchievementRow copyWithCompanion(
    StudentAchievementsTableCompanion data,
  ) {
    return StudentAchievementRow(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      type: data.type.present ? data.type.value : this.type,
      riwayah: data.riwayah.present ? data.riwayah.value : this.riwayah,
      achievedDate: data.achievedDate.present
          ? data.achievedDate.value
          : this.achievedDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentAchievementRow(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('type: $type, ')
          ..write('riwayah: $riwayah, ')
          ..write('achievedDate: $achievedDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, studentId, type, riwayah, achievedDate, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentAchievementRow &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.type == this.type &&
          other.riwayah == this.riwayah &&
          other.achievedDate == this.achievedDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class StudentAchievementsTableCompanion
    extends UpdateCompanion<StudentAchievementRow> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<String> type;
  final Value<String?> riwayah;
  final Value<String> achievedDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const StudentAchievementsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.type = const Value.absent(),
    this.riwayah = const Value.absent(),
    this.achievedDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StudentAchievementsTableCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required String type,
    this.riwayah = const Value.absent(),
    required String achievedDate,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : studentId = Value(studentId),
       type = Value(type),
       achievedDate = Value(achievedDate);
  static Insertable<StudentAchievementRow> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<String>? type,
    Expression<String>? riwayah,
    Expression<String>? achievedDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (type != null) 'type': type,
      if (riwayah != null) 'riwayah': riwayah,
      if (achievedDate != null) 'achieved_date': achievedDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StudentAchievementsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<String>? type,
    Value<String?>? riwayah,
    Value<String>? achievedDate,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return StudentAchievementsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      type: type ?? this.type,
      riwayah: riwayah ?? this.riwayah,
      achievedDate: achievedDate ?? this.achievedDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (riwayah.present) {
      map['riwayah'] = Variable<String>(riwayah.value);
    }
    if (achievedDate.present) {
      map['achieved_date'] = Variable<String>(achievedDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentAchievementsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('type: $type, ')
          ..write('riwayah: $riwayah, ')
          ..write('achievedDate: $achievedDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SchedulesTableTable schedulesTable = $SchedulesTableTable(this);
  late final $FamiliesTableTable familiesTable = $FamiliesTableTable(this);
  late final $PaymentPlansTableTable paymentPlansTable =
      $PaymentPlansTableTable(this);
  late final $StudentsTableTable studentsTable = $StudentsTableTable(this);
  late final $StudentNotesTableTable studentNotesTable =
      $StudentNotesTableTable(this);
  late final $MonthlyPaymentsTableTable monthlyPaymentsTable =
      $MonthlyPaymentsTableTable(this);
  late final $PaymentTransactionsTableTable paymentTransactionsTable =
      $PaymentTransactionsTableTable(this);
  late final $ExpensesTableTable expensesTable = $ExpensesTableTable(this);
  late final $StudentProgressTableTable studentProgressTable =
      $StudentProgressTableTable(this);
  late final $SessionsTableTable sessionsTable = $SessionsTableTable(this);
  late final $AttendanceRecordsTableTable attendanceRecordsTable =
      $AttendanceRecordsTableTable(this);
  late final $StudentAchievementsTableTable studentAchievementsTable =
      $StudentAchievementsTableTable(this);
  late final SchedulesDao schedulesDao = SchedulesDao(this as AppDatabase);
  late final FamiliesDao familiesDao = FamiliesDao(this as AppDatabase);
  late final PaymentPlansDao paymentPlansDao = PaymentPlansDao(
    this as AppDatabase,
  );
  late final StudentsDao studentsDao = StudentsDao(this as AppDatabase);
  late final StudentNotesDao studentNotesDao = StudentNotesDao(
    this as AppDatabase,
  );
  late final MonthlyPaymentsDao monthlyPaymentsDao = MonthlyPaymentsDao(
    this as AppDatabase,
  );
  late final PaymentTransactionsDao paymentTransactionsDao =
      PaymentTransactionsDao(this as AppDatabase);
  late final ExpensesDao expensesDao = ExpensesDao(this as AppDatabase);
  late final StudentProgressDao studentProgressDao = StudentProgressDao(
    this as AppDatabase,
  );
  late final SessionsDao sessionsDao = SessionsDao(this as AppDatabase);
  late final AttendanceRecordsDao attendanceRecordsDao = AttendanceRecordsDao(
    this as AppDatabase,
  );
  late final StudentAchievementsDao studentAchievementsDao =
      StudentAchievementsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    schedulesTable,
    familiesTable,
    paymentPlansTable,
    studentsTable,
    studentNotesTable,
    monthlyPaymentsTable,
    paymentTransactionsTable,
    expensesTable,
    studentProgressTable,
    sessionsTable,
    attendanceRecordsTable,
    studentAchievementsTable,
  ];
}

typedef $$SchedulesTableTableCreateCompanionBuilder =
    SchedulesTableCompanion Function({
      Value<int> id,
      required String name,
      required String category,
      required String days,
      required String startTime,
      required String endTime,
      Value<String?> description,
      Value<bool> isActive,
    });
typedef $$SchedulesTableTableUpdateCompanionBuilder =
    SchedulesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> category,
      Value<String> days,
      Value<String> startTime,
      Value<String> endTime,
      Value<String?> description,
      Value<bool> isActive,
    });

final class $$SchedulesTableTableReferences
    extends BaseReferences<_$AppDatabase, $SchedulesTableTable, ScheduleRow> {
  $$SchedulesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$StudentsTableTable, List<StudentRow>>
  _studentsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentsTable,
    aliasName: 'schedules__id__students__schedule_id',
  );

  $$StudentsTableTableProcessedTableManager get studentsTableRefs {
    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.scheduleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessionsTableTable, List<SessionRow>>
  _sessionsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessionsTable,
    aliasName: 'schedules__id__sessions__schedule_id',
  );

  $$SessionsTableTableProcessedTableManager get sessionsTableRefs {
    final manager = $$SessionsTableTableTableManager(
      $_db,
      $_db.sessionsTable,
    ).filter((f) => f.scheduleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AttendanceRecordsTableTable,
    List<AttendanceRecordRow>
  >
  _attendanceRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.attendanceRecordsTable,
        aliasName: 'schedules__id__attendance_records__schedule_id',
      );

  $$AttendanceRecordsTableTableProcessedTableManager
  get attendanceRecordsTableRefs {
    final manager = $$AttendanceRecordsTableTableTableManager(
      $_db,
      $_db.attendanceRecordsTable,
    ).filter((f) => f.scheduleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _attendanceRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SchedulesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SchedulesTableTable> {
  $$SchedulesTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> studentsTableRefs(
    Expression<bool> Function($$StudentsTableTableFilterComposer f) f,
  ) {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.scheduleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessionsTableRefs(
    Expression<bool> Function($$SessionsTableTableFilterComposer f) f,
  ) {
    final $$SessionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.scheduleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableFilterComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> attendanceRecordsTableRefs(
    Expression<bool> Function($$AttendanceRecordsTableTableFilterComposer f) f,
  ) {
    final $$AttendanceRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceRecordsTable,
          getReferencedColumn: (t) => t.scheduleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.attendanceRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SchedulesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SchedulesTableTable> {
  $$SchedulesTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SchedulesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SchedulesTableTable> {
  $$SchedulesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get days =>
      $composableBuilder(column: $table.days, builder: (column) => column);

  GeneratedColumn<String> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<String> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> studentsTableRefs<T extends Object>(
    Expression<T> Function($$StudentsTableTableAnnotationComposer a) f,
  ) {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.scheduleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessionsTableRefs<T extends Object>(
    Expression<T> Function($$SessionsTableTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.scheduleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> attendanceRecordsTableRefs<T extends Object>(
    Expression<T> Function($$AttendanceRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$AttendanceRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceRecordsTable,
          getReferencedColumn: (t) => t.scheduleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.attendanceRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SchedulesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SchedulesTableTable,
          ScheduleRow,
          $$SchedulesTableTableFilterComposer,
          $$SchedulesTableTableOrderingComposer,
          $$SchedulesTableTableAnnotationComposer,
          $$SchedulesTableTableCreateCompanionBuilder,
          $$SchedulesTableTableUpdateCompanionBuilder,
          (ScheduleRow, $$SchedulesTableTableReferences),
          ScheduleRow,
          PrefetchHooks Function({
            bool studentsTableRefs,
            bool sessionsTableRefs,
            bool attendanceRecordsTableRefs,
          })
        > {
  $$SchedulesTableTableTableManager(
    _$AppDatabase db,
    $SchedulesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchedulesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchedulesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchedulesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> days = const Value.absent(),
                Value<String> startTime = const Value.absent(),
                Value<String> endTime = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => SchedulesTableCompanion(
                id: id,
                name: name,
                category: category,
                days: days,
                startTime: startTime,
                endTime: endTime,
                description: description,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String category,
                required String days,
                required String startTime,
                required String endTime,
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => SchedulesTableCompanion.insert(
                id: id,
                name: name,
                category: category,
                days: days,
                startTime: startTime,
                endTime: endTime,
                description: description,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SchedulesTableTable, ScheduleRow>(table),
                  $$SchedulesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                studentsTableRefs = false,
                sessionsTableRefs = false,
                attendanceRecordsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (studentsTableRefs) db.studentsTable,
                    if (sessionsTableRefs) db.sessionsTable,
                    if (attendanceRecordsTableRefs) db.attendanceRecordsTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (studentsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          ScheduleRow,
                          $SchedulesTableTable,
                          StudentRow,
                          $StudentsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$SchedulesTableTableReferences
                              ._studentsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SchedulesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).studentsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'schedule_id',
                          typedResults: items,
                        ),
                      if (sessionsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          ScheduleRow,
                          $SchedulesTableTable,
                          SessionRow,
                          $SessionsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$SchedulesTableTableReferences
                              ._sessionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SchedulesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'schedule_id',
                          typedResults: items,
                        ),
                      if (attendanceRecordsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          ScheduleRow,
                          $SchedulesTableTable,
                          AttendanceRecordRow,
                          $AttendanceRecordsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$SchedulesTableTableReferences
                              ._attendanceRecordsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SchedulesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).attendanceRecordsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'schedule_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SchedulesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SchedulesTableTable,
      ScheduleRow,
      $$SchedulesTableTableFilterComposer,
      $$SchedulesTableTableOrderingComposer,
      $$SchedulesTableTableAnnotationComposer,
      $$SchedulesTableTableCreateCompanionBuilder,
      $$SchedulesTableTableUpdateCompanionBuilder,
      (ScheduleRow, $$SchedulesTableTableReferences),
      ScheduleRow,
      PrefetchHooks Function({
        bool studentsTableRefs,
        bool sessionsTableRefs,
        bool attendanceRecordsTableRefs,
      })
    >;
typedef $$FamiliesTableTableCreateCompanionBuilder =
    FamiliesTableCompanion Function({
      Value<int> id,
      required String parentName,
      required String parentPhone,
      Value<String?> alternativePhone,
      Value<String?> relationship,
      Value<String?> discountType,
      Value<double?> discountValue,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$FamiliesTableTableUpdateCompanionBuilder =
    FamiliesTableCompanion Function({
      Value<int> id,
      Value<String> parentName,
      Value<String> parentPhone,
      Value<String?> alternativePhone,
      Value<String?> relationship,
      Value<String?> discountType,
      Value<double?> discountValue,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$FamiliesTableTableReferences
    extends BaseReferences<_$AppDatabase, $FamiliesTableTable, FamilyRow> {
  $$FamiliesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$StudentsTableTable, List<StudentRow>>
  _studentsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentsTable,
    aliasName: 'families__id__students__family_id',
  );

  $$StudentsTableTableProcessedTableManager get studentsTableRefs {
    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.familyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FamiliesTableTableFilterComposer
    extends Composer<_$AppDatabase, $FamiliesTableTable> {
  $$FamiliesTableTableFilterComposer({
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

  ColumnFilters<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentPhone => $composableBuilder(
    column: $table.parentPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alternativePhone => $composableBuilder(
    column: $table.alternativePhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discountValue => $composableBuilder(
    column: $table.discountValue,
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

  Expression<bool> studentsTableRefs(
    Expression<bool> Function($$StudentsTableTableFilterComposer f) f,
  ) {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.familyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FamiliesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FamiliesTableTable> {
  $$FamiliesTableTableOrderingComposer({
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

  ColumnOrderings<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentPhone => $composableBuilder(
    column: $table.parentPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alternativePhone => $composableBuilder(
    column: $table.alternativePhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discountValue => $composableBuilder(
    column: $table.discountValue,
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
}

class $$FamiliesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FamiliesTableTable> {
  $$FamiliesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parentPhone => $composableBuilder(
    column: $table.parentPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alternativePhone => $composableBuilder(
    column: $table.alternativePhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => column,
  );

  GeneratedColumn<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get discountValue => $composableBuilder(
    column: $table.discountValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> studentsTableRefs<T extends Object>(
    Expression<T> Function($$StudentsTableTableAnnotationComposer a) f,
  ) {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.familyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FamiliesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FamiliesTableTable,
          FamilyRow,
          $$FamiliesTableTableFilterComposer,
          $$FamiliesTableTableOrderingComposer,
          $$FamiliesTableTableAnnotationComposer,
          $$FamiliesTableTableCreateCompanionBuilder,
          $$FamiliesTableTableUpdateCompanionBuilder,
          (FamilyRow, $$FamiliesTableTableReferences),
          FamilyRow,
          PrefetchHooks Function({bool studentsTableRefs})
        > {
  $$FamiliesTableTableTableManager(_$AppDatabase db, $FamiliesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FamiliesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FamiliesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FamiliesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> parentName = const Value.absent(),
                Value<String> parentPhone = const Value.absent(),
                Value<String?> alternativePhone = const Value.absent(),
                Value<String?> relationship = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountValue = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FamiliesTableCompanion(
                id: id,
                parentName: parentName,
                parentPhone: parentPhone,
                alternativePhone: alternativePhone,
                relationship: relationship,
                discountType: discountType,
                discountValue: discountValue,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String parentName,
                required String parentPhone,
                Value<String?> alternativePhone = const Value.absent(),
                Value<String?> relationship = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountValue = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FamiliesTableCompanion.insert(
                id: id,
                parentName: parentName,
                parentPhone: parentPhone,
                alternativePhone: alternativePhone,
                relationship: relationship,
                discountType: discountType,
                discountValue: discountValue,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FamiliesTableTable, FamilyRow>(table),
                  $$FamiliesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (studentsTableRefs) db.studentsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (studentsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      FamilyRow,
                      $FamiliesTableTable,
                      StudentRow,
                      $StudentsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$FamiliesTableTableReferences
                          ._studentsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$FamiliesTableTableReferences(
                            db,
                            table,
                            p0,
                          ).studentsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'family_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FamiliesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FamiliesTableTable,
      FamilyRow,
      $$FamiliesTableTableFilterComposer,
      $$FamiliesTableTableOrderingComposer,
      $$FamiliesTableTableAnnotationComposer,
      $$FamiliesTableTableCreateCompanionBuilder,
      $$FamiliesTableTableUpdateCompanionBuilder,
      (FamilyRow, $$FamiliesTableTableReferences),
      FamilyRow,
      PrefetchHooks Function({bool studentsTableRefs})
    >;
typedef $$PaymentPlansTableTableCreateCompanionBuilder =
    PaymentPlansTableCompanion Function({
      Value<int> id,
      required String name,
      required double defaultAmount,
      Value<int?> daysPerWeek,
      Value<String?> description,
      Value<bool> isActive,
    });
typedef $$PaymentPlansTableTableUpdateCompanionBuilder =
    PaymentPlansTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> defaultAmount,
      Value<int?> daysPerWeek,
      Value<String?> description,
      Value<bool> isActive,
    });

final class $$PaymentPlansTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $PaymentPlansTableTable, PaymentPlanRow> {
  $$PaymentPlansTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$StudentsTableTable, List<StudentRow>>
  _studentsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentsTable,
    aliasName: 'payment_plans__id__students__plan_id',
  );

  $$StudentsTableTableProcessedTableManager get studentsTableRefs {
    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PaymentPlansTableTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentPlansTableTable> {
  $$PaymentPlansTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultAmount => $composableBuilder(
    column: $table.defaultAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> studentsTableRefs(
    Expression<bool> Function($$StudentsTableTableFilterComposer f) f,
  ) {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentPlansTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentPlansTableTable> {
  $$PaymentPlansTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultAmount => $composableBuilder(
    column: $table.defaultAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaymentPlansTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentPlansTableTable> {
  $$PaymentPlansTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get defaultAmount => $composableBuilder(
    column: $table.defaultAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> studentsTableRefs<T extends Object>(
    Expression<T> Function($$StudentsTableTableAnnotationComposer a) f,
  ) {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentPlansTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentPlansTableTable,
          PaymentPlanRow,
          $$PaymentPlansTableTableFilterComposer,
          $$PaymentPlansTableTableOrderingComposer,
          $$PaymentPlansTableTableAnnotationComposer,
          $$PaymentPlansTableTableCreateCompanionBuilder,
          $$PaymentPlansTableTableUpdateCompanionBuilder,
          (PaymentPlanRow, $$PaymentPlansTableTableReferences),
          PaymentPlanRow,
          PrefetchHooks Function({bool studentsTableRefs})
        > {
  $$PaymentPlansTableTableTableManager(
    _$AppDatabase db,
    $PaymentPlansTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentPlansTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentPlansTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentPlansTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> defaultAmount = const Value.absent(),
                Value<int?> daysPerWeek = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => PaymentPlansTableCompanion(
                id: id,
                name: name,
                defaultAmount: defaultAmount,
                daysPerWeek: daysPerWeek,
                description: description,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double defaultAmount,
                Value<int?> daysPerWeek = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => PaymentPlansTableCompanion.insert(
                id: id,
                name: name,
                defaultAmount: defaultAmount,
                daysPerWeek: daysPerWeek,
                description: description,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaymentPlansTableTable, PaymentPlanRow>(table),
                  $$PaymentPlansTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (studentsTableRefs) db.studentsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (studentsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PaymentPlanRow,
                      $PaymentPlansTableTable,
                      StudentRow,
                      $StudentsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PaymentPlansTableTableReferences
                          ._studentsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PaymentPlansTableTableReferences(
                            db,
                            table,
                            p0,
                          ).studentsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'plan_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PaymentPlansTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentPlansTableTable,
      PaymentPlanRow,
      $$PaymentPlansTableTableFilterComposer,
      $$PaymentPlansTableTableOrderingComposer,
      $$PaymentPlansTableTableAnnotationComposer,
      $$PaymentPlansTableTableCreateCompanionBuilder,
      $$PaymentPlansTableTableUpdateCompanionBuilder,
      (PaymentPlanRow, $$PaymentPlansTableTableReferences),
      PaymentPlanRow,
      PrefetchHooks Function({bool studentsTableRefs})
    >;
typedef $$StudentsTableTableCreateCompanionBuilder =
    StudentsTableCompanion Function({
      Value<int> id,
      required String name,
      Value<DateTime?> birthDate,
      Value<String?> phone,
      Value<int?> scheduleId,
      Value<int?> planId,
      Value<int?> familyId,
      Value<String> feeType,
      Value<double?> customAmount,
      Value<String?> discountType,
      Value<double?> discountValue,
      Value<String?> notes,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime?> archivedAt,
    });
typedef $$StudentsTableTableUpdateCompanionBuilder =
    StudentsTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime?> birthDate,
      Value<String?> phone,
      Value<int?> scheduleId,
      Value<int?> planId,
      Value<int?> familyId,
      Value<String> feeType,
      Value<double?> customAmount,
      Value<String?> discountType,
      Value<double?> discountValue,
      Value<String?> notes,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime?> archivedAt,
    });

final class $$StudentsTableTableReferences
    extends BaseReferences<_$AppDatabase, $StudentsTableTable, StudentRow> {
  $$StudentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SchedulesTableTable _scheduleIdTable(_$AppDatabase db) =>
      db.schedulesTable.createAlias('students__schedule_id__schedules__id');

  $$SchedulesTableTableProcessedTableManager? get scheduleId {
    final $_column = $_itemColumn<int>('schedule_id');
    if ($_column == null) return null;
    final manager = $$SchedulesTableTableTableManager(
      $_db,
      $_db.schedulesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scheduleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PaymentPlansTableTable _planIdTable(_$AppDatabase db) =>
      db.paymentPlansTable.createAlias('students__plan_id__payment_plans__id');

  $$PaymentPlansTableTableProcessedTableManager? get planId {
    final $_column = $_itemColumn<int>('plan_id');
    if ($_column == null) return null;
    final manager = $$PaymentPlansTableTableTableManager(
      $_db,
      $_db.paymentPlansTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FamiliesTableTable _familyIdTable(_$AppDatabase db) =>
      db.familiesTable.createAlias('students__family_id__families__id');

  $$FamiliesTableTableProcessedTableManager? get familyId {
    final $_column = $_itemColumn<int>('family_id');
    if ($_column == null) return null;
    final manager = $$FamiliesTableTableTableManager(
      $_db,
      $_db.familiesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_familyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$StudentNotesTableTable, List<StudentNoteRow>>
  _studentNotesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentNotesTable,
        aliasName: 'students__id__student_notes__student_id',
      );

  $$StudentNotesTableTableProcessedTableManager get studentNotesTableRefs {
    final manager = $$StudentNotesTableTableTableManager(
      $_db,
      $_db.studentNotesTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentNotesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MonthlyPaymentsTableTable,
    List<MonthlyPaymentRow>
  >
  _monthlyPaymentsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.monthlyPaymentsTable,
        aliasName: 'students__id__monthly_payments__student_id',
      );

  $$MonthlyPaymentsTableTableProcessedTableManager
  get monthlyPaymentsTableRefs {
    final manager = $$MonthlyPaymentsTableTableTableManager(
      $_db,
      $_db.monthlyPaymentsTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _monthlyPaymentsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StudentProgressTableTable,
    List<StudentProgressRow>
  >
  _studentProgressTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentProgressTable,
        aliasName: 'students__id__student_progress__student_id',
      );

  $$StudentProgressTableTableProcessedTableManager
  get studentProgressTableRefs {
    final manager = $$StudentProgressTableTableTableManager(
      $_db,
      $_db.studentProgressTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentProgressTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AttendanceRecordsTableTable,
    List<AttendanceRecordRow>
  >
  _attendanceRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.attendanceRecordsTable,
        aliasName: 'students__id__attendance_records__student_id',
      );

  $$AttendanceRecordsTableTableProcessedTableManager
  get attendanceRecordsTableRefs {
    final manager = $$AttendanceRecordsTableTableTableManager(
      $_db,
      $_db.attendanceRecordsTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _attendanceRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StudentAchievementsTableTable,
    List<StudentAchievementRow>
  >
  _studentAchievementsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentAchievementsTable,
        aliasName: 'students__id__student_achievements__student_id',
      );

  $$StudentAchievementsTableTableProcessedTableManager
  get studentAchievementsTableRefs {
    final manager = $$StudentAchievementsTableTableTableManager(
      $_db,
      $_db.studentAchievementsTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentAchievementsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTableTable> {
  $$StudentsTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feeType => $composableBuilder(
    column: $table.feeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get customAmount => $composableBuilder(
    column: $table.customAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discountValue => $composableBuilder(
    column: $table.discountValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SchedulesTableTableFilterComposer get scheduleId {
    final $$SchedulesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableFilterComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentPlansTableTableFilterComposer get planId {
    final $$PaymentPlansTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.paymentPlansTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentPlansTableTableFilterComposer(
            $db: $db,
            $table: $db.paymentPlansTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FamiliesTableTableFilterComposer get familyId {
    final $$FamiliesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.familyId,
      referencedTable: $db.familiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FamiliesTableTableFilterComposer(
            $db: $db,
            $table: $db.familiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> studentNotesTableRefs(
    Expression<bool> Function($$StudentNotesTableTableFilterComposer f) f,
  ) {
    final $$StudentNotesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentNotesTable,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentNotesTableTableFilterComposer(
            $db: $db,
            $table: $db.studentNotesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> monthlyPaymentsTableRefs(
    Expression<bool> Function($$MonthlyPaymentsTableTableFilterComposer f) f,
  ) {
    final $$MonthlyPaymentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.monthlyPaymentsTable,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyPaymentsTableTableFilterComposer(
            $db: $db,
            $table: $db.monthlyPaymentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentProgressTableRefs(
    Expression<bool> Function($$StudentProgressTableTableFilterComposer f) f,
  ) {
    final $$StudentProgressTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentProgressTable,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentProgressTableTableFilterComposer(
            $db: $db,
            $table: $db.studentProgressTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> attendanceRecordsTableRefs(
    Expression<bool> Function($$AttendanceRecordsTableTableFilterComposer f) f,
  ) {
    final $$AttendanceRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceRecordsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.attendanceRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> studentAchievementsTableRefs(
    Expression<bool> Function($$StudentAchievementsTableTableFilterComposer f)
    f,
  ) {
    final $$StudentAchievementsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentAchievementsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentAchievementsTableTableFilterComposer(
                $db: $db,
                $table: $db.studentAchievementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StudentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTableTable> {
  $$StudentsTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feeType => $composableBuilder(
    column: $table.feeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get customAmount => $composableBuilder(
    column: $table.customAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discountValue => $composableBuilder(
    column: $table.discountValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SchedulesTableTableOrderingComposer get scheduleId {
    final $$SchedulesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableOrderingComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentPlansTableTableOrderingComposer get planId {
    final $$PaymentPlansTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.paymentPlansTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentPlansTableTableOrderingComposer(
            $db: $db,
            $table: $db.paymentPlansTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FamiliesTableTableOrderingComposer get familyId {
    final $$FamiliesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.familyId,
      referencedTable: $db.familiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FamiliesTableTableOrderingComposer(
            $db: $db,
            $table: $db.familiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTableTable> {
  $$StudentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get feeType =>
      $composableBuilder(column: $table.feeType, builder: (column) => column);

  GeneratedColumn<double> get customAmount => $composableBuilder(
    column: $table.customAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get discountValue => $composableBuilder(
    column: $table.discountValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  $$SchedulesTableTableAnnotationComposer get scheduleId {
    final $$SchedulesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentPlansTableTableAnnotationComposer get planId {
    final $$PaymentPlansTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.planId,
          referencedTable: $db.paymentPlansTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaymentPlansTableTableAnnotationComposer(
                $db: $db,
                $table: $db.paymentPlansTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$FamiliesTableTableAnnotationComposer get familyId {
    final $$FamiliesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.familyId,
      referencedTable: $db.familiesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FamiliesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.familiesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> studentNotesTableRefs<T extends Object>(
    Expression<T> Function($$StudentNotesTableTableAnnotationComposer a) f,
  ) {
    final $$StudentNotesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentNotesTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentNotesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.studentNotesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> monthlyPaymentsTableRefs<T extends Object>(
    Expression<T> Function($$MonthlyPaymentsTableTableAnnotationComposer a) f,
  ) {
    final $$MonthlyPaymentsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.monthlyPaymentsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MonthlyPaymentsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.monthlyPaymentsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> studentProgressTableRefs<T extends Object>(
    Expression<T> Function($$StudentProgressTableTableAnnotationComposer a) f,
  ) {
    final $$StudentProgressTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentProgressTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentProgressTableTableAnnotationComposer(
                $db: $db,
                $table: $db.studentProgressTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> attendanceRecordsTableRefs<T extends Object>(
    Expression<T> Function($$AttendanceRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$AttendanceRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceRecordsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.attendanceRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> studentAchievementsTableRefs<T extends Object>(
    Expression<T> Function($$StudentAchievementsTableTableAnnotationComposer a)
    f,
  ) {
    final $$StudentAchievementsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentAchievementsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentAchievementsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.studentAchievementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StudentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentsTableTable,
          StudentRow,
          $$StudentsTableTableFilterComposer,
          $$StudentsTableTableOrderingComposer,
          $$StudentsTableTableAnnotationComposer,
          $$StudentsTableTableCreateCompanionBuilder,
          $$StudentsTableTableUpdateCompanionBuilder,
          (StudentRow, $$StudentsTableTableReferences),
          StudentRow,
          PrefetchHooks Function({
            bool scheduleId,
            bool planId,
            bool familyId,
            bool studentNotesTableRefs,
            bool monthlyPaymentsTableRefs,
            bool studentProgressTableRefs,
            bool attendanceRecordsTableRefs,
            bool studentAchievementsTableRefs,
          })
        > {
  $$StudentsTableTableTableManager(_$AppDatabase db, $StudentsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<int?> scheduleId = const Value.absent(),
                Value<int?> planId = const Value.absent(),
                Value<int?> familyId = const Value.absent(),
                Value<String> feeType = const Value.absent(),
                Value<double?> customAmount = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountValue = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => StudentsTableCompanion(
                id: id,
                name: name,
                birthDate: birthDate,
                phone: phone,
                scheduleId: scheduleId,
                planId: planId,
                familyId: familyId,
                feeType: feeType,
                customAmount: customAmount,
                discountType: discountType,
                discountValue: discountValue,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                archivedAt: archivedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<int?> scheduleId = const Value.absent(),
                Value<int?> planId = const Value.absent(),
                Value<int?> familyId = const Value.absent(),
                Value<String> feeType = const Value.absent(),
                Value<double?> customAmount = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountValue = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => StudentsTableCompanion.insert(
                id: id,
                name: name,
                birthDate: birthDate,
                phone: phone,
                scheduleId: scheduleId,
                planId: planId,
                familyId: familyId,
                feeType: feeType,
                customAmount: customAmount,
                discountType: discountType,
                discountValue: discountValue,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                archivedAt: archivedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudentsTableTable, StudentRow>(table),
                  $$StudentsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                scheduleId = false,
                planId = false,
                familyId = false,
                studentNotesTableRefs = false,
                monthlyPaymentsTableRefs = false,
                studentProgressTableRefs = false,
                attendanceRecordsTableRefs = false,
                studentAchievementsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (studentNotesTableRefs) db.studentNotesTable,
                    if (monthlyPaymentsTableRefs) db.monthlyPaymentsTable,
                    if (studentProgressTableRefs) db.studentProgressTable,
                    if (attendanceRecordsTableRefs) db.attendanceRecordsTable,
                    if (studentAchievementsTableRefs)
                      db.studentAchievementsTable,
                  ],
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
                        if (scheduleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.scheduleId,
                            referencedTable: $$StudentsTableTableReferences
                                ._scheduleIdTable(db),
                            referencedColumn: $$StudentsTableTableReferences
                                ._scheduleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (planId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.planId,
                            referencedTable: $$StudentsTableTableReferences
                                ._planIdTable(db),
                            referencedColumn: $$StudentsTableTableReferences
                                ._planIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (familyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.familyId,
                            referencedTable: $$StudentsTableTableReferences
                                ._familyIdTable(db),
                            referencedColumn: $$StudentsTableTableReferences
                                ._familyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (studentNotesTableRefs)
                        await $_getPrefetchedDataByColumns<
                          StudentRow,
                          $StudentsTableTable,
                          StudentNoteRow,
                          $StudentNotesTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._studentNotesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).studentNotesTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'student_id',
                          typedResults: items,
                        ),
                      if (monthlyPaymentsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          StudentRow,
                          $StudentsTableTable,
                          MonthlyPaymentRow,
                          $MonthlyPaymentsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._monthlyPaymentsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).monthlyPaymentsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'student_id',
                          typedResults: items,
                        ),
                      if (studentProgressTableRefs)
                        await $_getPrefetchedDataByColumns<
                          StudentRow,
                          $StudentsTableTable,
                          StudentProgressRow,
                          $StudentProgressTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._studentProgressTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).studentProgressTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'student_id',
                          typedResults: items,
                        ),
                      if (attendanceRecordsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          StudentRow,
                          $StudentsTableTable,
                          AttendanceRecordRow,
                          $AttendanceRecordsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._attendanceRecordsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).attendanceRecordsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'student_id',
                          typedResults: items,
                        ),
                      if (studentAchievementsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          StudentRow,
                          $StudentsTableTable,
                          StudentAchievementRow,
                          $StudentAchievementsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._studentAchievementsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).studentAchievementsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'student_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StudentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentsTableTable,
      StudentRow,
      $$StudentsTableTableFilterComposer,
      $$StudentsTableTableOrderingComposer,
      $$StudentsTableTableAnnotationComposer,
      $$StudentsTableTableCreateCompanionBuilder,
      $$StudentsTableTableUpdateCompanionBuilder,
      (StudentRow, $$StudentsTableTableReferences),
      StudentRow,
      PrefetchHooks Function({
        bool scheduleId,
        bool planId,
        bool familyId,
        bool studentNotesTableRefs,
        bool monthlyPaymentsTableRefs,
        bool studentProgressTableRefs,
        bool attendanceRecordsTableRefs,
        bool studentAchievementsTableRefs,
      })
    >;
typedef $$StudentNotesTableTableCreateCompanionBuilder =
    StudentNotesTableCompanion Function({
      Value<int> id,
      required int studentId,
      required String content,
      Value<String> category,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$StudentNotesTableTableUpdateCompanionBuilder =
    StudentNotesTableCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<String> content,
      Value<String> category,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$StudentNotesTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $StudentNotesTableTable, StudentNoteRow> {
  $$StudentNotesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) =>
      db.studentsTable.createAlias('student_notes__student_id__students__id');

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StudentNotesTableTableFilterComposer
    extends Composer<_$AppDatabase, $StudentNotesTableTable> {
  $$StudentNotesTableTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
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

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentNotesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentNotesTableTable> {
  $$StudentNotesTableTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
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

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentNotesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentNotesTableTable> {
  $$StudentNotesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentNotesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentNotesTableTable,
          StudentNoteRow,
          $$StudentNotesTableTableFilterComposer,
          $$StudentNotesTableTableOrderingComposer,
          $$StudentNotesTableTableAnnotationComposer,
          $$StudentNotesTableTableCreateCompanionBuilder,
          $$StudentNotesTableTableUpdateCompanionBuilder,
          (StudentNoteRow, $$StudentNotesTableTableReferences),
          StudentNoteRow,
          PrefetchHooks Function({bool studentId})
        > {
  $$StudentNotesTableTableTableManager(
    _$AppDatabase db,
    $StudentNotesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentNotesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentNotesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentNotesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StudentNotesTableCompanion(
                id: id,
                studentId: studentId,
                content: content,
                category: category,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required String content,
                Value<String> category = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StudentNotesTableCompanion.insert(
                id: id,
                studentId: studentId,
                content: content,
                category: category,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudentNotesTableTable, StudentNoteRow>(table),
                  $$StudentNotesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.studentId,
                        referencedTable: $$StudentNotesTableTableReferences
                            ._studentIdTable(db),
                        referencedColumn: $$StudentNotesTableTableReferences
                            ._studentIdTable(db)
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

typedef $$StudentNotesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentNotesTableTable,
      StudentNoteRow,
      $$StudentNotesTableTableFilterComposer,
      $$StudentNotesTableTableOrderingComposer,
      $$StudentNotesTableTableAnnotationComposer,
      $$StudentNotesTableTableCreateCompanionBuilder,
      $$StudentNotesTableTableUpdateCompanionBuilder,
      (StudentNoteRow, $$StudentNotesTableTableReferences),
      StudentNoteRow,
      PrefetchHooks Function({bool studentId})
    >;
typedef $$MonthlyPaymentsTableTableCreateCompanionBuilder =
    MonthlyPaymentsTableCompanion Function({
      Value<int> id,
      required int studentId,
      required String monthYear,
      required double baseAmount,
      Value<double> discountAmount,
      required double requiredAmount,
      Value<double> paidAmount,
      Value<String> status,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$MonthlyPaymentsTableTableUpdateCompanionBuilder =
    MonthlyPaymentsTableCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<String> monthYear,
      Value<double> baseAmount,
      Value<double> discountAmount,
      Value<double> requiredAmount,
      Value<double> paidAmount,
      Value<String> status,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$MonthlyPaymentsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MonthlyPaymentsTableTable,
          MonthlyPaymentRow
        > {
  $$MonthlyPaymentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) => db
      .studentsTable
      .createAlias('monthly_payments__student_id__students__id');

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PaymentTransactionsTableTable,
    List<PaymentTransactionRow>
  >
  _paymentTransactionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.paymentTransactionsTable,
        aliasName:
            'monthly_payments__id__payment_transactions__monthly_payment_id',
      );

  $$PaymentTransactionsTableTableProcessedTableManager
  get paymentTransactionsTableRefs {
    final manager = $$PaymentTransactionsTableTableTableManager(
      $_db,
      $_db.paymentTransactionsTable,
    ).filter((f) => f.monthlyPaymentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _paymentTransactionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MonthlyPaymentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyPaymentsTableTable> {
  $$MonthlyPaymentsTableTableFilterComposer({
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

  ColumnFilters<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get requiredAmount => $composableBuilder(
    column: $table.requiredAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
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

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> paymentTransactionsTableRefs(
    Expression<bool> Function($$PaymentTransactionsTableTableFilterComposer f)
    f,
  ) {
    final $$PaymentTransactionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.paymentTransactionsTable,
          getReferencedColumn: (t) => t.monthlyPaymentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaymentTransactionsTableTableFilterComposer(
                $db: $db,
                $table: $db.paymentTransactionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MonthlyPaymentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyPaymentsTableTable> {
  $$MonthlyPaymentsTableTableOrderingComposer({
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

  ColumnOrderings<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get requiredAmount => $composableBuilder(
    column: $table.requiredAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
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

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MonthlyPaymentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyPaymentsTableTable> {
  $$MonthlyPaymentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get monthYear =>
      $composableBuilder(column: $table.monthYear, builder: (column) => column);

  GeneratedColumn<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get requiredAmount => $composableBuilder(
    column: $table.requiredAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> paymentTransactionsTableRefs<T extends Object>(
    Expression<T> Function($$PaymentTransactionsTableTableAnnotationComposer a)
    f,
  ) {
    final $$PaymentTransactionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.paymentTransactionsTable,
          getReferencedColumn: (t) => t.monthlyPaymentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaymentTransactionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.paymentTransactionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MonthlyPaymentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyPaymentsTableTable,
          MonthlyPaymentRow,
          $$MonthlyPaymentsTableTableFilterComposer,
          $$MonthlyPaymentsTableTableOrderingComposer,
          $$MonthlyPaymentsTableTableAnnotationComposer,
          $$MonthlyPaymentsTableTableCreateCompanionBuilder,
          $$MonthlyPaymentsTableTableUpdateCompanionBuilder,
          (MonthlyPaymentRow, $$MonthlyPaymentsTableTableReferences),
          MonthlyPaymentRow,
          PrefetchHooks Function({
            bool studentId,
            bool paymentTransactionsTableRefs,
          })
        > {
  $$MonthlyPaymentsTableTableTableManager(
    _$AppDatabase db,
    $MonthlyPaymentsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyPaymentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyPaymentsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MonthlyPaymentsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<String> monthYear = const Value.absent(),
                Value<double> baseAmount = const Value.absent(),
                Value<double> discountAmount = const Value.absent(),
                Value<double> requiredAmount = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MonthlyPaymentsTableCompanion(
                id: id,
                studentId: studentId,
                monthYear: monthYear,
                baseAmount: baseAmount,
                discountAmount: discountAmount,
                requiredAmount: requiredAmount,
                paidAmount: paidAmount,
                status: status,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required String monthYear,
                required double baseAmount,
                Value<double> discountAmount = const Value.absent(),
                required double requiredAmount,
                Value<double> paidAmount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MonthlyPaymentsTableCompanion.insert(
                id: id,
                studentId: studentId,
                monthYear: monthYear,
                baseAmount: baseAmount,
                discountAmount: discountAmount,
                requiredAmount: requiredAmount,
                paidAmount: paidAmount,
                status: status,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MonthlyPaymentsTableTable, MonthlyPaymentRow>(
                    table,
                  ),
                  $$MonthlyPaymentsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({studentId = false, paymentTransactionsTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (paymentTransactionsTableRefs)
                      db.paymentTransactionsTable,
                  ],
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
                        if (studentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.studentId,
                            referencedTable:
                                $$MonthlyPaymentsTableTableReferences
                                    ._studentIdTable(db),
                            referencedColumn:
                                $$MonthlyPaymentsTableTableReferences
                                    ._studentIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (paymentTransactionsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          MonthlyPaymentRow,
                          $MonthlyPaymentsTableTable,
                          PaymentTransactionRow,
                          $PaymentTransactionsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$MonthlyPaymentsTableTableReferences
                              ._paymentTransactionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MonthlyPaymentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentTransactionsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'monthly_payment_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MonthlyPaymentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyPaymentsTableTable,
      MonthlyPaymentRow,
      $$MonthlyPaymentsTableTableFilterComposer,
      $$MonthlyPaymentsTableTableOrderingComposer,
      $$MonthlyPaymentsTableTableAnnotationComposer,
      $$MonthlyPaymentsTableTableCreateCompanionBuilder,
      $$MonthlyPaymentsTableTableUpdateCompanionBuilder,
      (MonthlyPaymentRow, $$MonthlyPaymentsTableTableReferences),
      MonthlyPaymentRow,
      PrefetchHooks Function({
        bool studentId,
        bool paymentTransactionsTableRefs,
      })
    >;
typedef $$PaymentTransactionsTableTableCreateCompanionBuilder =
    PaymentTransactionsTableCompanion Function({
      Value<int> id,
      required int monthlyPaymentId,
      Value<String?> batchId,
      required double amount,
      Value<DateTime> paidAt,
      Value<String?> notes,
    });
typedef $$PaymentTransactionsTableTableUpdateCompanionBuilder =
    PaymentTransactionsTableCompanion Function({
      Value<int> id,
      Value<int> monthlyPaymentId,
      Value<String?> batchId,
      Value<double> amount,
      Value<DateTime> paidAt,
      Value<String?> notes,
    });

final class $$PaymentTransactionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PaymentTransactionsTableTable,
          PaymentTransactionRow
        > {
  $$PaymentTransactionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MonthlyPaymentsTableTable _monthlyPaymentIdTable(_$AppDatabase db) =>
      db.monthlyPaymentsTable.createAlias(
        'payment_transactions__monthly_payment_id__monthly_payments__id',
      );

  $$MonthlyPaymentsTableTableProcessedTableManager get monthlyPaymentId {
    final $_column = $_itemColumn<int>('monthly_payment_id')!;

    final manager = $$MonthlyPaymentsTableTableTableManager(
      $_db,
      $_db.monthlyPaymentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_monthlyPaymentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PaymentTransactionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentTransactionsTableTable> {
  $$PaymentTransactionsTableTableFilterComposer({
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

  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$MonthlyPaymentsTableTableFilterComposer get monthlyPaymentId {
    final $$MonthlyPaymentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.monthlyPaymentId,
      referencedTable: $db.monthlyPaymentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyPaymentsTableTableFilterComposer(
            $db: $db,
            $table: $db.monthlyPaymentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentTransactionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentTransactionsTableTable> {
  $$PaymentTransactionsTableTableOrderingComposer({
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

  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$MonthlyPaymentsTableTableOrderingComposer get monthlyPaymentId {
    final $$MonthlyPaymentsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.monthlyPaymentId,
          referencedTable: $db.monthlyPaymentsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MonthlyPaymentsTableTableOrderingComposer(
                $db: $db,
                $table: $db.monthlyPaymentsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PaymentTransactionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentTransactionsTableTable> {
  $$PaymentTransactionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$MonthlyPaymentsTableTableAnnotationComposer get monthlyPaymentId {
    final $$MonthlyPaymentsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.monthlyPaymentId,
          referencedTable: $db.monthlyPaymentsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MonthlyPaymentsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.monthlyPaymentsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PaymentTransactionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentTransactionsTableTable,
          PaymentTransactionRow,
          $$PaymentTransactionsTableTableFilterComposer,
          $$PaymentTransactionsTableTableOrderingComposer,
          $$PaymentTransactionsTableTableAnnotationComposer,
          $$PaymentTransactionsTableTableCreateCompanionBuilder,
          $$PaymentTransactionsTableTableUpdateCompanionBuilder,
          (PaymentTransactionRow, $$PaymentTransactionsTableTableReferences),
          PaymentTransactionRow,
          PrefetchHooks Function({bool monthlyPaymentId})
        > {
  $$PaymentTransactionsTableTableTableManager(
    _$AppDatabase db,
    $PaymentTransactionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentTransactionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PaymentTransactionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PaymentTransactionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> monthlyPaymentId = const Value.absent(),
                Value<String?> batchId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PaymentTransactionsTableCompanion(
                id: id,
                monthlyPaymentId: monthlyPaymentId,
                batchId: batchId,
                amount: amount,
                paidAt: paidAt,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int monthlyPaymentId,
                Value<String?> batchId = const Value.absent(),
                required double amount,
                Value<DateTime> paidAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PaymentTransactionsTableCompanion.insert(
                id: id,
                monthlyPaymentId: monthlyPaymentId,
                batchId: batchId,
                amount: amount,
                paidAt: paidAt,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PaymentTransactionsTableTable,
                    PaymentTransactionRow
                  >(table),
                  $$PaymentTransactionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({monthlyPaymentId = false}) {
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
                    if (monthlyPaymentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.monthlyPaymentId,
                        referencedTable:
                            $$PaymentTransactionsTableTableReferences
                                ._monthlyPaymentIdTable(db),
                        referencedColumn:
                            $$PaymentTransactionsTableTableReferences
                                ._monthlyPaymentIdTable(db)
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

typedef $$PaymentTransactionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentTransactionsTableTable,
      PaymentTransactionRow,
      $$PaymentTransactionsTableTableFilterComposer,
      $$PaymentTransactionsTableTableOrderingComposer,
      $$PaymentTransactionsTableTableAnnotationComposer,
      $$PaymentTransactionsTableTableCreateCompanionBuilder,
      $$PaymentTransactionsTableTableUpdateCompanionBuilder,
      (PaymentTransactionRow, $$PaymentTransactionsTableTableReferences),
      PaymentTransactionRow,
      PrefetchHooks Function({bool monthlyPaymentId})
    >;
typedef $$ExpensesTableTableCreateCompanionBuilder =
    ExpensesTableCompanion Function({
      Value<int> id,
      required String title,
      required double amount,
      Value<String> category,
      required String date,
      Value<String?> notes,
    });
typedef $$ExpensesTableTableUpdateCompanionBuilder =
    ExpensesTableCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<double> amount,
      Value<String> category,
      Value<String> date,
      Value<String?> notes,
    });

class $$ExpensesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTableTable> {
  $$ExpensesTableTableFilterComposer({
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

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExpensesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTableTable> {
  $$ExpensesTableTableOrderingComposer({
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

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExpensesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTableTable> {
  $$ExpensesTableTableAnnotationComposer({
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

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$ExpensesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTableTable,
          ExpenseRow,
          $$ExpensesTableTableFilterComposer,
          $$ExpensesTableTableOrderingComposer,
          $$ExpensesTableTableAnnotationComposer,
          $$ExpensesTableTableCreateCompanionBuilder,
          $$ExpensesTableTableUpdateCompanionBuilder,
          (
            ExpenseRow,
            BaseReferences<_$AppDatabase, $ExpensesTableTable, ExpenseRow>,
          ),
          ExpenseRow,
          PrefetchHooks Function()
        > {
  $$ExpensesTableTableTableManager(_$AppDatabase db, $ExpensesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => ExpensesTableCompanion(
                id: id,
                title: title,
                amount: amount,
                category: category,
                date: date,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required double amount,
                Value<String> category = const Value.absent(),
                required String date,
                Value<String?> notes = const Value.absent(),
              }) => ExpensesTableCompanion.insert(
                id: id,
                title: title,
                amount: amount,
                category: category,
                date: date,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpensesTableTable, ExpenseRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ExpensesTableTable,
                    ExpenseRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExpensesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTableTable,
      ExpenseRow,
      $$ExpensesTableTableFilterComposer,
      $$ExpensesTableTableOrderingComposer,
      $$ExpensesTableTableAnnotationComposer,
      $$ExpensesTableTableCreateCompanionBuilder,
      $$ExpensesTableTableUpdateCompanionBuilder,
      (
        ExpenseRow,
        BaseReferences<_$AppDatabase, $ExpensesTableTable, ExpenseRow>,
      ),
      ExpenseRow,
      PrefetchHooks Function()
    >;
typedef $$StudentProgressTableTableCreateCompanionBuilder =
    StudentProgressTableCompanion Function({
      Value<int> id,
      required int studentId,
      required String date,
      Value<String?> memorizationLevel,
      Value<String?> tajweedLevel,
      Value<String?> readingLevel,
      Value<String?> behaviorLevel,
      Value<String?> strengths,
      Value<String?> improvementAreas,
      Value<String?> notes,
    });
typedef $$StudentProgressTableTableUpdateCompanionBuilder =
    StudentProgressTableCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<String> date,
      Value<String?> memorizationLevel,
      Value<String?> tajweedLevel,
      Value<String?> readingLevel,
      Value<String?> behaviorLevel,
      Value<String?> strengths,
      Value<String?> improvementAreas,
      Value<String?> notes,
    });

final class $$StudentProgressTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StudentProgressTableTable,
          StudentProgressRow
        > {
  $$StudentProgressTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) => db
      .studentsTable
      .createAlias('student_progress__student_id__students__id');

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StudentProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $StudentProgressTableTable> {
  $$StudentProgressTableTableFilterComposer({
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

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memorizationLevel => $composableBuilder(
    column: $table.memorizationLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tajweedLevel => $composableBuilder(
    column: $table.tajweedLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get readingLevel => $composableBuilder(
    column: $table.readingLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get behaviorLevel => $composableBuilder(
    column: $table.behaviorLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strengths => $composableBuilder(
    column: $table.strengths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get improvementAreas => $composableBuilder(
    column: $table.improvementAreas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentProgressTableTable> {
  $$StudentProgressTableTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memorizationLevel => $composableBuilder(
    column: $table.memorizationLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tajweedLevel => $composableBuilder(
    column: $table.tajweedLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get readingLevel => $composableBuilder(
    column: $table.readingLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get behaviorLevel => $composableBuilder(
    column: $table.behaviorLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strengths => $composableBuilder(
    column: $table.strengths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get improvementAreas => $composableBuilder(
    column: $table.improvementAreas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentProgressTableTable> {
  $$StudentProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get memorizationLevel => $composableBuilder(
    column: $table.memorizationLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tajweedLevel => $composableBuilder(
    column: $table.tajweedLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get readingLevel => $composableBuilder(
    column: $table.readingLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get behaviorLevel => $composableBuilder(
    column: $table.behaviorLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get strengths =>
      $composableBuilder(column: $table.strengths, builder: (column) => column);

  GeneratedColumn<String> get improvementAreas => $composableBuilder(
    column: $table.improvementAreas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentProgressTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentProgressTableTable,
          StudentProgressRow,
          $$StudentProgressTableTableFilterComposer,
          $$StudentProgressTableTableOrderingComposer,
          $$StudentProgressTableTableAnnotationComposer,
          $$StudentProgressTableTableCreateCompanionBuilder,
          $$StudentProgressTableTableUpdateCompanionBuilder,
          (StudentProgressRow, $$StudentProgressTableTableReferences),
          StudentProgressRow,
          PrefetchHooks Function({bool studentId})
        > {
  $$StudentProgressTableTableTableManager(
    _$AppDatabase db,
    $StudentProgressTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentProgressTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentProgressTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StudentProgressTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String?> memorizationLevel = const Value.absent(),
                Value<String?> tajweedLevel = const Value.absent(),
                Value<String?> readingLevel = const Value.absent(),
                Value<String?> behaviorLevel = const Value.absent(),
                Value<String?> strengths = const Value.absent(),
                Value<String?> improvementAreas = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => StudentProgressTableCompanion(
                id: id,
                studentId: studentId,
                date: date,
                memorizationLevel: memorizationLevel,
                tajweedLevel: tajweedLevel,
                readingLevel: readingLevel,
                behaviorLevel: behaviorLevel,
                strengths: strengths,
                improvementAreas: improvementAreas,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required String date,
                Value<String?> memorizationLevel = const Value.absent(),
                Value<String?> tajweedLevel = const Value.absent(),
                Value<String?> readingLevel = const Value.absent(),
                Value<String?> behaviorLevel = const Value.absent(),
                Value<String?> strengths = const Value.absent(),
                Value<String?> improvementAreas = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => StudentProgressTableCompanion.insert(
                id: id,
                studentId: studentId,
                date: date,
                memorizationLevel: memorizationLevel,
                tajweedLevel: tajweedLevel,
                readingLevel: readingLevel,
                behaviorLevel: behaviorLevel,
                strengths: strengths,
                improvementAreas: improvementAreas,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudentProgressTableTable, StudentProgressRow>(
                    table,
                  ),
                  $$StudentProgressTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.studentId,
                        referencedTable: $$StudentProgressTableTableReferences
                            ._studentIdTable(db),
                        referencedColumn: $$StudentProgressTableTableReferences
                            ._studentIdTable(db)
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

typedef $$StudentProgressTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentProgressTableTable,
      StudentProgressRow,
      $$StudentProgressTableTableFilterComposer,
      $$StudentProgressTableTableOrderingComposer,
      $$StudentProgressTableTableAnnotationComposer,
      $$StudentProgressTableTableCreateCompanionBuilder,
      $$StudentProgressTableTableUpdateCompanionBuilder,
      (StudentProgressRow, $$StudentProgressTableTableReferences),
      StudentProgressRow,
      PrefetchHooks Function({bool studentId})
    >;
typedef $$SessionsTableTableCreateCompanionBuilder =
    SessionsTableCompanion Function({
      Value<int> id,
      required int scheduleId,
      required String date,
      Value<String> status,
      Value<String?> cancellationReason,
    });
typedef $$SessionsTableTableUpdateCompanionBuilder =
    SessionsTableCompanion Function({
      Value<int> id,
      Value<int> scheduleId,
      Value<String> date,
      Value<String> status,
      Value<String?> cancellationReason,
    });

final class $$SessionsTableTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTableTable, SessionRow> {
  $$SessionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SchedulesTableTable _scheduleIdTable(_$AppDatabase db) =>
      db.schedulesTable.createAlias('sessions__schedule_id__schedules__id');

  $$SchedulesTableTableProcessedTableManager get scheduleId {
    final $_column = $_itemColumn<int>('schedule_id')!;

    final manager = $$SchedulesTableTableTableManager(
      $_db,
      $_db.schedulesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scheduleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $AttendanceRecordsTableTable,
    List<AttendanceRecordRow>
  >
  _attendanceRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.attendanceRecordsTable,
        aliasName: 'sessions__id__attendance_records__session_id',
      );

  $$AttendanceRecordsTableTableProcessedTableManager
  get attendanceRecordsTableRefs {
    final manager = $$AttendanceRecordsTableTableTableManager(
      $_db,
      $_db.attendanceRecordsTable,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _attendanceRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTableTable> {
  $$SessionsTableTableFilterComposer({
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

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cancellationReason => $composableBuilder(
    column: $table.cancellationReason,
    builder: (column) => ColumnFilters(column),
  );

  $$SchedulesTableTableFilterComposer get scheduleId {
    final $$SchedulesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableFilterComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> attendanceRecordsTableRefs(
    Expression<bool> Function($$AttendanceRecordsTableTableFilterComposer f) f,
  ) {
    final $$AttendanceRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceRecordsTable,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.attendanceRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTableTable> {
  $$SessionsTableTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cancellationReason => $composableBuilder(
    column: $table.cancellationReason,
    builder: (column) => ColumnOrderings(column),
  );

  $$SchedulesTableTableOrderingComposer get scheduleId {
    final $$SchedulesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableOrderingComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTableTable> {
  $$SessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get cancellationReason => $composableBuilder(
    column: $table.cancellationReason,
    builder: (column) => column,
  );

  $$SchedulesTableTableAnnotationComposer get scheduleId {
    final $$SchedulesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> attendanceRecordsTableRefs<T extends Object>(
    Expression<T> Function($$AttendanceRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$AttendanceRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceRecordsTable,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.attendanceRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTableTable,
          SessionRow,
          $$SessionsTableTableFilterComposer,
          $$SessionsTableTableOrderingComposer,
          $$SessionsTableTableAnnotationComposer,
          $$SessionsTableTableCreateCompanionBuilder,
          $$SessionsTableTableUpdateCompanionBuilder,
          (SessionRow, $$SessionsTableTableReferences),
          SessionRow,
          PrefetchHooks Function({
            bool scheduleId,
            bool attendanceRecordsTableRefs,
          })
        > {
  $$SessionsTableTableTableManager(_$AppDatabase db, $SessionsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> scheduleId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> cancellationReason = const Value.absent(),
              }) => SessionsTableCompanion(
                id: id,
                scheduleId: scheduleId,
                date: date,
                status: status,
                cancellationReason: cancellationReason,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int scheduleId,
                required String date,
                Value<String> status = const Value.absent(),
                Value<String?> cancellationReason = const Value.absent(),
              }) => SessionsTableCompanion.insert(
                id: id,
                scheduleId: scheduleId,
                date: date,
                status: status,
                cancellationReason: cancellationReason,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTableTable, SessionRow>(table),
                  $$SessionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({scheduleId = false, attendanceRecordsTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (attendanceRecordsTableRefs) db.attendanceRecordsTable,
                  ],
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
                        if (scheduleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.scheduleId,
                            referencedTable: $$SessionsTableTableReferences
                                ._scheduleIdTable(db),
                            referencedColumn: $$SessionsTableTableReferences
                                ._scheduleIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (attendanceRecordsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          SessionRow,
                          $SessionsTableTable,
                          AttendanceRecordRow,
                          $AttendanceRecordsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableTableReferences
                              ._attendanceRecordsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).attendanceRecordsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTableTable,
      SessionRow,
      $$SessionsTableTableFilterComposer,
      $$SessionsTableTableOrderingComposer,
      $$SessionsTableTableAnnotationComposer,
      $$SessionsTableTableCreateCompanionBuilder,
      $$SessionsTableTableUpdateCompanionBuilder,
      (SessionRow, $$SessionsTableTableReferences),
      SessionRow,
      PrefetchHooks Function({bool scheduleId, bool attendanceRecordsTableRefs})
    >;
typedef $$AttendanceRecordsTableTableCreateCompanionBuilder =
    AttendanceRecordsTableCompanion Function({
      Value<int> id,
      required int studentId,
      required int scheduleId,
      required int sessionId,
      required String date,
      Value<String> status,
    });
typedef $$AttendanceRecordsTableTableUpdateCompanionBuilder =
    AttendanceRecordsTableCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<int> scheduleId,
      Value<int> sessionId,
      Value<String> date,
      Value<String> status,
    });

final class $$AttendanceRecordsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AttendanceRecordsTableTable,
          AttendanceRecordRow
        > {
  $$AttendanceRecordsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) => db
      .studentsTable
      .createAlias('attendance_records__student_id__students__id');

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SchedulesTableTable _scheduleIdTable(_$AppDatabase db) => db
      .schedulesTable
      .createAlias('attendance_records__schedule_id__schedules__id');

  $$SchedulesTableTableProcessedTableManager get scheduleId {
    final $_column = $_itemColumn<int>('schedule_id')!;

    final manager = $$SchedulesTableTableTableManager(
      $_db,
      $_db.schedulesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scheduleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SessionsTableTable _sessionIdTable(_$AppDatabase db) => db
      .sessionsTable
      .createAlias('attendance_records__session_id__sessions__id');

  $$SessionsTableTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$SessionsTableTableTableManager(
      $_db,
      $_db.sessionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttendanceRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceRecordsTableTable> {
  $$AttendanceRecordsTableTableFilterComposer({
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

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SchedulesTableTableFilterComposer get scheduleId {
    final $$SchedulesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableFilterComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableTableFilterComposer get sessionId {
    final $$SessionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableFilterComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceRecordsTableTable> {
  $$AttendanceRecordsTableTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SchedulesTableTableOrderingComposer get scheduleId {
    final $$SchedulesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableOrderingComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableTableOrderingComposer get sessionId {
    final $$SessionsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableOrderingComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceRecordsTableTable> {
  $$AttendanceRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SchedulesTableTableAnnotationComposer get scheduleId {
    final $$SchedulesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableTableAnnotationComposer get sessionId {
    final $$SessionsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceRecordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttendanceRecordsTableTable,
          AttendanceRecordRow,
          $$AttendanceRecordsTableTableFilterComposer,
          $$AttendanceRecordsTableTableOrderingComposer,
          $$AttendanceRecordsTableTableAnnotationComposer,
          $$AttendanceRecordsTableTableCreateCompanionBuilder,
          $$AttendanceRecordsTableTableUpdateCompanionBuilder,
          (AttendanceRecordRow, $$AttendanceRecordsTableTableReferences),
          AttendanceRecordRow,
          PrefetchHooks Function({
            bool studentId,
            bool scheduleId,
            bool sessionId,
          })
        > {
  $$AttendanceRecordsTableTableTableManager(
    _$AppDatabase db,
    $AttendanceRecordsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendanceRecordsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AttendanceRecordsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AttendanceRecordsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<int> scheduleId = const Value.absent(),
                Value<int> sessionId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => AttendanceRecordsTableCompanion(
                id: id,
                studentId: studentId,
                scheduleId: scheduleId,
                sessionId: sessionId,
                date: date,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required int scheduleId,
                required int sessionId,
                required String date,
                Value<String> status = const Value.absent(),
              }) => AttendanceRecordsTableCompanion.insert(
                id: id,
                studentId: studentId,
                scheduleId: scheduleId,
                sessionId: sessionId,
                date: date,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AttendanceRecordsTableTable,
                    AttendanceRecordRow
                  >(table),
                  $$AttendanceRecordsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({studentId = false, scheduleId = false, sessionId = false}) {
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
                        if (studentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.studentId,
                            referencedTable:
                                $$AttendanceRecordsTableTableReferences
                                    ._studentIdTable(db),
                            referencedColumn:
                                $$AttendanceRecordsTableTableReferences
                                    ._studentIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (scheduleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.scheduleId,
                            referencedTable:
                                $$AttendanceRecordsTableTableReferences
                                    ._scheduleIdTable(db),
                            referencedColumn:
                                $$AttendanceRecordsTableTableReferences
                                    ._scheduleIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (sessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sessionId,
                            referencedTable:
                                $$AttendanceRecordsTableTableReferences
                                    ._sessionIdTable(db),
                            referencedColumn:
                                $$AttendanceRecordsTableTableReferences
                                    ._sessionIdTable(db)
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

typedef $$AttendanceRecordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttendanceRecordsTableTable,
      AttendanceRecordRow,
      $$AttendanceRecordsTableTableFilterComposer,
      $$AttendanceRecordsTableTableOrderingComposer,
      $$AttendanceRecordsTableTableAnnotationComposer,
      $$AttendanceRecordsTableTableCreateCompanionBuilder,
      $$AttendanceRecordsTableTableUpdateCompanionBuilder,
      (AttendanceRecordRow, $$AttendanceRecordsTableTableReferences),
      AttendanceRecordRow,
      PrefetchHooks Function({bool studentId, bool scheduleId, bool sessionId})
    >;
typedef $$StudentAchievementsTableTableCreateCompanionBuilder =
    StudentAchievementsTableCompanion Function({
      Value<int> id,
      required int studentId,
      required String type,
      Value<String?> riwayah,
      required String achievedDate,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$StudentAchievementsTableTableUpdateCompanionBuilder =
    StudentAchievementsTableCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<String> type,
      Value<String?> riwayah,
      Value<String> achievedDate,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$StudentAchievementsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StudentAchievementsTableTable,
          StudentAchievementRow
        > {
  $$StudentAchievementsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) => db
      .studentsTable
      .createAlias('student_achievements__student_id__students__id');

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StudentAchievementsTableTableFilterComposer
    extends Composer<_$AppDatabase, $StudentAchievementsTableTable> {
  $$StudentAchievementsTableTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riwayah => $composableBuilder(
    column: $table.riwayah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get achievedDate => $composableBuilder(
    column: $table.achievedDate,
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

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentAchievementsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentAchievementsTableTable> {
  $$StudentAchievementsTableTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riwayah => $composableBuilder(
    column: $table.riwayah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get achievedDate => $composableBuilder(
    column: $table.achievedDate,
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

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentAchievementsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentAchievementsTableTable> {
  $$StudentAchievementsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get riwayah =>
      $composableBuilder(column: $table.riwayah, builder: (column) => column);

  GeneratedColumn<String> get achievedDate => $composableBuilder(
    column: $table.achievedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentAchievementsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentAchievementsTableTable,
          StudentAchievementRow,
          $$StudentAchievementsTableTableFilterComposer,
          $$StudentAchievementsTableTableOrderingComposer,
          $$StudentAchievementsTableTableAnnotationComposer,
          $$StudentAchievementsTableTableCreateCompanionBuilder,
          $$StudentAchievementsTableTableUpdateCompanionBuilder,
          (StudentAchievementRow, $$StudentAchievementsTableTableReferences),
          StudentAchievementRow,
          PrefetchHooks Function({bool studentId})
        > {
  $$StudentAchievementsTableTableTableManager(
    _$AppDatabase db,
    $StudentAchievementsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentAchievementsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$StudentAchievementsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StudentAchievementsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> riwayah = const Value.absent(),
                Value<String> achievedDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentAchievementsTableCompanion(
                id: id,
                studentId: studentId,
                type: type,
                riwayah: riwayah,
                achievedDate: achievedDate,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required String type,
                Value<String?> riwayah = const Value.absent(),
                required String achievedDate,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentAchievementsTableCompanion.insert(
                id: id,
                studentId: studentId,
                type: type,
                riwayah: riwayah,
                achievedDate: achievedDate,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $StudentAchievementsTableTable,
                    StudentAchievementRow
                  >(table),
                  $$StudentAchievementsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.studentId,
                        referencedTable:
                            $$StudentAchievementsTableTableReferences
                                ._studentIdTable(db),
                        referencedColumn:
                            $$StudentAchievementsTableTableReferences
                                ._studentIdTable(db)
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

typedef $$StudentAchievementsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentAchievementsTableTable,
      StudentAchievementRow,
      $$StudentAchievementsTableTableFilterComposer,
      $$StudentAchievementsTableTableOrderingComposer,
      $$StudentAchievementsTableTableAnnotationComposer,
      $$StudentAchievementsTableTableCreateCompanionBuilder,
      $$StudentAchievementsTableTableUpdateCompanionBuilder,
      (StudentAchievementRow, $$StudentAchievementsTableTableReferences),
      StudentAchievementRow,
      PrefetchHooks Function({bool studentId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SchedulesTableTableTableManager get schedulesTable =>
      $$SchedulesTableTableTableManager(_db, _db.schedulesTable);
  $$FamiliesTableTableTableManager get familiesTable =>
      $$FamiliesTableTableTableManager(_db, _db.familiesTable);
  $$PaymentPlansTableTableTableManager get paymentPlansTable =>
      $$PaymentPlansTableTableTableManager(_db, _db.paymentPlansTable);
  $$StudentsTableTableTableManager get studentsTable =>
      $$StudentsTableTableTableManager(_db, _db.studentsTable);
  $$StudentNotesTableTableTableManager get studentNotesTable =>
      $$StudentNotesTableTableTableManager(_db, _db.studentNotesTable);
  $$MonthlyPaymentsTableTableTableManager get monthlyPaymentsTable =>
      $$MonthlyPaymentsTableTableTableManager(_db, _db.monthlyPaymentsTable);
  $$PaymentTransactionsTableTableTableManager get paymentTransactionsTable =>
      $$PaymentTransactionsTableTableTableManager(
        _db,
        _db.paymentTransactionsTable,
      );
  $$ExpensesTableTableTableManager get expensesTable =>
      $$ExpensesTableTableTableManager(_db, _db.expensesTable);
  $$StudentProgressTableTableTableManager get studentProgressTable =>
      $$StudentProgressTableTableTableManager(_db, _db.studentProgressTable);
  $$SessionsTableTableTableManager get sessionsTable =>
      $$SessionsTableTableTableManager(_db, _db.sessionsTable);
  $$AttendanceRecordsTableTableTableManager get attendanceRecordsTable =>
      $$AttendanceRecordsTableTableTableManager(
        _db,
        _db.attendanceRecordsTable,
      );
  $$StudentAchievementsTableTableTableManager get studentAchievementsTable =>
      $$StudentAchievementsTableTableTableManager(
        _db,
        _db.studentAchievementsTable,
      );
}
