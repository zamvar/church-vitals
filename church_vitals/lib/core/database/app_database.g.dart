// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ChurchesTableTable extends ChurchesTable
    with TableInfo<$ChurchesTableTable, ChurchesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChurchesTableTable(this.attachedDatabase, [this._alias]);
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
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _districtMeta = const VerificationMeta(
    'district',
  );
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
    'district',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conferenceMeta = const VerificationMeta(
    'conference',
  );
  @override
  late final GeneratedColumn<String> conference = GeneratedColumn<String>(
    'conference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assignedEmailMeta = const VerificationMeta(
    'assignedEmail',
  );
  @override
  late final GeneratedColumn<String> assignedEmail = GeneratedColumn<String>(
    'assigned_email',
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
    name,
    district,
    conference,
    assignedEmail,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'churches';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChurchesTableData> instance, {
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
    if (data.containsKey('district')) {
      context.handle(
        _districtMeta,
        district.isAcceptableOrUnknown(data['district']!, _districtMeta),
      );
    } else if (isInserting) {
      context.missing(_districtMeta);
    }
    if (data.containsKey('conference')) {
      context.handle(
        _conferenceMeta,
        conference.isAcceptableOrUnknown(data['conference']!, _conferenceMeta),
      );
    } else if (isInserting) {
      context.missing(_conferenceMeta);
    }
    if (data.containsKey('assigned_email')) {
      context.handle(
        _assignedEmailMeta,
        assignedEmail.isAcceptableOrUnknown(
          data['assigned_email']!,
          _assignedEmailMeta,
        ),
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
  ChurchesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChurchesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      district: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}district'],
      )!,
      conference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conference'],
      )!,
      assignedEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assigned_email'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ChurchesTableTable createAlias(String alias) {
    return $ChurchesTableTable(attachedDatabase, alias);
  }
}

