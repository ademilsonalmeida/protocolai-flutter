// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PreferencesTable extends Preferences
    with TableInfo<$PreferencesTable, Preference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<Preference> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Preference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Preference(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $PreferencesTable createAlias(String alias) {
    return $PreferencesTable(attachedDatabase, alias);
  }
}

class Preference extends DataClass implements Insertable<Preference> {
  final String key;
  final String value;
  const Preference({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  PreferencesCompanion toCompanion(bool nullToAbsent) {
    return PreferencesCompanion(key: Value(key), value: Value(value));
  }

  factory Preference.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Preference(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Preference copyWith({String? key, String? value}) =>
      Preference(key: key ?? this.key, value: value ?? this.value);
  Preference copyWithCompanion(PreferencesCompanion data) {
    return Preference(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Preference(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Preference &&
          other.key == this.key &&
          other.value == this.value);
}

class PreferencesCompanion extends UpdateCompanion<Preference> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const PreferencesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PreferencesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<Preference> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PreferencesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return PreferencesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PreferencesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedComplaintsTable extends CachedComplaints
    with TableInfo<$CachedComplaintsTable, CachedComplaint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedComplaintsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registeredAtMeta = const VerificationMeta(
    'registeredAt',
  );
  @override
  late final GeneratedColumn<DateTime> registeredAt = GeneratedColumn<DateTime>(
    'registered_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    status,
    registeredAt,
    summary,
    detail,
    savedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_complaints';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedComplaint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('registered_at')) {
      context.handle(
        _registeredAtMeta,
        registeredAt.isAcceptableOrUnknown(
          data['registered_at']!,
          _registeredAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registeredAtMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedComplaint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedComplaint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      registeredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}registered_at'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      ),
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $CachedComplaintsTable createAlias(String alias) {
    return $CachedComplaintsTable(attachedDatabase, alias);
  }
}

class CachedComplaint extends DataClass implements Insertable<CachedComplaint> {
  final String id;
  final String status;
  final DateTime registeredAt;
  final String summary;
  final String? detail;

  /// Quando a cópia foi gravada, para uma listagem lenta não desfazer uma
  /// gravação mais nova.
  final DateTime savedAt;
  const CachedComplaint({
    required this.id,
    required this.status,
    required this.registeredAt,
    required this.summary,
    this.detail,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['status'] = Variable<String>(status);
    map['registered_at'] = Variable<DateTime>(registeredAt);
    map['summary'] = Variable<String>(summary);
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  CachedComplaintsCompanion toCompanion(bool nullToAbsent) {
    return CachedComplaintsCompanion(
      id: Value(id),
      status: Value(status),
      registeredAt: Value(registeredAt),
      summary: Value(summary),
      detail: detail == null && nullToAbsent
          ? const Value.absent()
          : Value(detail),
      savedAt: Value(savedAt),
    );
  }

  factory CachedComplaint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedComplaint(
      id: serializer.fromJson<String>(json['id']),
      status: serializer.fromJson<String>(json['status']),
      registeredAt: serializer.fromJson<DateTime>(json['registeredAt']),
      summary: serializer.fromJson<String>(json['summary']),
      detail: serializer.fromJson<String?>(json['detail']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'status': serializer.toJson<String>(status),
      'registeredAt': serializer.toJson<DateTime>(registeredAt),
      'summary': serializer.toJson<String>(summary),
      'detail': serializer.toJson<String?>(detail),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  CachedComplaint copyWith({
    String? id,
    String? status,
    DateTime? registeredAt,
    String? summary,
    Value<String?> detail = const Value.absent(),
    DateTime? savedAt,
  }) => CachedComplaint(
    id: id ?? this.id,
    status: status ?? this.status,
    registeredAt: registeredAt ?? this.registeredAt,
    summary: summary ?? this.summary,
    detail: detail.present ? detail.value : this.detail,
    savedAt: savedAt ?? this.savedAt,
  );
  CachedComplaint copyWithCompanion(CachedComplaintsCompanion data) {
    return CachedComplaint(
      id: data.id.present ? data.id.value : this.id,
      status: data.status.present ? data.status.value : this.status,
      registeredAt: data.registeredAt.present
          ? data.registeredAt.value
          : this.registeredAt,
      summary: data.summary.present ? data.summary.value : this.summary,
      detail: data.detail.present ? data.detail.value : this.detail,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedComplaint(')
          ..write('id: $id, ')
          ..write('status: $status, ')
          ..write('registeredAt: $registeredAt, ')
          ..write('summary: $summary, ')
          ..write('detail: $detail, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, status, registeredAt, summary, detail, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedComplaint &&
          other.id == this.id &&
          other.status == this.status &&
          other.registeredAt == this.registeredAt &&
          other.summary == this.summary &&
          other.detail == this.detail &&
          other.savedAt == this.savedAt);
}

class CachedComplaintsCompanion extends UpdateCompanion<CachedComplaint> {
  final Value<String> id;
  final Value<String> status;
  final Value<DateTime> registeredAt;
  final Value<String> summary;
  final Value<String?> detail;
  final Value<DateTime> savedAt;
  final Value<int> rowid;
  const CachedComplaintsCompanion({
    this.id = const Value.absent(),
    this.status = const Value.absent(),
    this.registeredAt = const Value.absent(),
    this.summary = const Value.absent(),
    this.detail = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedComplaintsCompanion.insert({
    required String id,
    required String status,
    required DateTime registeredAt,
    required String summary,
    this.detail = const Value.absent(),
    required DateTime savedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       status = Value(status),
       registeredAt = Value(registeredAt),
       summary = Value(summary),
       savedAt = Value(savedAt);
  static Insertable<CachedComplaint> custom({
    Expression<String>? id,
    Expression<String>? status,
    Expression<DateTime>? registeredAt,
    Expression<String>? summary,
    Expression<String>? detail,
    Expression<DateTime>? savedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (status != null) 'status': status,
      if (registeredAt != null) 'registered_at': registeredAt,
      if (summary != null) 'summary': summary,
      if (detail != null) 'detail': detail,
      if (savedAt != null) 'saved_at': savedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedComplaintsCompanion copyWith({
    Value<String>? id,
    Value<String>? status,
    Value<DateTime>? registeredAt,
    Value<String>? summary,
    Value<String?>? detail,
    Value<DateTime>? savedAt,
    Value<int>? rowid,
  }) {
    return CachedComplaintsCompanion(
      id: id ?? this.id,
      status: status ?? this.status,
      registeredAt: registeredAt ?? this.registeredAt,
      summary: summary ?? this.summary,
      detail: detail ?? this.detail,
      savedAt: savedAt ?? this.savedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (registeredAt.present) {
      map['registered_at'] = Variable<DateTime>(registeredAt.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedComplaintsCompanion(')
          ..write('id: $id, ')
          ..write('status: $status, ')
          ..write('registeredAt: $registeredAt, ')
          ..write('summary: $summary, ')
          ..write('detail: $detail, ')
          ..write('savedAt: $savedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedDeadlinesTable extends CachedDeadlines
    with TableInfo<$CachedDeadlinesTable, CachedDeadline> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedDeadlinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [position, body];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_deadlines';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedDeadline> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {position};
  @override
  CachedDeadline map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedDeadline(
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
    );
  }

  @override
  $CachedDeadlinesTable createAlias(String alias) {
    return $CachedDeadlinesTable(attachedDatabase, alias);
  }
}

class CachedDeadline extends DataClass implements Insertable<CachedDeadline> {
  final int position;
  final String body;
  const CachedDeadline({required this.position, required this.body});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['position'] = Variable<int>(position);
    map['body'] = Variable<String>(body);
    return map;
  }

  CachedDeadlinesCompanion toCompanion(bool nullToAbsent) {
    return CachedDeadlinesCompanion(
      position: Value(position),
      body: Value(body),
    );
  }

  factory CachedDeadline.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedDeadline(
      position: serializer.fromJson<int>(json['position']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'position': serializer.toJson<int>(position),
      'body': serializer.toJson<String>(body),
    };
  }

  CachedDeadline copyWith({int? position, String? body}) => CachedDeadline(
    position: position ?? this.position,
    body: body ?? this.body,
  );
  CachedDeadline copyWithCompanion(CachedDeadlinesCompanion data) {
    return CachedDeadline(
      position: data.position.present ? data.position.value : this.position,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedDeadline(')
          ..write('position: $position, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(position, body);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedDeadline &&
          other.position == this.position &&
          other.body == this.body);
}

class CachedDeadlinesCompanion extends UpdateCompanion<CachedDeadline> {
  final Value<int> position;
  final Value<String> body;
  const CachedDeadlinesCompanion({
    this.position = const Value.absent(),
    this.body = const Value.absent(),
  });
  CachedDeadlinesCompanion.insert({
    this.position = const Value.absent(),
    required String body,
  }) : body = Value(body);
  static Insertable<CachedDeadline> custom({
    Expression<int>? position,
    Expression<String>? body,
  }) {
    return RawValuesInsertable({
      if (position != null) 'position': position,
      if (body != null) 'body': body,
    });
  }

  CachedDeadlinesCompanion copyWith({
    Value<int>? position,
    Value<String>? body,
  }) {
    return CachedDeadlinesCompanion(
      position: position ?? this.position,
      body: body ?? this.body,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedDeadlinesCompanion(')
          ..write('position: $position, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }
}

class $OutboxItemsTable extends OutboxItems
    with TableInfo<$OutboxItemsTable, OutboxItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _complaintIdMeta = const VerificationMeta(
    'complaintId',
  );
  @override
  late final GeneratedColumn<String> complaintId = GeneratedColumn<String>(
    'complaint_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<OutboxKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<OutboxKind>($OutboxItemsTable.$converterkind);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rejectionMeta = const VerificationMeta(
    'rejection',
  );
  @override
  late final GeneratedColumn<String> rejection = GeneratedColumn<String>(
    'rejection',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sequence,
    id,
    complaintId,
    kind,
    body,
    rejection,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('complaint_id')) {
      context.handle(
        _complaintIdMeta,
        complaintId.isAcceptableOrUnknown(
          data['complaint_id']!,
          _complaintIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_complaintIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('rejection')) {
      context.handle(
        _rejectionMeta,
        rejection.isAcceptableOrUnknown(data['rejection']!, _rejectionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sequence};
  @override
  OutboxItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxItem(
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      complaintId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complaint_id'],
      )!,
      kind: $OutboxItemsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      rejection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rejection'],
      ),
    );
  }

  @override
  $OutboxItemsTable createAlias(String alias) {
    return $OutboxItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<OutboxKind, String, String> $converterkind =
      const EnumNameConverter<OutboxKind>(OutboxKind.values);
}

class OutboxItem extends DataClass implements Insertable<OutboxItem> {
  final int sequence;
  final String id;
  final String complaintId;
  final OutboxKind kind;
  final String body;
  final String? rejection;
  const OutboxItem({
    required this.sequence,
    required this.id,
    required this.complaintId,
    required this.kind,
    required this.body,
    this.rejection,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sequence'] = Variable<int>(sequence);
    map['id'] = Variable<String>(id);
    map['complaint_id'] = Variable<String>(complaintId);
    {
      map['kind'] = Variable<String>(
        $OutboxItemsTable.$converterkind.toSql(kind),
      );
    }
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || rejection != null) {
      map['rejection'] = Variable<String>(rejection);
    }
    return map;
  }

  OutboxItemsCompanion toCompanion(bool nullToAbsent) {
    return OutboxItemsCompanion(
      sequence: Value(sequence),
      id: Value(id),
      complaintId: Value(complaintId),
      kind: Value(kind),
      body: Value(body),
      rejection: rejection == null && nullToAbsent
          ? const Value.absent()
          : Value(rejection),
    );
  }

  factory OutboxItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxItem(
      sequence: serializer.fromJson<int>(json['sequence']),
      id: serializer.fromJson<String>(json['id']),
      complaintId: serializer.fromJson<String>(json['complaintId']),
      kind: $OutboxItemsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      body: serializer.fromJson<String>(json['body']),
      rejection: serializer.fromJson<String?>(json['rejection']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sequence': serializer.toJson<int>(sequence),
      'id': serializer.toJson<String>(id),
      'complaintId': serializer.toJson<String>(complaintId),
      'kind': serializer.toJson<String>(
        $OutboxItemsTable.$converterkind.toJson(kind),
      ),
      'body': serializer.toJson<String>(body),
      'rejection': serializer.toJson<String?>(rejection),
    };
  }

  OutboxItem copyWith({
    int? sequence,
    String? id,
    String? complaintId,
    OutboxKind? kind,
    String? body,
    Value<String?> rejection = const Value.absent(),
  }) => OutboxItem(
    sequence: sequence ?? this.sequence,
    id: id ?? this.id,
    complaintId: complaintId ?? this.complaintId,
    kind: kind ?? this.kind,
    body: body ?? this.body,
    rejection: rejection.present ? rejection.value : this.rejection,
  );
  OutboxItem copyWithCompanion(OutboxItemsCompanion data) {
    return OutboxItem(
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      id: data.id.present ? data.id.value : this.id,
      complaintId: data.complaintId.present
          ? data.complaintId.value
          : this.complaintId,
      kind: data.kind.present ? data.kind.value : this.kind,
      body: data.body.present ? data.body.value : this.body,
      rejection: data.rejection.present ? data.rejection.value : this.rejection,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxItem(')
          ..write('sequence: $sequence, ')
          ..write('id: $id, ')
          ..write('complaintId: $complaintId, ')
          ..write('kind: $kind, ')
          ..write('body: $body, ')
          ..write('rejection: $rejection')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(sequence, id, complaintId, kind, body, rejection);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxItem &&
          other.sequence == this.sequence &&
          other.id == this.id &&
          other.complaintId == this.complaintId &&
          other.kind == this.kind &&
          other.body == this.body &&
          other.rejection == this.rejection);
}

class OutboxItemsCompanion extends UpdateCompanion<OutboxItem> {
  final Value<int> sequence;
  final Value<String> id;
  final Value<String> complaintId;
  final Value<OutboxKind> kind;
  final Value<String> body;
  final Value<String?> rejection;
  const OutboxItemsCompanion({
    this.sequence = const Value.absent(),
    this.id = const Value.absent(),
    this.complaintId = const Value.absent(),
    this.kind = const Value.absent(),
    this.body = const Value.absent(),
    this.rejection = const Value.absent(),
  });
  OutboxItemsCompanion.insert({
    this.sequence = const Value.absent(),
    required String id,
    required String complaintId,
    required OutboxKind kind,
    required String body,
    this.rejection = const Value.absent(),
  }) : id = Value(id),
       complaintId = Value(complaintId),
       kind = Value(kind),
       body = Value(body);
  static Insertable<OutboxItem> custom({
    Expression<int>? sequence,
    Expression<String>? id,
    Expression<String>? complaintId,
    Expression<String>? kind,
    Expression<String>? body,
    Expression<String>? rejection,
  }) {
    return RawValuesInsertable({
      if (sequence != null) 'sequence': sequence,
      if (id != null) 'id': id,
      if (complaintId != null) 'complaint_id': complaintId,
      if (kind != null) 'kind': kind,
      if (body != null) 'body': body,
      if (rejection != null) 'rejection': rejection,
    });
  }

  OutboxItemsCompanion copyWith({
    Value<int>? sequence,
    Value<String>? id,
    Value<String>? complaintId,
    Value<OutboxKind>? kind,
    Value<String>? body,
    Value<String?>? rejection,
  }) {
    return OutboxItemsCompanion(
      sequence: sequence ?? this.sequence,
      id: id ?? this.id,
      complaintId: complaintId ?? this.complaintId,
      kind: kind ?? this.kind,
      body: body ?? this.body,
      rejection: rejection ?? this.rejection,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (complaintId.present) {
      map['complaint_id'] = Variable<String>(complaintId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $OutboxItemsTable.$converterkind.toSql(kind.value),
      );
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (rejection.present) {
      map['rejection'] = Variable<String>(rejection.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxItemsCompanion(')
          ..write('sequence: $sequence, ')
          ..write('id: $id, ')
          ..write('complaintId: $complaintId, ')
          ..write('kind: $kind, ')
          ..write('body: $body, ')
          ..write('rejection: $rejection')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PreferencesTable preferences = $PreferencesTable(this);
  late final $CachedComplaintsTable cachedComplaints = $CachedComplaintsTable(
    this,
  );
  late final $CachedDeadlinesTable cachedDeadlines = $CachedDeadlinesTable(
    this,
  );
  late final $OutboxItemsTable outboxItems = $OutboxItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    preferences,
    cachedComplaints,
    cachedDeadlines,
    outboxItems,
  ];
}

typedef $$PreferencesTableCreateCompanionBuilder =
    PreferencesCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$PreferencesTableUpdateCompanionBuilder =
    PreferencesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$PreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $PreferencesTable> {
  $$PreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $PreferencesTable> {
  $$PreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PreferencesTable> {
  $$PreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$PreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PreferencesTable,
          Preference,
          $$PreferencesTableFilterComposer,
          $$PreferencesTableOrderingComposer,
          $$PreferencesTableAnnotationComposer,
          $$PreferencesTableCreateCompanionBuilder,
          $$PreferencesTableUpdateCompanionBuilder,
          (
            Preference,
            BaseReferences<_$AppDatabase, $PreferencesTable, Preference>,
          ),
          Preference,
          PrefetchHooks Function()
        > {
  $$PreferencesTableTableManager(_$AppDatabase db, $PreferencesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => PreferencesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => PreferencesCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PreferencesTable, Preference>(table),
                  BaseReferences<_$AppDatabase, $PreferencesTable, Preference>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PreferencesTable,
      Preference,
      $$PreferencesTableFilterComposer,
      $$PreferencesTableOrderingComposer,
      $$PreferencesTableAnnotationComposer,
      $$PreferencesTableCreateCompanionBuilder,
      $$PreferencesTableUpdateCompanionBuilder,
      (
        Preference,
        BaseReferences<_$AppDatabase, $PreferencesTable, Preference>,
      ),
      Preference,
      PrefetchHooks Function()
    >;
typedef $$CachedComplaintsTableCreateCompanionBuilder =
    CachedComplaintsCompanion Function({
      required String id,
      required String status,
      required DateTime registeredAt,
      required String summary,
      Value<String?> detail,
      required DateTime savedAt,
      Value<int> rowid,
    });
typedef $$CachedComplaintsTableUpdateCompanionBuilder =
    CachedComplaintsCompanion Function({
      Value<String> id,
      Value<String> status,
      Value<DateTime> registeredAt,
      Value<String> summary,
      Value<String?> detail,
      Value<DateTime> savedAt,
      Value<int> rowid,
    });

class $$CachedComplaintsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedComplaintsTable> {
  $$CachedComplaintsTableFilterComposer({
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

  ColumnFilters<DateTime> get registeredAt => $composableBuilder(
    column: $table.registeredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedComplaintsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedComplaintsTable> {
  $$CachedComplaintsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get registeredAt => $composableBuilder(
    column: $table.registeredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedComplaintsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedComplaintsTable> {
  $$CachedComplaintsTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get registeredAt => $composableBuilder(
    column: $table.registeredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$CachedComplaintsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedComplaintsTable,
          CachedComplaint,
          $$CachedComplaintsTableFilterComposer,
          $$CachedComplaintsTableOrderingComposer,
          $$CachedComplaintsTableAnnotationComposer,
          $$CachedComplaintsTableCreateCompanionBuilder,
          $$CachedComplaintsTableUpdateCompanionBuilder,
          (
            CachedComplaint,
            BaseReferences<
              _$AppDatabase,
              $CachedComplaintsTable,
              CachedComplaint
            >,
          ),
          CachedComplaint,
          PrefetchHooks Function()
        > {
  $$CachedComplaintsTableTableManager(
    _$AppDatabase db,
    $CachedComplaintsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedComplaintsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedComplaintsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedComplaintsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> registeredAt = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedComplaintsCompanion(
                id: id,
                status: status,
                registeredAt: registeredAt,
                summary: summary,
                detail: detail,
                savedAt: savedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String status,
                required DateTime registeredAt,
                required String summary,
                Value<String?> detail = const Value.absent(),
                required DateTime savedAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedComplaintsCompanion.insert(
                id: id,
                status: status,
                registeredAt: registeredAt,
                summary: summary,
                detail: detail,
                savedAt: savedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedComplaintsTable, CachedComplaint>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedComplaintsTable,
                    CachedComplaint
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedComplaintsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedComplaintsTable,
      CachedComplaint,
      $$CachedComplaintsTableFilterComposer,
      $$CachedComplaintsTableOrderingComposer,
      $$CachedComplaintsTableAnnotationComposer,
      $$CachedComplaintsTableCreateCompanionBuilder,
      $$CachedComplaintsTableUpdateCompanionBuilder,
      (
        CachedComplaint,
        BaseReferences<_$AppDatabase, $CachedComplaintsTable, CachedComplaint>,
      ),
      CachedComplaint,
      PrefetchHooks Function()
    >;
typedef $$CachedDeadlinesTableCreateCompanionBuilder =
    CachedDeadlinesCompanion Function({
      Value<int> position,
      required String body,
    });
typedef $$CachedDeadlinesTableUpdateCompanionBuilder =
    CachedDeadlinesCompanion Function({
      Value<int> position,
      Value<String> body,
    });

class $$CachedDeadlinesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedDeadlinesTable> {
  $$CachedDeadlinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedDeadlinesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedDeadlinesTable> {
  $$CachedDeadlinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedDeadlinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedDeadlinesTable> {
  $$CachedDeadlinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);
}

class $$CachedDeadlinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedDeadlinesTable,
          CachedDeadline,
          $$CachedDeadlinesTableFilterComposer,
          $$CachedDeadlinesTableOrderingComposer,
          $$CachedDeadlinesTableAnnotationComposer,
          $$CachedDeadlinesTableCreateCompanionBuilder,
          $$CachedDeadlinesTableUpdateCompanionBuilder,
          (
            CachedDeadline,
            BaseReferences<
              _$AppDatabase,
              $CachedDeadlinesTable,
              CachedDeadline
            >,
          ),
          CachedDeadline,
          PrefetchHooks Function()
        > {
  $$CachedDeadlinesTableTableManager(
    _$AppDatabase db,
    $CachedDeadlinesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedDeadlinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedDeadlinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedDeadlinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> position = const Value.absent(),
            Value<String> body = const Value.absent(),
          }) => CachedDeadlinesCompanion(position: position, body: body),
          createCompanionCallback: ({
            Value<int> position = const Value.absent(),
            required String body,
          }) => CachedDeadlinesCompanion.insert(position: position, body: body),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedDeadlinesTable, CachedDeadline>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedDeadlinesTable,
                    CachedDeadline
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedDeadlinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedDeadlinesTable,
      CachedDeadline,
      $$CachedDeadlinesTableFilterComposer,
      $$CachedDeadlinesTableOrderingComposer,
      $$CachedDeadlinesTableAnnotationComposer,
      $$CachedDeadlinesTableCreateCompanionBuilder,
      $$CachedDeadlinesTableUpdateCompanionBuilder,
      (
        CachedDeadline,
        BaseReferences<_$AppDatabase, $CachedDeadlinesTable, CachedDeadline>,
      ),
      CachedDeadline,
      PrefetchHooks Function()
    >;
typedef $$OutboxItemsTableCreateCompanionBuilder =
    OutboxItemsCompanion Function({
      Value<int> sequence,
      required String id,
      required String complaintId,
      required OutboxKind kind,
      required String body,
      Value<String?> rejection,
    });
typedef $$OutboxItemsTableUpdateCompanionBuilder =
    OutboxItemsCompanion Function({
      Value<int> sequence,
      Value<String> id,
      Value<String> complaintId,
      Value<OutboxKind> kind,
      Value<String> body,
      Value<String?> rejection,
    });

class $$OutboxItemsTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxItemsTable> {
  $$OutboxItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get complaintId => $composableBuilder(
    column: $table.complaintId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<OutboxKind, OutboxKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rejection => $composableBuilder(
    column: $table.rejection,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxItemsTable> {
  $$OutboxItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get complaintId => $composableBuilder(
    column: $table.complaintId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rejection => $composableBuilder(
    column: $table.rejection,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxItemsTable> {
  $$OutboxItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get complaintId => $composableBuilder(
    column: $table.complaintId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<OutboxKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get rejection =>
      $composableBuilder(column: $table.rejection, builder: (column) => column);
}

class $$OutboxItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxItemsTable,
          OutboxItem,
          $$OutboxItemsTableFilterComposer,
          $$OutboxItemsTableOrderingComposer,
          $$OutboxItemsTableAnnotationComposer,
          $$OutboxItemsTableCreateCompanionBuilder,
          $$OutboxItemsTableUpdateCompanionBuilder,
          (
            OutboxItem,
            BaseReferences<_$AppDatabase, $OutboxItemsTable, OutboxItem>,
          ),
          OutboxItem,
          PrefetchHooks Function()
        > {
  $$OutboxItemsTableTableManager(_$AppDatabase db, $OutboxItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> complaintId = const Value.absent(),
                Value<OutboxKind> kind = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String?> rejection = const Value.absent(),
              }) => OutboxItemsCompanion(
                sequence: sequence,
                id: id,
                complaintId: complaintId,
                kind: kind,
                body: body,
                rejection: rejection,
              ),
          createCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                required String id,
                required String complaintId,
                required OutboxKind kind,
                required String body,
                Value<String?> rejection = const Value.absent(),
              }) => OutboxItemsCompanion.insert(
                sequence: sequence,
                id: id,
                complaintId: complaintId,
                kind: kind,
                body: body,
                rejection: rejection,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OutboxItemsTable, OutboxItem>(table),
                  BaseReferences<_$AppDatabase, $OutboxItemsTable, OutboxItem>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxItemsTable,
      OutboxItem,
      $$OutboxItemsTableFilterComposer,
      $$OutboxItemsTableOrderingComposer,
      $$OutboxItemsTableAnnotationComposer,
      $$OutboxItemsTableCreateCompanionBuilder,
      $$OutboxItemsTableUpdateCompanionBuilder,
      (
        OutboxItem,
        BaseReferences<_$AppDatabase, $OutboxItemsTable, OutboxItem>,
      ),
      OutboxItem,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PreferencesTableTableManager get preferences =>
      $$PreferencesTableTableManager(_db, _db.preferences);
  $$CachedComplaintsTableTableManager get cachedComplaints =>
      $$CachedComplaintsTableTableManager(_db, _db.cachedComplaints);
  $$CachedDeadlinesTableTableManager get cachedDeadlines =>
      $$CachedDeadlinesTableTableManager(_db, _db.cachedDeadlines);
  $$OutboxItemsTableTableManager get outboxItems =>
      $$OutboxItemsTableTableManager(_db, _db.outboxItems);
}