class ChurchesTableData extends DataClass
    implements Insertable<ChurchesTableData> {
  /// e.g. "BAESA", "MANILA-CENTRAL"
  final String id;
  final String name;
  final String district;
  final String conference;

  /// Assigned pastor/user email
  final String? assignedEmail;
  final DateTime createdAt;
  const ChurchesTableData({
    required this.id,
    required this.name,
    required this.district,
    required this.conference,
    this.assignedEmail,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['district'] = Variable<String>(district);
    map['conference'] = Variable<String>(conference);
    if (!nullToAbsent || assignedEmail != null) {
      map['assigned_email'] = Variable<String>(assignedEmail);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ChurchesTableCompanion toCompanion(bool nullToAbsent) {
    return ChurchesTableCompanion(
      id: Value(id),
      name: Value(name),
      district: Value(district),
      conference: Value(conference),
      assignedEmail: assignedEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedEmail),
      createdAt: Value(createdAt),
    );
  }

  factory ChurchesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChurchesTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      district: serializer.fromJson<String>(json['district']),
      conference: serializer.fromJson<String>(json['conference']),
      assignedEmail: serializer.fromJson<String?>(json['assignedEmail']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'district': serializer.toJson<String>(district),
      'conference': serializer.toJson<String>(conference),
      'assignedEmail': serializer.toJson<String?>(assignedEmail),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ChurchesTableData copyWith({
    String? id,
    String? name,
    String? district,
    String? conference,
    Value<String?> assignedEmail = const Value.absent(),
    DateTime? createdAt,
  }) => ChurchesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    district: district ?? this.district,
    conference: conference ?? this.conference,
    assignedEmail: assignedEmail.present
        ? assignedEmail.value
        : this.assignedEmail,
    createdAt: createdAt ?? this.createdAt,
  );
  ChurchesTableData copyWithCompanion(ChurchesTableCompanion data) {
    return ChurchesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      district: data.district.present ? data.district.value : this.district,
      conference: data.conference.present
          ? data.conference.value
          : this.conference,
      assignedEmail: data.assignedEmail.present
          ? data.assignedEmail.value
          : this.assignedEmail,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChurchesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('district: $district, ')
          ..write('conference: $conference, ')
          ..write('assignedEmail: $assignedEmail, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, district, conference, assignedEmail, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChurchesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.district == this.district &&
          other.conference == this.conference &&
          other.assignedEmail == this.assignedEmail &&
          other.createdAt == this.createdAt);
}

class ChurchesTableCompanion extends UpdateCompanion<ChurchesTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> district;
  final Value<String> conference;
  final Value<String?> assignedEmail;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ChurchesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.district = const Value.absent(),
    this.conference = const Value.absent(),
    this.assignedEmail = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChurchesTableCompanion.insert({
    required String id,
    required String name,
    required String district,
    required String conference,
    this.assignedEmail = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       district = Value(district),
       conference = Value(conference);
  static Insertable<ChurchesTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? district,
    Expression<String>? conference,
    Expression<String>? assignedEmail,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (district != null) 'district': district,
      if (conference != null) 'conference': conference,
      if (assignedEmail != null) 'assigned_email': assignedEmail,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChurchesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? district,
    Value<String>? conference,
    Value<String?>? assignedEmail,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ChurchesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      district: district ?? this.district,
      conference: conference ?? this.conference,
      assignedEmail: assignedEmail ?? this.assignedEmail,
      createdAt: createdAt ?? this.createdAt,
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
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (conference.present) {
      map['conference'] = Variable<String>(conference.value);
    }
    if (assignedEmail.present) {
      map['assigned_email'] = Variable<String>(assignedEmail.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChurchesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('district: $district, ')
          ..write('conference: $conference, ')
          ..write('assignedEmail: $assignedEmail, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReportingPeriodsTableTable extends ReportingPeriodsTable
    with TableInfo<$ReportingPeriodsTableTable, ReportingPeriodsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportingPeriodsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _churchIdMeta = const VerificationMeta(
    'churchId',
  );
  @override
  late final GeneratedColumn<String> churchId = GeneratedColumn<String>(
    'church_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES churches (id)',
    ),
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quarterMeta = const VerificationMeta(
    'quarter',
  );
  @override
  late final GeneratedColumn<int> quarter = GeneratedColumn<int>(
    'quarter',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (quarter BETWEEN 1 AND 4)',
  );
  static const VerificationMeta _isSubmittedMeta = const VerificationMeta(
    'isSubmitted',
  );
  @override
  late final GeneratedColumn<bool> isSubmitted = GeneratedColumn<bool>(
    'is_submitted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_submitted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _submittedAtMeta = const VerificationMeta(
    'submittedAt',
  );
  @override
  late final GeneratedColumn<DateTime> submittedAt = GeneratedColumn<DateTime>(
    'submitted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
    churchId,
    year,
    quarter,
    isSubmitted,
    submittedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reporting_periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportingPeriodsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('church_id')) {
      context.handle(
        _churchIdMeta,
        churchId.isAcceptableOrUnknown(data['church_id']!, _churchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_churchIdMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('quarter')) {
      context.handle(
        _quarterMeta,
        quarter.isAcceptableOrUnknown(data['quarter']!, _quarterMeta),
      );
    } else if (isInserting) {
      context.missing(_quarterMeta);
    }
    if (data.containsKey('is_submitted')) {
      context.handle(
        _isSubmittedMeta,
        isSubmitted.isAcceptableOrUnknown(
          data['is_submitted']!,
          _isSubmittedMeta,
        ),
      );
    }
    if (data.containsKey('submitted_at')) {
      context.handle(
        _submittedAtMeta,
        submittedAt.isAcceptableOrUnknown(
          data['submitted_at']!,
          _submittedAtMeta,
        ),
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
  ReportingPeriodsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportingPeriodsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      churchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}church_id'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      quarter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quarter'],
      )!,
      isSubmitted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_submitted'],
      )!,
      submittedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}submitted_at'],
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
  $ReportingPeriodsTableTable createAlias(String alias) {
    return $ReportingPeriodsTableTable(attachedDatabase, alias);
  }
}

class ReportingPeriodsTableData extends DataClass
    implements Insertable<ReportingPeriodsTableData> {
  final int id;
  final String churchId;

  /// Calendar year e.g. 2025
  final int year;

  /// 1–4
  final int quarter;

  /// Whether the pastor has locked/submitted this quarter
  final bool isSubmitted;
  final DateTime? submittedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ReportingPeriodsTableData({
    required this.id,
    required this.churchId,
    required this.year,
    required this.quarter,
    required this.isSubmitted,
    this.submittedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['church_id'] = Variable<String>(churchId);
    map['year'] = Variable<int>(year);
    map['quarter'] = Variable<int>(quarter);
    map['is_submitted'] = Variable<bool>(isSubmitted);
    if (!nullToAbsent || submittedAt != null) {
      map['submitted_at'] = Variable<DateTime>(submittedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReportingPeriodsTableCompanion toCompanion(bool nullToAbsent) {
    return ReportingPeriodsTableCompanion(
      id: Value(id),
      churchId: Value(churchId),
      year: Value(year),
      quarter: Value(quarter),
      isSubmitted: Value(isSubmitted),
      submittedAt: submittedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(submittedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReportingPeriodsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportingPeriodsTableData(
      id: serializer.fromJson<int>(json['id']),
      churchId: serializer.fromJson<String>(json['churchId']),
      year: serializer.fromJson<int>(json['year']),
      quarter: serializer.fromJson<int>(json['quarter']),
      isSubmitted: serializer.fromJson<bool>(json['isSubmitted']),
      submittedAt: serializer.fromJson<DateTime?>(json['submittedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'churchId': serializer.toJson<String>(churchId),
      'year': serializer.toJson<int>(year),
      'quarter': serializer.toJson<int>(quarter),
      'isSubmitted': serializer.toJson<bool>(isSubmitted),
      'submittedAt': serializer.toJson<DateTime?>(submittedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReportingPeriodsTableData copyWith({
    int? id,
    String? churchId,
    int? year,
    int? quarter,
    bool? isSubmitted,
    Value<DateTime?> submittedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ReportingPeriodsTableData(
    id: id ?? this.id,
    churchId: churchId ?? this.churchId,
    year: year ?? this.year,
    quarter: quarter ?? this.quarter,
    isSubmitted: isSubmitted ?? this.isSubmitted,
    submittedAt: submittedAt.present ? submittedAt.value : this.submittedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReportingPeriodsTableData copyWithCompanion(
    ReportingPeriodsTableCompanion data,
  ) {
    return ReportingPeriodsTableData(
      id: data.id.present ? data.id.value : this.id,
      churchId: data.churchId.present ? data.churchId.value : this.churchId,
      year: data.year.present ? data.year.value : this.year,
      quarter: data.quarter.present ? data.quarter.value : this.quarter,
      isSubmitted: data.isSubmitted.present
          ? data.isSubmitted.value
          : this.isSubmitted,
      submittedAt: data.submittedAt.present
          ? data.submittedAt.value
          : this.submittedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportingPeriodsTableData(')
          ..write('id: $id, ')
          ..write('churchId: $churchId, ')
          ..write('year: $year, ')
          ..write('quarter: $quarter, ')
          ..write('isSubmitted: $isSubmitted, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    churchId,
    year,
    quarter,
    isSubmitted,
    submittedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportingPeriodsTableData &&
          other.id == this.id &&
          other.churchId == this.churchId &&
          other.year == this.year &&
          other.quarter == this.quarter &&
          other.isSubmitted == this.isSubmitted &&
          other.submittedAt == this.submittedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReportingPeriodsTableCompanion
    extends UpdateCompanion<ReportingPeriodsTableData> {
  final Value<int> id;
  final Value<String> churchId;
  final Value<int> year;
  final Value<int> quarter;
  final Value<bool> isSubmitted;
  final Value<DateTime?> submittedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ReportingPeriodsTableCompanion({
    this.id = const Value.absent(),
    this.churchId = const Value.absent(),
    this.year = const Value.absent(),
    this.quarter = const Value.absent(),
    this.isSubmitted = const Value.absent(),
    this.submittedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ReportingPeriodsTableCompanion.insert({
    this.id = const Value.absent(),
    required String churchId,
    required int year,
    required int quarter,
    this.isSubmitted = const Value.absent(),
    this.submittedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : churchId = Value(churchId),
       year = Value(year),
       quarter = Value(quarter);
  static Insertable<ReportingPeriodsTableData> custom({
    Expression<int>? id,
    Expression<String>? churchId,
    Expression<int>? year,
    Expression<int>? quarter,
    Expression<bool>? isSubmitted,
    Expression<DateTime>? submittedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (churchId != null) 'church_id': churchId,
      if (year != null) 'year': year,
      if (quarter != null) 'quarter': quarter,
      if (isSubmitted != null) 'is_submitted': isSubmitted,
      if (submittedAt != null) 'submitted_at': submittedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ReportingPeriodsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? churchId,
    Value<int>? year,
    Value<int>? quarter,
    Value<bool>? isSubmitted,
    Value<DateTime?>? submittedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ReportingPeriodsTableCompanion(
      id: id ?? this.id,
      churchId: churchId ?? this.churchId,
      year: year ?? this.year,
      quarter: quarter ?? this.quarter,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      submittedAt: submittedAt ?? this.submittedAt,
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
    if (churchId.present) {
      map['church_id'] = Variable<String>(churchId.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (quarter.present) {
      map['quarter'] = Variable<int>(quarter.value);
    }
    if (isSubmitted.present) {
      map['is_submitted'] = Variable<bool>(isSubmitted.value);
    }
    if (submittedAt.present) {
      map['submitted_at'] = Variable<DateTime>(submittedAt.value);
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
    return (StringBuffer('ReportingPeriodsTableCompanion(')
          ..write('id: $id, ')
          ..write('churchId: $churchId, ')
          ..write('year: $year, ')
          ..write('quarter: $quarter, ')
          ..write('isSubmitted: $isSubmitted, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $VitalsModulesTableTable extends VitalsModulesTable
    with TableInfo<$VitalsModulesTableTable, VitalsModulesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VitalsModulesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reportingPeriodIdMeta = const VerificationMeta(
    'reportingPeriodId',
  );
  @override
  late final GeneratedColumn<int> reportingPeriodId = GeneratedColumn<int>(
    'reporting_period_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES reporting_periods (id)',
    ),
  );
  static const VerificationMeta _moduleKeyMeta = const VerificationMeta(
    'moduleKey',
  );
  @override
  late final GeneratedColumn<String> moduleKey = GeneratedColumn<String>(
    'module_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    reportingPeriodId,
    moduleKey,
    payloadJson,
    isSynced,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vitals_modules';
  @override
  VerificationContext validateIntegrity(
    Insertable<VitalsModulesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reporting_period_id')) {
      context.handle(
        _reportingPeriodIdMeta,
        reportingPeriodId.isAcceptableOrUnknown(
          data['reporting_period_id']!,
          _reportingPeriodIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reportingPeriodIdMeta);
    }
    if (data.containsKey('module_key')) {
      context.handle(
        _moduleKeyMeta,
        moduleKey.isAcceptableOrUnknown(data['module_key']!, _moduleKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleKeyMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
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
  VitalsModulesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VitalsModulesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reportingPeriodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reporting_period_id'],
      )!,
      moduleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_key'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VitalsModulesTableTable createAlias(String alias) {
    return $VitalsModulesTableTable(attachedDatabase, alias);
  }
}

class VitalsModulesTableData extends DataClass
    implements Insertable<VitalsModulesTableData> {
  final int id;
  final int reportingPeriodId;

  /// e.g., 'infrastructure', 'secretariat', 'leadership'
  final String moduleKey;

  /// The raw JSON key-value store containing the answers mapping to the CMS schema
  final String payloadJson;

  /// Marks if the payload has been synchronized with Firestore
  final bool isSynced;
  final DateTime updatedAt;
  const VitalsModulesTableData({
    required this.id,
    required this.reportingPeriodId,
    required this.moduleKey,
    required this.payloadJson,
    required this.isSynced,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reporting_period_id'] = Variable<int>(reportingPeriodId);
    map['module_key'] = Variable<String>(moduleKey);
    map['payload_json'] = Variable<String>(payloadJson);
    map['is_synced'] = Variable<bool>(isSynced);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VitalsModulesTableCompanion toCompanion(bool nullToAbsent) {
    return VitalsModulesTableCompanion(
      id: Value(id),
      reportingPeriodId: Value(reportingPeriodId),
      moduleKey: Value(moduleKey),
      payloadJson: Value(payloadJson),
      isSynced: Value(isSynced),
      updatedAt: Value(updatedAt),
    );
  }

  factory VitalsModulesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VitalsModulesTableData(
      id: serializer.fromJson<int>(json['id']),
      reportingPeriodId: serializer.fromJson<int>(json['reportingPeriodId']),
      moduleKey: serializer.fromJson<String>(json['moduleKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reportingPeriodId': serializer.toJson<int>(reportingPeriodId),
      'moduleKey': serializer.toJson<String>(moduleKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'isSynced': serializer.toJson<bool>(isSynced),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VitalsModulesTableData copyWith({
    int? id,
    int? reportingPeriodId,
    String? moduleKey,
    String? payloadJson,
    bool? isSynced,
    DateTime? updatedAt,
  }) => VitalsModulesTableData(
    id: id ?? this.id,
    reportingPeriodId: reportingPeriodId ?? this.reportingPeriodId,
    moduleKey: moduleKey ?? this.moduleKey,
    payloadJson: payloadJson ?? this.payloadJson,
    isSynced: isSynced ?? this.isSynced,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VitalsModulesTableData copyWithCompanion(VitalsModulesTableCompanion data) {
    return VitalsModulesTableData(
      id: data.id.present ? data.id.value : this.id,
      reportingPeriodId: data.reportingPeriodId.present
          ? data.reportingPeriodId.value
          : this.reportingPeriodId,
      moduleKey: data.moduleKey.present ? data.moduleKey.value : this.moduleKey,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VitalsModulesTableData(')
          ..write('id: $id, ')
          ..write('reportingPeriodId: $reportingPeriodId, ')
          ..write('moduleKey: $moduleKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('isSynced: $isSynced, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    reportingPeriodId,
    moduleKey,
    payloadJson,
    isSynced,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VitalsModulesTableData &&
          other.id == this.id &&
          other.reportingPeriodId == this.reportingPeriodId &&
          other.moduleKey == this.moduleKey &&
          other.payloadJson == this.payloadJson &&
          other.isSynced == this.isSynced &&
          other.updatedAt == this.updatedAt);
}

class VitalsModulesTableCompanion
    extends UpdateCompanion<VitalsModulesTableData> {
  final Value<int> id;
  final Value<int> reportingPeriodId;
  final Value<String> moduleKey;
  final Value<String> payloadJson;
  final Value<bool> isSynced;
  final Value<DateTime> updatedAt;
  const VitalsModulesTableCompanion({
    this.id = const Value.absent(),
    this.reportingPeriodId = const Value.absent(),
    this.moduleKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  VitalsModulesTableCompanion.insert({
    this.id = const Value.absent(),
    required int reportingPeriodId,
    required String moduleKey,
    required String payloadJson,
    this.isSynced = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : reportingPeriodId = Value(reportingPeriodId),
       moduleKey = Value(moduleKey),
       payloadJson = Value(payloadJson);
  static Insertable<VitalsModulesTableData> custom({
    Expression<int>? id,
    Expression<int>? reportingPeriodId,
    Expression<String>? moduleKey,
    Expression<String>? payloadJson,
    Expression<bool>? isSynced,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportingPeriodId != null) 'reporting_period_id': reportingPeriodId,
      if (moduleKey != null) 'module_key': moduleKey,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (isSynced != null) 'is_synced': isSynced,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  VitalsModulesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? reportingPeriodId,
    Value<String>? moduleKey,
    Value<String>? payloadJson,
    Value<bool>? isSynced,
    Value<DateTime>? updatedAt,
  }) {
    return VitalsModulesTableCompanion(
      id: id ?? this.id,
      reportingPeriodId: reportingPeriodId ?? this.reportingPeriodId,
      moduleKey: moduleKey ?? this.moduleKey,
      payloadJson: payloadJson ?? this.payloadJson,
      isSynced: isSynced ?? this.isSynced,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reportingPeriodId.present) {
      map['reporting_period_id'] = Variable<int>(reportingPeriodId.value);
    }
    if (moduleKey.present) {
      map['module_key'] = Variable<String>(moduleKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VitalsModulesTableCompanion(')
          ..write('id: $id, ')
          ..write('reportingPeriodId: $reportingPeriodId, ')
          ..write('moduleKey: $moduleKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('isSynced: $isSynced, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ChurchesTableTable churchesTable = $ChurchesTableTable(this);
  late final $ReportingPeriodsTableTable reportingPeriodsTable =
      $ReportingPeriodsTableTable(this);
  late final $VitalsModulesTableTable vitalsModulesTable =
      $VitalsModulesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    churchesTable,
    reportingPeriodsTable,
    vitalsModulesTable,
  ];
}

typedef $$ChurchesTableTableCreateCompanionBuilder =
    ChurchesTableCompanion Function({
      required String id,
      required String name,
      required String district,
      required String conference,
      Value<String?> assignedEmail,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$ChurchesTableTableUpdateCompanionBuilder =
    ChurchesTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> district,
      Value<String> conference,
      Value<String?> assignedEmail,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ChurchesTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $ChurchesTableTable, ChurchesTableData> {
  $$ChurchesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ReportingPeriodsTableTable,
    List<ReportingPeriodsTableData>
  >
  _reportingPeriodsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.reportingPeriodsTable,
        aliasName: $_aliasNameGenerator(
          db.churchesTable.id,
          db.reportingPeriodsTable.churchId,
        ),
      );

  $$ReportingPeriodsTableTableProcessedTableManager
  get reportingPeriodsTableRefs {
    final manager = $$ReportingPeriodsTableTableTableManager(
      $_db,
      $_db.reportingPeriodsTable,
    ).filter((f) => f.churchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _reportingPeriodsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChurchesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ChurchesTableTable> {
  $$ChurchesTableTableFilterComposer({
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

  ColumnFilters<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conference => $composableBuilder(
    column: $table.conference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assignedEmail => $composableBuilder(
    column: $table.assignedEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> reportingPeriodsTableRefs(
    Expression<bool> Function($$ReportingPeriodsTableTableFilterComposer f) f,
  ) {
    final $$ReportingPeriodsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.reportingPeriodsTable,
          getReferencedColumn: (t) => t.churchId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReportingPeriodsTableTableFilterComposer(
                $db: $db,
                $table: $db.reportingPeriodsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ChurchesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ChurchesTableTable> {
  $$ChurchesTableTableOrderingComposer({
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

  ColumnOrderings<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conference => $composableBuilder(
    column: $table.conference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignedEmail => $composableBuilder(
    column: $table.assignedEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChurchesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChurchesTableTable> {
  $$ChurchesTableTableAnnotationComposer({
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

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<String> get conference => $composableBuilder(
    column: $table.conference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get assignedEmail => $composableBuilder(
    column: $table.assignedEmail,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> reportingPeriodsTableRefs<T extends Object>(
    Expression<T> Function($$ReportingPeriodsTableTableAnnotationComposer a) f,
  ) {
    final $$ReportingPeriodsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.reportingPeriodsTable,
          getReferencedColumn: (t) => t.churchId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReportingPeriodsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.reportingPeriodsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ChurchesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChurchesTableTable,
          ChurchesTableData,
          $$ChurchesTableTableFilterComposer,
          $$ChurchesTableTableOrderingComposer,
          $$ChurchesTableTableAnnotationComposer,
          $$ChurchesTableTableCreateCompanionBuilder,
          $$ChurchesTableTableUpdateCompanionBuilder,
          (ChurchesTableData, $$ChurchesTableTableReferences),
          ChurchesTableData,
          PrefetchHooks Function({bool reportingPeriodsTableRefs})
        > {
  $$ChurchesTableTableTableManager(_$AppDatabase db, $ChurchesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChurchesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChurchesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChurchesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> conference = const Value.absent(),
                Value<String?> assignedEmail = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChurchesTableCompanion(
                id: id,
                name: name,
                district: district,
                conference: conference,
                assignedEmail: assignedEmail,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String district,
                required String conference,
                Value<String?> assignedEmail = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChurchesTableCompanion.insert(
                id: id,
                name: name,
                district: district,
                conference: conference,
                assignedEmail: assignedEmail,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChurchesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reportingPeriodsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (reportingPeriodsTableRefs) db.reportingPeriodsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reportingPeriodsTableRefs)
                    await $_getPrefetchedData<
                      ChurchesTableData,
                      $ChurchesTableTable,
                      ReportingPeriodsTableData
                    >(
                      currentTable: table,
                      referencedTable: $$ChurchesTableTableReferences
                          ._reportingPeriodsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ChurchesTableTableReferences(
                            db,
                            table,
                            p0,
                          ).reportingPeriodsTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.churchId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ChurchesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChurchesTableTable,
      ChurchesTableData,
      $$ChurchesTableTableFilterComposer,
      $$ChurchesTableTableOrderingComposer,
      $$ChurchesTableTableAnnotationComposer,
      $$ChurchesTableTableCreateCompanionBuilder,
      $$ChurchesTableTableUpdateCompanionBuilder,
      (ChurchesTableData, $$ChurchesTableTableReferences),
      ChurchesTableData,
      PrefetchHooks Function({bool reportingPeriodsTableRefs})
    >;
typedef $$ReportingPeriodsTableTableCreateCompanionBuilder =
    ReportingPeriodsTableCompanion Function({
      Value<int> id,
      required String churchId,
      required int year,
      required int quarter,
      Value<bool> isSubmitted,
      Value<DateTime?> submittedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ReportingPeriodsTableTableUpdateCompanionBuilder =
    ReportingPeriodsTableCompanion Function({
      Value<int> id,
      Value<String> churchId,
      Value<int> year,
      Value<int> quarter,
      Value<bool> isSubmitted,
      Value<DateTime?> submittedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ReportingPeriodsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReportingPeriodsTableTable,
          ReportingPeriodsTableData
        > {
  $$ReportingPeriodsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ChurchesTableTable _churchIdTable(_$AppDatabase db) =>
      db.churchesTable.createAlias(
        $_aliasNameGenerator(
          db.reportingPeriodsTable.churchId,
          db.churchesTable.id,
        ),
      );

  $$ChurchesTableTableProcessedTableManager get churchId {
    final $_column = $_itemColumn<String>('church_id')!;

    final manager = $$ChurchesTableTableTableManager(
      $_db,
      $_db.churchesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_churchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $VitalsModulesTableTable,
    List<VitalsModulesTableData>
  >
  _vitalsModulesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vitalsModulesTable,
        aliasName: $_aliasNameGenerator(
          db.reportingPeriodsTable.id,
          db.vitalsModulesTable.reportingPeriodId,
        ),
      );

  $$VitalsModulesTableTableProcessedTableManager get vitalsModulesTableRefs {
    final manager = $$VitalsModulesTableTableTableManager(
      $_db,
      $_db.vitalsModulesTable,
    ).filter((f) => f.reportingPeriodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vitalsModulesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ReportingPeriodsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReportingPeriodsTableTable> {
  $$ReportingPeriodsTableTableFilterComposer({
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

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quarter => $composableBuilder(
    column: $table.quarter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSubmitted => $composableBuilder(
    column: $table.isSubmitted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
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

  $$ChurchesTableTableFilterComposer get churchId {
    final $$ChurchesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.churchId,
      referencedTable: $db.churchesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChurchesTableTableFilterComposer(
            $db: $db,
            $table: $db.churchesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> vitalsModulesTableRefs(
    Expression<bool> Function($$VitalsModulesTableTableFilterComposer f) f,
  ) {
    final $$VitalsModulesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vitalsModulesTable,
      getReferencedColumn: (t) => t.reportingPeriodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VitalsModulesTableTableFilterComposer(
            $db: $db,
            $table: $db.vitalsModulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReportingPeriodsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportingPeriodsTableTable> {
  $$ReportingPeriodsTableTableOrderingComposer({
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

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quarter => $composableBuilder(
    column: $table.quarter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSubmitted => $composableBuilder(
    column: $table.isSubmitted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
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

  $$ChurchesTableTableOrderingComposer get churchId {
    final $$ChurchesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.churchId,
      referencedTable: $db.churchesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChurchesTableTableOrderingComposer(
            $db: $db,
            $table: $db.churchesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportingPeriodsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportingPeriodsTableTable> {
  $$ReportingPeriodsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get quarter =>
      $composableBuilder(column: $table.quarter, builder: (column) => column);

  GeneratedColumn<bool> get isSubmitted => $composableBuilder(
    column: $table.isSubmitted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ChurchesTableTableAnnotationComposer get churchId {
    final $$ChurchesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.churchId,
      referencedTable: $db.churchesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChurchesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.churchesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> vitalsModulesTableRefs<T extends Object>(
    Expression<T> Function($$VitalsModulesTableTableAnnotationComposer a) f,
  ) {
    final $$VitalsModulesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vitalsModulesTable,
          getReferencedColumn: (t) => t.reportingPeriodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VitalsModulesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.vitalsModulesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ReportingPeriodsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportingPeriodsTableTable,
          ReportingPeriodsTableData,
          $$ReportingPeriodsTableTableFilterComposer,
          $$ReportingPeriodsTableTableOrderingComposer,
          $$ReportingPeriodsTableTableAnnotationComposer,
          $$ReportingPeriodsTableTableCreateCompanionBuilder,
          $$ReportingPeriodsTableTableUpdateCompanionBuilder,
          (ReportingPeriodsTableData, $$ReportingPeriodsTableTableReferences),
          ReportingPeriodsTableData,
          PrefetchHooks Function({bool churchId, bool vitalsModulesTableRefs})
        > {
  $$ReportingPeriodsTableTableTableManager(
    _$AppDatabase db,
    $ReportingPeriodsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportingPeriodsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ReportingPeriodsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReportingPeriodsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> churchId = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> quarter = const Value.absent(),
                Value<bool> isSubmitted = const Value.absent(),
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ReportingPeriodsTableCompanion(
                id: id,
                churchId: churchId,
                year: year,
                quarter: quarter,
                isSubmitted: isSubmitted,
                submittedAt: submittedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String churchId,
                required int year,
                required int quarter,
                Value<bool> isSubmitted = const Value.absent(),
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ReportingPeriodsTableCompanion.insert(
                id: id,
                churchId: churchId,
                year: year,
                quarter: quarter,
                isSubmitted: isSubmitted,
                submittedAt: submittedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReportingPeriodsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({churchId = false, vitalsModulesTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (vitalsModulesTableRefs) db.vitalsModulesTable,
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
                        if (churchId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.churchId,
                                    referencedTable:
                                        $$ReportingPeriodsTableTableReferences
                                            ._churchIdTable(db),
                                    referencedColumn:
                                        $$ReportingPeriodsTableTableReferences
                                            ._churchIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (vitalsModulesTableRefs)
                        await $_getPrefetchedData<
                          ReportingPeriodsTableData,
                          $ReportingPeriodsTableTable,
                          VitalsModulesTableData
                        >(
                          currentTable: table,
                          referencedTable:
                              $$ReportingPeriodsTableTableReferences
                                  ._vitalsModulesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ReportingPeriodsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).vitalsModulesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.reportingPeriodId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ReportingPeriodsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportingPeriodsTableTable,
      ReportingPeriodsTableData,
      $$ReportingPeriodsTableTableFilterComposer,
      $$ReportingPeriodsTableTableOrderingComposer,
      $$ReportingPeriodsTableTableAnnotationComposer,
      $$ReportingPeriodsTableTableCreateCompanionBuilder,
      $$ReportingPeriodsTableTableUpdateCompanionBuilder,
      (ReportingPeriodsTableData, $$ReportingPeriodsTableTableReferences),
      ReportingPeriodsTableData,
      PrefetchHooks Function({bool churchId, bool vitalsModulesTableRefs})
    >;
typedef $$VitalsModulesTableTableCreateCompanionBuilder =
    VitalsModulesTableCompanion Function({
      Value<int> id,
      required int reportingPeriodId,
      required String moduleKey,
      required String payloadJson,
      Value<bool> isSynced,
      Value<DateTime> updatedAt,
    });
typedef $$VitalsModulesTableTableUpdateCompanionBuilder =
    VitalsModulesTableCompanion Function({
      Value<int> id,
      Value<int> reportingPeriodId,
      Value<String> moduleKey,
      Value<String> payloadJson,
      Value<bool> isSynced,
      Value<DateTime> updatedAt,
    });

final class $$VitalsModulesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VitalsModulesTableTable,
          VitalsModulesTableData
        > {
  $$VitalsModulesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ReportingPeriodsTableTable _reportingPeriodIdTable(
    _$AppDatabase db,
  ) => db.reportingPeriodsTable.createAlias(
    $_aliasNameGenerator(
      db.vitalsModulesTable.reportingPeriodId,
      db.reportingPeriodsTable.id,
    ),
  );

  $$ReportingPeriodsTableTableProcessedTableManager get reportingPeriodId {
    final $_column = $_itemColumn<int>('reporting_period_id')!;

    final manager = $$ReportingPeriodsTableTableTableManager(
      $_db,
      $_db.reportingPeriodsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reportingPeriodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VitalsModulesTableTableFilterComposer
    extends Composer<_$AppDatabase, $VitalsModulesTableTable> {
  $$VitalsModulesTableTableFilterComposer({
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

  ColumnFilters<String> get moduleKey => $composableBuilder(
    column: $table.moduleKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ReportingPeriodsTableTableFilterComposer get reportingPeriodId {
    final $$ReportingPeriodsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.reportingPeriodId,
          referencedTable: $db.reportingPeriodsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReportingPeriodsTableTableFilterComposer(
                $db: $db,
                $table: $db.reportingPeriodsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$VitalsModulesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VitalsModulesTableTable> {
  $$VitalsModulesTableTableOrderingComposer({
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

  ColumnOrderings<String> get moduleKey => $composableBuilder(
    column: $table.moduleKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ReportingPeriodsTableTableOrderingComposer get reportingPeriodId {
    final $$ReportingPeriodsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.reportingPeriodId,
          referencedTable: $db.reportingPeriodsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReportingPeriodsTableTableOrderingComposer(
                $db: $db,
                $table: $db.reportingPeriodsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$VitalsModulesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VitalsModulesTableTable> {
  $$VitalsModulesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get moduleKey =>
      $composableBuilder(column: $table.moduleKey, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ReportingPeriodsTableTableAnnotationComposer get reportingPeriodId {
    final $$ReportingPeriodsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.reportingPeriodId,
          referencedTable: $db.reportingPeriodsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReportingPeriodsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.reportingPeriodsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$VitalsModulesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VitalsModulesTableTable,
          VitalsModulesTableData,
          $$VitalsModulesTableTableFilterComposer,
          $$VitalsModulesTableTableOrderingComposer,
          $$VitalsModulesTableTableAnnotationComposer,
          $$VitalsModulesTableTableCreateCompanionBuilder,
          $$VitalsModulesTableTableUpdateCompanionBuilder,
          (VitalsModulesTableData, $$VitalsModulesTableTableReferences),
          VitalsModulesTableData,
          PrefetchHooks Function({bool reportingPeriodId})
        > {
  $$VitalsModulesTableTableTableManager(
    _$AppDatabase db,
    $VitalsModulesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VitalsModulesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VitalsModulesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VitalsModulesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> reportingPeriodId = const Value.absent(),
                Value<String> moduleKey = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VitalsModulesTableCompanion(
                id: id,
                reportingPeriodId: reportingPeriodId,
                moduleKey: moduleKey,
                payloadJson: payloadJson,
                isSynced: isSynced,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int reportingPeriodId,
                required String moduleKey,
                required String payloadJson,
                Value<bool> isSynced = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VitalsModulesTableCompanion.insert(
                id: id,
                reportingPeriodId: reportingPeriodId,
                moduleKey: moduleKey,
                payloadJson: payloadJson,
                isSynced: isSynced,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VitalsModulesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reportingPeriodId = false}) {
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
                    if (reportingPeriodId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.reportingPeriodId,
                                referencedTable:
                                    $$VitalsModulesTableTableReferences
                                        ._reportingPeriodIdTable(db),
                                referencedColumn:
                                    $$VitalsModulesTableTableReferences
                                        ._reportingPeriodIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$VitalsModulesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VitalsModulesTableTable,
      VitalsModulesTableData,
      $$VitalsModulesTableTableFilterComposer,
      $$VitalsModulesTableTableOrderingComposer,
      $$VitalsModulesTableTableAnnotationComposer,
      $$VitalsModulesTableTableCreateCompanionBuilder,
      $$VitalsModulesTableTableUpdateCompanionBuilder,
      (VitalsModulesTableData, $$VitalsModulesTableTableReferences),
      VitalsModulesTableData,
      PrefetchHooks Function({bool reportingPeriodId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ChurchesTableTableTableManager get churchesTable =>
      $$ChurchesTableTableTableManager(_db, _db.churchesTable);
  $$ReportingPeriodsTableTableTableManager get reportingPeriodsTable =>
      $$ReportingPeriodsTableTableTableManager(_db, _db.reportingPeriodsTable);
  $$VitalsModulesTableTableTableManager get vitalsModulesTable =>
      $$VitalsModulesTableTableTableManager(_db, _db.vitalsModulesTable);
}
