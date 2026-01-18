// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_db.dart';

// ignore_for_file: type=lint
class $BoardsTable extends Boards with TableInfo<$BoardsTable, Board> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BoardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _a1Meta = const VerificationMeta('a1');
  @override
  late final GeneratedColumn<int> a1 = GeneratedColumn<int>(
    'a1',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _dMeta = const VerificationMeta('d');
  @override
  late final GeneratedColumn<int> d = GeneratedColumn<int>(
    'd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _nMeta = const VerificationMeta('n');
  @override
  late final GeneratedColumn<int> n = GeneratedColumn<int>(
    'n',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(250),
  );
  static const VerificationMeta _baseCentsMeta = const VerificationMeta(
    'baseCents',
  );
  @override
  late final GeneratedColumn<int> baseCents = GeneratedColumn<int>(
    'base_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('BRL'),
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
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    a1,
    d,
    n,
    baseCents,
    currency,
    createdAt,
    updatedAt,
    archivedAt,
    dirty,
    version,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'boards';
  @override
  VerificationContext validateIntegrity(
    Insertable<Board> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('a1')) {
      context.handle(_a1Meta, a1.isAcceptableOrUnknown(data['a1']!, _a1Meta));
    }
    if (data.containsKey('d')) {
      context.handle(_dMeta, d.isAcceptableOrUnknown(data['d']!, _dMeta));
    }
    if (data.containsKey('n')) {
      context.handle(_nMeta, n.isAcceptableOrUnknown(data['n']!, _nMeta));
    }
    if (data.containsKey('base_cents')) {
      context.handle(
        _baseCentsMeta,
        baseCents.isAcceptableOrUnknown(data['base_cents']!, _baseCentsMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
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
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Board map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Board(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      a1: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}a1'],
      )!,
      d: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}d'],
      )!,
      n: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}n'],
      )!,
      baseCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_cents'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
    );
  }

  @override
  $BoardsTable createAlias(String alias) {
    return $BoardsTable(attachedDatabase, alias);
  }
}

class Board extends DataClass implements Insertable<Board> {
  final String id;
  final String title;
  final int a1;
  final int d;
  final int n;
  final int baseCents;
  final String currency;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? archivedAt;
  final bool dirty;
  final int version;
  const Board({
    required this.id,
    required this.title,
    required this.a1,
    required this.d,
    required this.n,
    required this.baseCents,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
    this.archivedAt,
    required this.dirty,
    required this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['a1'] = Variable<int>(a1);
    map['d'] = Variable<int>(d);
    map['n'] = Variable<int>(n);
    map['base_cents'] = Variable<int>(baseCents);
    map['currency'] = Variable<String>(currency);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['version'] = Variable<int>(version);
    return map;
  }

  BoardsCompanion toCompanion(bool nullToAbsent) {
    return BoardsCompanion(
      id: Value(id),
      title: Value(title),
      a1: Value(a1),
      d: Value(d),
      n: Value(n),
      baseCents: Value(baseCents),
      currency: Value(currency),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      dirty: Value(dirty),
      version: Value(version),
    );
  }

  factory Board.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Board(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      a1: serializer.fromJson<int>(json['a1']),
      d: serializer.fromJson<int>(json['d']),
      n: serializer.fromJson<int>(json['n']),
      baseCents: serializer.fromJson<int>(json['baseCents']),
      currency: serializer.fromJson<String>(json['currency']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      version: serializer.fromJson<int>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'a1': serializer.toJson<int>(a1),
      'd': serializer.toJson<int>(d),
      'n': serializer.toJson<int>(n),
      'baseCents': serializer.toJson<int>(baseCents),
      'currency': serializer.toJson<String>(currency),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'dirty': serializer.toJson<bool>(dirty),
      'version': serializer.toJson<int>(version),
    };
  }

  Board copyWith({
    String? id,
    String? title,
    int? a1,
    int? d,
    int? n,
    int? baseCents,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> archivedAt = const Value.absent(),
    bool? dirty,
    int? version,
  }) => Board(
    id: id ?? this.id,
    title: title ?? this.title,
    a1: a1 ?? this.a1,
    d: d ?? this.d,
    n: n ?? this.n,
    baseCents: baseCents ?? this.baseCents,
    currency: currency ?? this.currency,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    dirty: dirty ?? this.dirty,
    version: version ?? this.version,
  );
  Board copyWithCompanion(BoardsCompanion data) {
    return Board(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      a1: data.a1.present ? data.a1.value : this.a1,
      d: data.d.present ? data.d.value : this.d,
      n: data.n.present ? data.n.value : this.n,
      baseCents: data.baseCents.present ? data.baseCents.value : this.baseCents,
      currency: data.currency.present ? data.currency.value : this.currency,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Board(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('a1: $a1, ')
          ..write('d: $d, ')
          ..write('n: $n, ')
          ..write('baseCents: $baseCents, ')
          ..write('currency: $currency, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('dirty: $dirty, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    a1,
    d,
    n,
    baseCents,
    currency,
    createdAt,
    updatedAt,
    archivedAt,
    dirty,
    version,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Board &&
          other.id == this.id &&
          other.title == this.title &&
          other.a1 == this.a1 &&
          other.d == this.d &&
          other.n == this.n &&
          other.baseCents == this.baseCents &&
          other.currency == this.currency &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.archivedAt == this.archivedAt &&
          other.dirty == this.dirty &&
          other.version == this.version);
}

class BoardsCompanion extends UpdateCompanion<Board> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> a1;
  final Value<int> d;
  final Value<int> n;
  final Value<int> baseCents;
  final Value<String> currency;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> archivedAt;
  final Value<bool> dirty;
  final Value<int> version;
  final Value<int> rowid;
  const BoardsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.a1 = const Value.absent(),
    this.d = const Value.absent(),
    this.n = const Value.absent(),
    this.baseCents = const Value.absent(),
    this.currency = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.dirty = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BoardsCompanion.insert({
    required String id,
    required String title,
    this.a1 = const Value.absent(),
    this.d = const Value.absent(),
    this.n = const Value.absent(),
    this.baseCents = const Value.absent(),
    this.currency = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.archivedAt = const Value.absent(),
    this.dirty = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Board> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? a1,
    Expression<int>? d,
    Expression<int>? n,
    Expression<int>? baseCents,
    Expression<String>? currency,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? archivedAt,
    Expression<bool>? dirty,
    Expression<int>? version,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (a1 != null) 'a1': a1,
      if (d != null) 'd': d,
      if (n != null) 'n': n,
      if (baseCents != null) 'base_cents': baseCents,
      if (currency != null) 'currency': currency,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (dirty != null) 'dirty': dirty,
      if (version != null) 'version': version,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BoardsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? a1,
    Value<int>? d,
    Value<int>? n,
    Value<int>? baseCents,
    Value<String>? currency,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? archivedAt,
    Value<bool>? dirty,
    Value<int>? version,
    Value<int>? rowid,
  }) {
    return BoardsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      a1: a1 ?? this.a1,
      d: d ?? this.d,
      n: n ?? this.n,
      baseCents: baseCents ?? this.baseCents,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      archivedAt: archivedAt ?? this.archivedAt,
      dirty: dirty ?? this.dirty,
      version: version ?? this.version,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (a1.present) {
      map['a1'] = Variable<int>(a1.value);
    }
    if (d.present) {
      map['d'] = Variable<int>(d.value);
    }
    if (n.present) {
      map['n'] = Variable<int>(n.value);
    }
    if (baseCents.present) {
      map['base_cents'] = Variable<int>(baseCents.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BoardsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('a1: $a1, ')
          ..write('d: $d, ')
          ..write('n: $n, ')
          ..write('baseCents: $baseCents, ')
          ..write('currency: $currency, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('dirty: $dirty, ')
          ..write('version: $version, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TermMarksTable extends TermMarks
    with TableInfo<$TermMarksTable, TermMark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TermMarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boardIdMeta = const VerificationMeta(
    'boardId',
  );
  @override
  late final GeneratedColumn<String> boardId = GeneratedColumn<String>(
    'board_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _termIndexMeta = const VerificationMeta(
    'termIndex',
  );
  @override
  late final GeneratedColumn<int> termIndex = GeneratedColumn<int>(
    'term_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _markedByUserIdMeta = const VerificationMeta(
    'markedByUserId',
  );
  @override
  late final GeneratedColumn<String> markedByUserId = GeneratedColumn<String>(
    'marked_by_user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _markedAtMeta = const VerificationMeta(
    'markedAt',
  );
  @override
  late final GeneratedColumn<DateTime> markedAt = GeneratedColumn<DateTime>(
    'marked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _undoneAtMeta = const VerificationMeta(
    'undoneAt',
  );
  @override
  late final GeneratedColumn<DateTime> undoneAt = GeneratedColumn<DateTime>(
    'undone_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _undoReasonMeta = const VerificationMeta(
    'undoReason',
  );
  @override
  late final GeneratedColumn<String> undoReason = GeneratedColumn<String>(
    'undo_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _undoByUserIdMeta = const VerificationMeta(
    'undoByUserId',
  );
  @override
  late final GeneratedColumn<String> undoByUserId = GeneratedColumn<String>(
    'undo_by_user_id',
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
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncErrorMeta = const VerificationMeta(
    'syncError',
  );
  @override
  late final GeneratedColumn<String> syncError = GeneratedColumn<String>(
    'sync_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    boardId,
    termIndex,
    markedByUserId,
    markedAt,
    amountCents,
    undoneAt,
    undoReason,
    undoByUserId,
    createdAt,
    updatedAt,
    dirty,
    syncError,
    version,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'term_marks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TermMark> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('board_id')) {
      context.handle(
        _boardIdMeta,
        boardId.isAcceptableOrUnknown(data['board_id']!, _boardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_boardIdMeta);
    }
    if (data.containsKey('term_index')) {
      context.handle(
        _termIndexMeta,
        termIndex.isAcceptableOrUnknown(data['term_index']!, _termIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_termIndexMeta);
    }
    if (data.containsKey('marked_by_user_id')) {
      context.handle(
        _markedByUserIdMeta,
        markedByUserId.isAcceptableOrUnknown(
          data['marked_by_user_id']!,
          _markedByUserIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_markedByUserIdMeta);
    }
    if (data.containsKey('marked_at')) {
      context.handle(
        _markedAtMeta,
        markedAt.isAcceptableOrUnknown(data['marked_at']!, _markedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_markedAtMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('undone_at')) {
      context.handle(
        _undoneAtMeta,
        undoneAt.isAcceptableOrUnknown(data['undone_at']!, _undoneAtMeta),
      );
    }
    if (data.containsKey('undo_reason')) {
      context.handle(
        _undoReasonMeta,
        undoReason.isAcceptableOrUnknown(data['undo_reason']!, _undoReasonMeta),
      );
    }
    if (data.containsKey('undo_by_user_id')) {
      context.handle(
        _undoByUserIdMeta,
        undoByUserId.isAcceptableOrUnknown(
          data['undo_by_user_id']!,
          _undoByUserIdMeta,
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
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('sync_error')) {
      context.handle(
        _syncErrorMeta,
        syncError.isAcceptableOrUnknown(data['sync_error']!, _syncErrorMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TermMark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TermMark(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      boardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}board_id'],
      )!,
      termIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}term_index'],
      )!,
      markedByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}marked_by_user_id'],
      )!,
      markedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}marked_at'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      undoneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}undone_at'],
      ),
      undoReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}undo_reason'],
      ),
      undoByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}undo_by_user_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      syncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_error'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
    );
  }

  @override
  $TermMarksTable createAlias(String alias) {
    return $TermMarksTable(attachedDatabase, alias);
  }
}

class TermMark extends DataClass implements Insertable<TermMark> {
  final String id;
  final String boardId;
  final int termIndex;
  final String markedByUserId;
  final DateTime markedAt;
  final int amountCents;
  final DateTime? undoneAt;
  final String? undoReason;
  final String? undoByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool dirty;
  final String? syncError;
  final int version;
  const TermMark({
    required this.id,
    required this.boardId,
    required this.termIndex,
    required this.markedByUserId,
    required this.markedAt,
    required this.amountCents,
    this.undoneAt,
    this.undoReason,
    this.undoByUserId,
    required this.createdAt,
    required this.updatedAt,
    required this.dirty,
    this.syncError,
    required this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['board_id'] = Variable<String>(boardId);
    map['term_index'] = Variable<int>(termIndex);
    map['marked_by_user_id'] = Variable<String>(markedByUserId);
    map['marked_at'] = Variable<DateTime>(markedAt);
    map['amount_cents'] = Variable<int>(amountCents);
    if (!nullToAbsent || undoneAt != null) {
      map['undone_at'] = Variable<DateTime>(undoneAt);
    }
    if (!nullToAbsent || undoReason != null) {
      map['undo_reason'] = Variable<String>(undoReason);
    }
    if (!nullToAbsent || undoByUserId != null) {
      map['undo_by_user_id'] = Variable<String>(undoByUserId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['dirty'] = Variable<bool>(dirty);
    if (!nullToAbsent || syncError != null) {
      map['sync_error'] = Variable<String>(syncError);
    }
    map['version'] = Variable<int>(version);
    return map;
  }

  TermMarksCompanion toCompanion(bool nullToAbsent) {
    return TermMarksCompanion(
      id: Value(id),
      boardId: Value(boardId),
      termIndex: Value(termIndex),
      markedByUserId: Value(markedByUserId),
      markedAt: Value(markedAt),
      amountCents: Value(amountCents),
      undoneAt: undoneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(undoneAt),
      undoReason: undoReason == null && nullToAbsent
          ? const Value.absent()
          : Value(undoReason),
      undoByUserId: undoByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(undoByUserId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      dirty: Value(dirty),
      syncError: syncError == null && nullToAbsent
          ? const Value.absent()
          : Value(syncError),
      version: Value(version),
    );
  }

  factory TermMark.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TermMark(
      id: serializer.fromJson<String>(json['id']),
      boardId: serializer.fromJson<String>(json['boardId']),
      termIndex: serializer.fromJson<int>(json['termIndex']),
      markedByUserId: serializer.fromJson<String>(json['markedByUserId']),
      markedAt: serializer.fromJson<DateTime>(json['markedAt']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      undoneAt: serializer.fromJson<DateTime?>(json['undoneAt']),
      undoReason: serializer.fromJson<String?>(json['undoReason']),
      undoByUserId: serializer.fromJson<String?>(json['undoByUserId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      syncError: serializer.fromJson<String?>(json['syncError']),
      version: serializer.fromJson<int>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'boardId': serializer.toJson<String>(boardId),
      'termIndex': serializer.toJson<int>(termIndex),
      'markedByUserId': serializer.toJson<String>(markedByUserId),
      'markedAt': serializer.toJson<DateTime>(markedAt),
      'amountCents': serializer.toJson<int>(amountCents),
      'undoneAt': serializer.toJson<DateTime?>(undoneAt),
      'undoReason': serializer.toJson<String?>(undoReason),
      'undoByUserId': serializer.toJson<String?>(undoByUserId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'dirty': serializer.toJson<bool>(dirty),
      'syncError': serializer.toJson<String?>(syncError),
      'version': serializer.toJson<int>(version),
    };
  }

  TermMark copyWith({
    String? id,
    String? boardId,
    int? termIndex,
    String? markedByUserId,
    DateTime? markedAt,
    int? amountCents,
    Value<DateTime?> undoneAt = const Value.absent(),
    Value<String?> undoReason = const Value.absent(),
    Value<String?> undoByUserId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? dirty,
    Value<String?> syncError = const Value.absent(),
    int? version,
  }) => TermMark(
    id: id ?? this.id,
    boardId: boardId ?? this.boardId,
    termIndex: termIndex ?? this.termIndex,
    markedByUserId: markedByUserId ?? this.markedByUserId,
    markedAt: markedAt ?? this.markedAt,
    amountCents: amountCents ?? this.amountCents,
    undoneAt: undoneAt.present ? undoneAt.value : this.undoneAt,
    undoReason: undoReason.present ? undoReason.value : this.undoReason,
    undoByUserId: undoByUserId.present ? undoByUserId.value : this.undoByUserId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    dirty: dirty ?? this.dirty,
    syncError: syncError.present ? syncError.value : this.syncError,
    version: version ?? this.version,
  );
  TermMark copyWithCompanion(TermMarksCompanion data) {
    return TermMark(
      id: data.id.present ? data.id.value : this.id,
      boardId: data.boardId.present ? data.boardId.value : this.boardId,
      termIndex: data.termIndex.present ? data.termIndex.value : this.termIndex,
      markedByUserId: data.markedByUserId.present
          ? data.markedByUserId.value
          : this.markedByUserId,
      markedAt: data.markedAt.present ? data.markedAt.value : this.markedAt,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      undoneAt: data.undoneAt.present ? data.undoneAt.value : this.undoneAt,
      undoReason: data.undoReason.present
          ? data.undoReason.value
          : this.undoReason,
      undoByUserId: data.undoByUserId.present
          ? data.undoByUserId.value
          : this.undoByUserId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      syncError: data.syncError.present ? data.syncError.value : this.syncError,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TermMark(')
          ..write('id: $id, ')
          ..write('boardId: $boardId, ')
          ..write('termIndex: $termIndex, ')
          ..write('markedByUserId: $markedByUserId, ')
          ..write('markedAt: $markedAt, ')
          ..write('amountCents: $amountCents, ')
          ..write('undoneAt: $undoneAt, ')
          ..write('undoReason: $undoReason, ')
          ..write('undoByUserId: $undoByUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('dirty: $dirty, ')
          ..write('syncError: $syncError, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    boardId,
    termIndex,
    markedByUserId,
    markedAt,
    amountCents,
    undoneAt,
    undoReason,
    undoByUserId,
    createdAt,
    updatedAt,
    dirty,
    syncError,
    version,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TermMark &&
          other.id == this.id &&
          other.boardId == this.boardId &&
          other.termIndex == this.termIndex &&
          other.markedByUserId == this.markedByUserId &&
          other.markedAt == this.markedAt &&
          other.amountCents == this.amountCents &&
          other.undoneAt == this.undoneAt &&
          other.undoReason == this.undoReason &&
          other.undoByUserId == this.undoByUserId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.dirty == this.dirty &&
          other.syncError == this.syncError &&
          other.version == this.version);
}

class TermMarksCompanion extends UpdateCompanion<TermMark> {
  final Value<String> id;
  final Value<String> boardId;
  final Value<int> termIndex;
  final Value<String> markedByUserId;
  final Value<DateTime> markedAt;
  final Value<int> amountCents;
  final Value<DateTime?> undoneAt;
  final Value<String?> undoReason;
  final Value<String?> undoByUserId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> dirty;
  final Value<String?> syncError;
  final Value<int> version;
  final Value<int> rowid;
  const TermMarksCompanion({
    this.id = const Value.absent(),
    this.boardId = const Value.absent(),
    this.termIndex = const Value.absent(),
    this.markedByUserId = const Value.absent(),
    this.markedAt = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.undoneAt = const Value.absent(),
    this.undoReason = const Value.absent(),
    this.undoByUserId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.dirty = const Value.absent(),
    this.syncError = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TermMarksCompanion.insert({
    required String id,
    required String boardId,
    required int termIndex,
    required String markedByUserId,
    required DateTime markedAt,
    required int amountCents,
    this.undoneAt = const Value.absent(),
    this.undoReason = const Value.absent(),
    this.undoByUserId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.dirty = const Value.absent(),
    this.syncError = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       boardId = Value(boardId),
       termIndex = Value(termIndex),
       markedByUserId = Value(markedByUserId),
       markedAt = Value(markedAt),
       amountCents = Value(amountCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TermMark> custom({
    Expression<String>? id,
    Expression<String>? boardId,
    Expression<int>? termIndex,
    Expression<String>? markedByUserId,
    Expression<DateTime>? markedAt,
    Expression<int>? amountCents,
    Expression<DateTime>? undoneAt,
    Expression<String>? undoReason,
    Expression<String>? undoByUserId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? dirty,
    Expression<String>? syncError,
    Expression<int>? version,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (boardId != null) 'board_id': boardId,
      if (termIndex != null) 'term_index': termIndex,
      if (markedByUserId != null) 'marked_by_user_id': markedByUserId,
      if (markedAt != null) 'marked_at': markedAt,
      if (amountCents != null) 'amount_cents': amountCents,
      if (undoneAt != null) 'undone_at': undoneAt,
      if (undoReason != null) 'undo_reason': undoReason,
      if (undoByUserId != null) 'undo_by_user_id': undoByUserId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (dirty != null) 'dirty': dirty,
      if (syncError != null) 'sync_error': syncError,
      if (version != null) 'version': version,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TermMarksCompanion copyWith({
    Value<String>? id,
    Value<String>? boardId,
    Value<int>? termIndex,
    Value<String>? markedByUserId,
    Value<DateTime>? markedAt,
    Value<int>? amountCents,
    Value<DateTime?>? undoneAt,
    Value<String?>? undoReason,
    Value<String?>? undoByUserId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? dirty,
    Value<String?>? syncError,
    Value<int>? version,
    Value<int>? rowid,
  }) {
    return TermMarksCompanion(
      id: id ?? this.id,
      boardId: boardId ?? this.boardId,
      termIndex: termIndex ?? this.termIndex,
      markedByUserId: markedByUserId ?? this.markedByUserId,
      markedAt: markedAt ?? this.markedAt,
      amountCents: amountCents ?? this.amountCents,
      undoneAt: undoneAt ?? this.undoneAt,
      undoReason: undoReason ?? this.undoReason,
      undoByUserId: undoByUserId ?? this.undoByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      dirty: dirty ?? this.dirty,
      syncError: syncError ?? this.syncError,
      version: version ?? this.version,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (boardId.present) {
      map['board_id'] = Variable<String>(boardId.value);
    }
    if (termIndex.present) {
      map['term_index'] = Variable<int>(termIndex.value);
    }
    if (markedByUserId.present) {
      map['marked_by_user_id'] = Variable<String>(markedByUserId.value);
    }
    if (markedAt.present) {
      map['marked_at'] = Variable<DateTime>(markedAt.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (undoneAt.present) {
      map['undone_at'] = Variable<DateTime>(undoneAt.value);
    }
    if (undoReason.present) {
      map['undo_reason'] = Variable<String>(undoReason.value);
    }
    if (undoByUserId.present) {
      map['undo_by_user_id'] = Variable<String>(undoByUserId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (syncError.present) {
      map['sync_error'] = Variable<String>(syncError.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TermMarksCompanion(')
          ..write('id: $id, ')
          ..write('boardId: $boardId, ')
          ..write('termIndex: $termIndex, ')
          ..write('markedByUserId: $markedByUserId, ')
          ..write('markedAt: $markedAt, ')
          ..write('amountCents: $amountCents, ')
          ..write('undoneAt: $undoneAt, ')
          ..write('undoReason: $undoReason, ')
          ..write('undoByUserId: $undoByUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('dirty: $dirty, ')
          ..write('syncError: $syncError, ')
          ..write('version: $version, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ParticipantsTable extends Participants
    with TableInfo<$ParticipantsTable, Participant> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParticipantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boardIdMeta = const VerificationMeta(
    'boardId',
  );
  @override
  late final GeneratedColumn<String> boardId = GeneratedColumn<String>(
    'board_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isAdminMeta = const VerificationMeta(
    'isAdmin',
  );
  @override
  late final GeneratedColumn<bool> isAdmin = GeneratedColumn<bool>(
    'is_admin',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_admin" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    boardId,
    userId,
    displayName,
    isAdmin,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'participants';
  @override
  VerificationContext validateIntegrity(
    Insertable<Participant> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('board_id')) {
      context.handle(
        _boardIdMeta,
        boardId.isAcceptableOrUnknown(data['board_id']!, _boardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_boardIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('is_admin')) {
      context.handle(
        _isAdminMeta,
        isAdmin.isAcceptableOrUnknown(data['is_admin']!, _isAdminMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Participant map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Participant(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      boardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}board_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      isAdmin: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_admin'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ParticipantsTable createAlias(String alias) {
    return $ParticipantsTable(attachedDatabase, alias);
  }
}

class Participant extends DataClass implements Insertable<Participant> {
  final String id;
  final String boardId;
  final String userId;
  final String displayName;
  final bool isAdmin;
  final DateTime createdAt;
  const Participant({
    required this.id,
    required this.boardId,
    required this.userId,
    required this.displayName,
    required this.isAdmin,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['board_id'] = Variable<String>(boardId);
    map['user_id'] = Variable<String>(userId);
    map['display_name'] = Variable<String>(displayName);
    map['is_admin'] = Variable<bool>(isAdmin);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ParticipantsCompanion toCompanion(bool nullToAbsent) {
    return ParticipantsCompanion(
      id: Value(id),
      boardId: Value(boardId),
      userId: Value(userId),
      displayName: Value(displayName),
      isAdmin: Value(isAdmin),
      createdAt: Value(createdAt),
    );
  }

  factory Participant.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Participant(
      id: serializer.fromJson<String>(json['id']),
      boardId: serializer.fromJson<String>(json['boardId']),
      userId: serializer.fromJson<String>(json['userId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      isAdmin: serializer.fromJson<bool>(json['isAdmin']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'boardId': serializer.toJson<String>(boardId),
      'userId': serializer.toJson<String>(userId),
      'displayName': serializer.toJson<String>(displayName),
      'isAdmin': serializer.toJson<bool>(isAdmin),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Participant copyWith({
    String? id,
    String? boardId,
    String? userId,
    String? displayName,
    bool? isAdmin,
    DateTime? createdAt,
  }) => Participant(
    id: id ?? this.id,
    boardId: boardId ?? this.boardId,
    userId: userId ?? this.userId,
    displayName: displayName ?? this.displayName,
    isAdmin: isAdmin ?? this.isAdmin,
    createdAt: createdAt ?? this.createdAt,
  );
  Participant copyWithCompanion(ParticipantsCompanion data) {
    return Participant(
      id: data.id.present ? data.id.value : this.id,
      boardId: data.boardId.present ? data.boardId.value : this.boardId,
      userId: data.userId.present ? data.userId.value : this.userId,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      isAdmin: data.isAdmin.present ? data.isAdmin.value : this.isAdmin,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Participant(')
          ..write('id: $id, ')
          ..write('boardId: $boardId, ')
          ..write('userId: $userId, ')
          ..write('displayName: $displayName, ')
          ..write('isAdmin: $isAdmin, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, boardId, userId, displayName, isAdmin, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Participant &&
          other.id == this.id &&
          other.boardId == this.boardId &&
          other.userId == this.userId &&
          other.displayName == this.displayName &&
          other.isAdmin == this.isAdmin &&
          other.createdAt == this.createdAt);
}

class ParticipantsCompanion extends UpdateCompanion<Participant> {
  final Value<String> id;
  final Value<String> boardId;
  final Value<String> userId;
  final Value<String> displayName;
  final Value<bool> isAdmin;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ParticipantsCompanion({
    this.id = const Value.absent(),
    this.boardId = const Value.absent(),
    this.userId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.isAdmin = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ParticipantsCompanion.insert({
    required String id,
    required String boardId,
    required String userId,
    required String displayName,
    this.isAdmin = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       boardId = Value(boardId),
       userId = Value(userId),
       displayName = Value(displayName),
       createdAt = Value(createdAt);
  static Insertable<Participant> custom({
    Expression<String>? id,
    Expression<String>? boardId,
    Expression<String>? userId,
    Expression<String>? displayName,
    Expression<bool>? isAdmin,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (boardId != null) 'board_id': boardId,
      if (userId != null) 'user_id': userId,
      if (displayName != null) 'display_name': displayName,
      if (isAdmin != null) 'is_admin': isAdmin,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ParticipantsCompanion copyWith({
    Value<String>? id,
    Value<String>? boardId,
    Value<String>? userId,
    Value<String>? displayName,
    Value<bool>? isAdmin,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ParticipantsCompanion(
      id: id ?? this.id,
      boardId: boardId ?? this.boardId,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      isAdmin: isAdmin ?? this.isAdmin,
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
    if (boardId.present) {
      map['board_id'] = Variable<String>(boardId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (isAdmin.present) {
      map['is_admin'] = Variable<bool>(isAdmin.value);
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
    return (StringBuffer('ParticipantsCompanion(')
          ..write('id: $id, ')
          ..write('boardId: $boardId, ')
          ..write('userId: $userId, ')
          ..write('displayName: $displayName, ')
          ..write('isAdmin: $isAdmin, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SalaryPlansTable extends SalaryPlans
    with TableInfo<$SalaryPlansTable, SalaryPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boardIdMeta = const VerificationMeta(
    'boardId',
  );
  @override
  late final GeneratedColumn<String> boardId = GeneratedColumn<String>(
    'board_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyIncomeCentsMeta =
      const VerificationMeta('monthlyIncomeCents');
  @override
  late final GeneratedColumn<int> monthlyIncomeCents = GeneratedColumn<int>(
    'monthly_income_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _commitmentPercentMeta = const VerificationMeta(
    'commitmentPercent',
  );
  @override
  late final GeneratedColumn<int> commitmentPercent = GeneratedColumn<int>(
    'commitment_percent',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _commitmentFixedCentsMeta =
      const VerificationMeta('commitmentFixedCents');
  @override
  late final GeneratedColumn<int> commitmentFixedCents = GeneratedColumn<int>(
    'commitment_fixed_cents',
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
    boardId,
    userId,
    monthlyIncomeCents,
    type,
    commitmentPercent,
    commitmentFixedCents,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('board_id')) {
      context.handle(
        _boardIdMeta,
        boardId.isAcceptableOrUnknown(data['board_id']!, _boardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_boardIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('monthly_income_cents')) {
      context.handle(
        _monthlyIncomeCentsMeta,
        monthlyIncomeCents.isAcceptableOrUnknown(
          data['monthly_income_cents']!,
          _monthlyIncomeCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyIncomeCentsMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('commitment_percent')) {
      context.handle(
        _commitmentPercentMeta,
        commitmentPercent.isAcceptableOrUnknown(
          data['commitment_percent']!,
          _commitmentPercentMeta,
        ),
      );
    }
    if (data.containsKey('commitment_fixed_cents')) {
      context.handle(
        _commitmentFixedCentsMeta,
        commitmentFixedCents.isAcceptableOrUnknown(
          data['commitment_fixed_cents']!,
          _commitmentFixedCentsMeta,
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
  SalaryPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      boardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}board_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      monthlyIncomeCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_income_cents'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      commitmentPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}commitment_percent'],
      ),
      commitmentFixedCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}commitment_fixed_cents'],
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
  $SalaryPlansTable createAlias(String alias) {
    return $SalaryPlansTable(attachedDatabase, alias);
  }
}

class SalaryPlan extends DataClass implements Insertable<SalaryPlan> {
  final String id;
  final String boardId;
  final String userId;
  final int monthlyIncomeCents;
  final String type;
  final int? commitmentPercent;
  final int? commitmentFixedCents;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SalaryPlan({
    required this.id,
    required this.boardId,
    required this.userId,
    required this.monthlyIncomeCents,
    required this.type,
    this.commitmentPercent,
    this.commitmentFixedCents,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['board_id'] = Variable<String>(boardId);
    map['user_id'] = Variable<String>(userId);
    map['monthly_income_cents'] = Variable<int>(monthlyIncomeCents);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || commitmentPercent != null) {
      map['commitment_percent'] = Variable<int>(commitmentPercent);
    }
    if (!nullToAbsent || commitmentFixedCents != null) {
      map['commitment_fixed_cents'] = Variable<int>(commitmentFixedCents);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SalaryPlansCompanion toCompanion(bool nullToAbsent) {
    return SalaryPlansCompanion(
      id: Value(id),
      boardId: Value(boardId),
      userId: Value(userId),
      monthlyIncomeCents: Value(monthlyIncomeCents),
      type: Value(type),
      commitmentPercent: commitmentPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(commitmentPercent),
      commitmentFixedCents: commitmentFixedCents == null && nullToAbsent
          ? const Value.absent()
          : Value(commitmentFixedCents),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SalaryPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryPlan(
      id: serializer.fromJson<String>(json['id']),
      boardId: serializer.fromJson<String>(json['boardId']),
      userId: serializer.fromJson<String>(json['userId']),
      monthlyIncomeCents: serializer.fromJson<int>(json['monthlyIncomeCents']),
      type: serializer.fromJson<String>(json['type']),
      commitmentPercent: serializer.fromJson<int?>(json['commitmentPercent']),
      commitmentFixedCents: serializer.fromJson<int?>(
        json['commitmentFixedCents'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'boardId': serializer.toJson<String>(boardId),
      'userId': serializer.toJson<String>(userId),
      'monthlyIncomeCents': serializer.toJson<int>(monthlyIncomeCents),
      'type': serializer.toJson<String>(type),
      'commitmentPercent': serializer.toJson<int?>(commitmentPercent),
      'commitmentFixedCents': serializer.toJson<int?>(commitmentFixedCents),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SalaryPlan copyWith({
    String? id,
    String? boardId,
    String? userId,
    int? monthlyIncomeCents,
    String? type,
    Value<int?> commitmentPercent = const Value.absent(),
    Value<int?> commitmentFixedCents = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SalaryPlan(
    id: id ?? this.id,
    boardId: boardId ?? this.boardId,
    userId: userId ?? this.userId,
    monthlyIncomeCents: monthlyIncomeCents ?? this.monthlyIncomeCents,
    type: type ?? this.type,
    commitmentPercent: commitmentPercent.present
        ? commitmentPercent.value
        : this.commitmentPercent,
    commitmentFixedCents: commitmentFixedCents.present
        ? commitmentFixedCents.value
        : this.commitmentFixedCents,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SalaryPlan copyWithCompanion(SalaryPlansCompanion data) {
    return SalaryPlan(
      id: data.id.present ? data.id.value : this.id,
      boardId: data.boardId.present ? data.boardId.value : this.boardId,
      userId: data.userId.present ? data.userId.value : this.userId,
      monthlyIncomeCents: data.monthlyIncomeCents.present
          ? data.monthlyIncomeCents.value
          : this.monthlyIncomeCents,
      type: data.type.present ? data.type.value : this.type,
      commitmentPercent: data.commitmentPercent.present
          ? data.commitmentPercent.value
          : this.commitmentPercent,
      commitmentFixedCents: data.commitmentFixedCents.present
          ? data.commitmentFixedCents.value
          : this.commitmentFixedCents,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryPlan(')
          ..write('id: $id, ')
          ..write('boardId: $boardId, ')
          ..write('userId: $userId, ')
          ..write('monthlyIncomeCents: $monthlyIncomeCents, ')
          ..write('type: $type, ')
          ..write('commitmentPercent: $commitmentPercent, ')
          ..write('commitmentFixedCents: $commitmentFixedCents, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    boardId,
    userId,
    monthlyIncomeCents,
    type,
    commitmentPercent,
    commitmentFixedCents,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryPlan &&
          other.id == this.id &&
          other.boardId == this.boardId &&
          other.userId == this.userId &&
          other.monthlyIncomeCents == this.monthlyIncomeCents &&
          other.type == this.type &&
          other.commitmentPercent == this.commitmentPercent &&
          other.commitmentFixedCents == this.commitmentFixedCents &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SalaryPlansCompanion extends UpdateCompanion<SalaryPlan> {
  final Value<String> id;
  final Value<String> boardId;
  final Value<String> userId;
  final Value<int> monthlyIncomeCents;
  final Value<String> type;
  final Value<int?> commitmentPercent;
  final Value<int?> commitmentFixedCents;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SalaryPlansCompanion({
    this.id = const Value.absent(),
    this.boardId = const Value.absent(),
    this.userId = const Value.absent(),
    this.monthlyIncomeCents = const Value.absent(),
    this.type = const Value.absent(),
    this.commitmentPercent = const Value.absent(),
    this.commitmentFixedCents = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalaryPlansCompanion.insert({
    required String id,
    required String boardId,
    required String userId,
    required int monthlyIncomeCents,
    required String type,
    this.commitmentPercent = const Value.absent(),
    this.commitmentFixedCents = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       boardId = Value(boardId),
       userId = Value(userId),
       monthlyIncomeCents = Value(monthlyIncomeCents),
       type = Value(type),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SalaryPlan> custom({
    Expression<String>? id,
    Expression<String>? boardId,
    Expression<String>? userId,
    Expression<int>? monthlyIncomeCents,
    Expression<String>? type,
    Expression<int>? commitmentPercent,
    Expression<int>? commitmentFixedCents,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (boardId != null) 'board_id': boardId,
      if (userId != null) 'user_id': userId,
      if (monthlyIncomeCents != null)
        'monthly_income_cents': monthlyIncomeCents,
      if (type != null) 'type': type,
      if (commitmentPercent != null) 'commitment_percent': commitmentPercent,
      if (commitmentFixedCents != null)
        'commitment_fixed_cents': commitmentFixedCents,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalaryPlansCompanion copyWith({
    Value<String>? id,
    Value<String>? boardId,
    Value<String>? userId,
    Value<int>? monthlyIncomeCents,
    Value<String>? type,
    Value<int?>? commitmentPercent,
    Value<int?>? commitmentFixedCents,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SalaryPlansCompanion(
      id: id ?? this.id,
      boardId: boardId ?? this.boardId,
      userId: userId ?? this.userId,
      monthlyIncomeCents: monthlyIncomeCents ?? this.monthlyIncomeCents,
      type: type ?? this.type,
      commitmentPercent: commitmentPercent ?? this.commitmentPercent,
      commitmentFixedCents: commitmentFixedCents ?? this.commitmentFixedCents,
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
    if (boardId.present) {
      map['board_id'] = Variable<String>(boardId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (monthlyIncomeCents.present) {
      map['monthly_income_cents'] = Variable<int>(monthlyIncomeCents.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (commitmentPercent.present) {
      map['commitment_percent'] = Variable<int>(commitmentPercent.value);
    }
    if (commitmentFixedCents.present) {
      map['commitment_fixed_cents'] = Variable<int>(commitmentFixedCents.value);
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
    return (StringBuffer('SalaryPlansCompanion(')
          ..write('id: $id, ')
          ..write('boardId: $boardId, ')
          ..write('userId: $userId, ')
          ..write('monthlyIncomeCents: $monthlyIncomeCents, ')
          ..write('type: $type, ')
          ..write('commitmentPercent: $commitmentPercent, ')
          ..write('commitmentFixedCents: $commitmentFixedCents, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final $BoardsTable boards = $BoardsTable(this);
  late final $TermMarksTable termMarks = $TermMarksTable(this);
  late final $ParticipantsTable participants = $ParticipantsTable(this);
  late final $SalaryPlansTable salaryPlans = $SalaryPlansTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    boards,
    termMarks,
    participants,
    salaryPlans,
  ];
}

typedef $$BoardsTableCreateCompanionBuilder =
    BoardsCompanion Function({
      required String id,
      required String title,
      Value<int> a1,
      Value<int> d,
      Value<int> n,
      Value<int> baseCents,
      Value<String> currency,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> archivedAt,
      Value<bool> dirty,
      Value<int> version,
      Value<int> rowid,
    });
typedef $$BoardsTableUpdateCompanionBuilder =
    BoardsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<int> a1,
      Value<int> d,
      Value<int> n,
      Value<int> baseCents,
      Value<String> currency,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> archivedAt,
      Value<bool> dirty,
      Value<int> version,
      Value<int> rowid,
    });

class $$BoardsTableFilterComposer extends Composer<_$AppDb, $BoardsTable> {
  $$BoardsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get a1 => $composableBuilder(
    column: $table.a1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get d => $composableBuilder(
    column: $table.d,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get n => $composableBuilder(
    column: $table.n,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseCents => $composableBuilder(
    column: $table.baseCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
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

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BoardsTableOrderingComposer extends Composer<_$AppDb, $BoardsTable> {
  $$BoardsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get a1 => $composableBuilder(
    column: $table.a1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get d => $composableBuilder(
    column: $table.d,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get n => $composableBuilder(
    column: $table.n,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseCents => $composableBuilder(
    column: $table.baseCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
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

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BoardsTableAnnotationComposer extends Composer<_$AppDb, $BoardsTable> {
  $$BoardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get a1 =>
      $composableBuilder(column: $table.a1, builder: (column) => column);

  GeneratedColumn<int> get d =>
      $composableBuilder(column: $table.d, builder: (column) => column);

  GeneratedColumn<int> get n =>
      $composableBuilder(column: $table.n, builder: (column) => column);

  GeneratedColumn<int> get baseCents =>
      $composableBuilder(column: $table.baseCents, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);
}

class $$BoardsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $BoardsTable,
          Board,
          $$BoardsTableFilterComposer,
          $$BoardsTableOrderingComposer,
          $$BoardsTableAnnotationComposer,
          $$BoardsTableCreateCompanionBuilder,
          $$BoardsTableUpdateCompanionBuilder,
          (Board, BaseReferences<_$AppDb, $BoardsTable, Board>),
          Board,
          PrefetchHooks Function()
        > {
  $$BoardsTableTableManager(_$AppDb db, $BoardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BoardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BoardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BoardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> a1 = const Value.absent(),
                Value<int> d = const Value.absent(),
                Value<int> n = const Value.absent(),
                Value<int> baseCents = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BoardsCompanion(
                id: id,
                title: title,
                a1: a1,
                d: d,
                n: n,
                baseCents: baseCents,
                currency: currency,
                createdAt: createdAt,
                updatedAt: updatedAt,
                archivedAt: archivedAt,
                dirty: dirty,
                version: version,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<int> a1 = const Value.absent(),
                Value<int> d = const Value.absent(),
                Value<int> n = const Value.absent(),
                Value<int> baseCents = const Value.absent(),
                Value<String> currency = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BoardsCompanion.insert(
                id: id,
                title: title,
                a1: a1,
                d: d,
                n: n,
                baseCents: baseCents,
                currency: currency,
                createdAt: createdAt,
                updatedAt: updatedAt,
                archivedAt: archivedAt,
                dirty: dirty,
                version: version,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BoardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $BoardsTable,
      Board,
      $$BoardsTableFilterComposer,
      $$BoardsTableOrderingComposer,
      $$BoardsTableAnnotationComposer,
      $$BoardsTableCreateCompanionBuilder,
      $$BoardsTableUpdateCompanionBuilder,
      (Board, BaseReferences<_$AppDb, $BoardsTable, Board>),
      Board,
      PrefetchHooks Function()
    >;
typedef $$TermMarksTableCreateCompanionBuilder =
    TermMarksCompanion Function({
      required String id,
      required String boardId,
      required int termIndex,
      required String markedByUserId,
      required DateTime markedAt,
      required int amountCents,
      Value<DateTime?> undoneAt,
      Value<String?> undoReason,
      Value<String?> undoByUserId,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> dirty,
      Value<String?> syncError,
      Value<int> version,
      Value<int> rowid,
    });
typedef $$TermMarksTableUpdateCompanionBuilder =
    TermMarksCompanion Function({
      Value<String> id,
      Value<String> boardId,
      Value<int> termIndex,
      Value<String> markedByUserId,
      Value<DateTime> markedAt,
      Value<int> amountCents,
      Value<DateTime?> undoneAt,
      Value<String?> undoReason,
      Value<String?> undoByUserId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> dirty,
      Value<String?> syncError,
      Value<int> version,
      Value<int> rowid,
    });

class $$TermMarksTableFilterComposer
    extends Composer<_$AppDb, $TermMarksTable> {
  $$TermMarksTableFilterComposer({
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

  ColumnFilters<String> get boardId => $composableBuilder(
    column: $table.boardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get termIndex => $composableBuilder(
    column: $table.termIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get markedByUserId => $composableBuilder(
    column: $table.markedByUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get markedAt => $composableBuilder(
    column: $table.markedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get undoneAt => $composableBuilder(
    column: $table.undoneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get undoReason => $composableBuilder(
    column: $table.undoReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get undoByUserId => $composableBuilder(
    column: $table.undoByUserId,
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

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TermMarksTableOrderingComposer
    extends Composer<_$AppDb, $TermMarksTable> {
  $$TermMarksTableOrderingComposer({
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

  ColumnOrderings<String> get boardId => $composableBuilder(
    column: $table.boardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get termIndex => $composableBuilder(
    column: $table.termIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get markedByUserId => $composableBuilder(
    column: $table.markedByUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get markedAt => $composableBuilder(
    column: $table.markedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get undoneAt => $composableBuilder(
    column: $table.undoneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get undoReason => $composableBuilder(
    column: $table.undoReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get undoByUserId => $composableBuilder(
    column: $table.undoByUserId,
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

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TermMarksTableAnnotationComposer
    extends Composer<_$AppDb, $TermMarksTable> {
  $$TermMarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get boardId =>
      $composableBuilder(column: $table.boardId, builder: (column) => column);

  GeneratedColumn<int> get termIndex =>
      $composableBuilder(column: $table.termIndex, builder: (column) => column);

  GeneratedColumn<String> get markedByUserId => $composableBuilder(
    column: $table.markedByUserId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get markedAt =>
      $composableBuilder(column: $table.markedAt, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get undoneAt =>
      $composableBuilder(column: $table.undoneAt, builder: (column) => column);

  GeneratedColumn<String> get undoReason => $composableBuilder(
    column: $table.undoReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get undoByUserId => $composableBuilder(
    column: $table.undoByUserId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<String> get syncError =>
      $composableBuilder(column: $table.syncError, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);
}

class $$TermMarksTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $TermMarksTable,
          TermMark,
          $$TermMarksTableFilterComposer,
          $$TermMarksTableOrderingComposer,
          $$TermMarksTableAnnotationComposer,
          $$TermMarksTableCreateCompanionBuilder,
          $$TermMarksTableUpdateCompanionBuilder,
          (TermMark, BaseReferences<_$AppDb, $TermMarksTable, TermMark>),
          TermMark,
          PrefetchHooks Function()
        > {
  $$TermMarksTableTableManager(_$AppDb db, $TermMarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TermMarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TermMarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TermMarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> boardId = const Value.absent(),
                Value<int> termIndex = const Value.absent(),
                Value<String> markedByUserId = const Value.absent(),
                Value<DateTime> markedAt = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<DateTime?> undoneAt = const Value.absent(),
                Value<String?> undoReason = const Value.absent(),
                Value<String?> undoByUserId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TermMarksCompanion(
                id: id,
                boardId: boardId,
                termIndex: termIndex,
                markedByUserId: markedByUserId,
                markedAt: markedAt,
                amountCents: amountCents,
                undoneAt: undoneAt,
                undoReason: undoReason,
                undoByUserId: undoByUserId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                dirty: dirty,
                syncError: syncError,
                version: version,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String boardId,
                required int termIndex,
                required String markedByUserId,
                required DateTime markedAt,
                required int amountCents,
                Value<DateTime?> undoneAt = const Value.absent(),
                Value<String?> undoReason = const Value.absent(),
                Value<String?> undoByUserId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> dirty = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TermMarksCompanion.insert(
                id: id,
                boardId: boardId,
                termIndex: termIndex,
                markedByUserId: markedByUserId,
                markedAt: markedAt,
                amountCents: amountCents,
                undoneAt: undoneAt,
                undoReason: undoReason,
                undoByUserId: undoByUserId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                dirty: dirty,
                syncError: syncError,
                version: version,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TermMarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $TermMarksTable,
      TermMark,
      $$TermMarksTableFilterComposer,
      $$TermMarksTableOrderingComposer,
      $$TermMarksTableAnnotationComposer,
      $$TermMarksTableCreateCompanionBuilder,
      $$TermMarksTableUpdateCompanionBuilder,
      (TermMark, BaseReferences<_$AppDb, $TermMarksTable, TermMark>),
      TermMark,
      PrefetchHooks Function()
    >;
typedef $$ParticipantsTableCreateCompanionBuilder =
    ParticipantsCompanion Function({
      required String id,
      required String boardId,
      required String userId,
      required String displayName,
      Value<bool> isAdmin,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ParticipantsTableUpdateCompanionBuilder =
    ParticipantsCompanion Function({
      Value<String> id,
      Value<String> boardId,
      Value<String> userId,
      Value<String> displayName,
      Value<bool> isAdmin,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$ParticipantsTableFilterComposer
    extends Composer<_$AppDb, $ParticipantsTable> {
  $$ParticipantsTableFilterComposer({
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

  ColumnFilters<String> get boardId => $composableBuilder(
    column: $table.boardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAdmin => $composableBuilder(
    column: $table.isAdmin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ParticipantsTableOrderingComposer
    extends Composer<_$AppDb, $ParticipantsTable> {
  $$ParticipantsTableOrderingComposer({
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

  ColumnOrderings<String> get boardId => $composableBuilder(
    column: $table.boardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAdmin => $composableBuilder(
    column: $table.isAdmin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ParticipantsTableAnnotationComposer
    extends Composer<_$AppDb, $ParticipantsTable> {
  $$ParticipantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get boardId =>
      $composableBuilder(column: $table.boardId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isAdmin =>
      $composableBuilder(column: $table.isAdmin, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ParticipantsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $ParticipantsTable,
          Participant,
          $$ParticipantsTableFilterComposer,
          $$ParticipantsTableOrderingComposer,
          $$ParticipantsTableAnnotationComposer,
          $$ParticipantsTableCreateCompanionBuilder,
          $$ParticipantsTableUpdateCompanionBuilder,
          (
            Participant,
            BaseReferences<_$AppDb, $ParticipantsTable, Participant>,
          ),
          Participant,
          PrefetchHooks Function()
        > {
  $$ParticipantsTableTableManager(_$AppDb db, $ParticipantsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParticipantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParticipantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ParticipantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> boardId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<bool> isAdmin = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ParticipantsCompanion(
                id: id,
                boardId: boardId,
                userId: userId,
                displayName: displayName,
                isAdmin: isAdmin,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String boardId,
                required String userId,
                required String displayName,
                Value<bool> isAdmin = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ParticipantsCompanion.insert(
                id: id,
                boardId: boardId,
                userId: userId,
                displayName: displayName,
                isAdmin: isAdmin,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ParticipantsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $ParticipantsTable,
      Participant,
      $$ParticipantsTableFilterComposer,
      $$ParticipantsTableOrderingComposer,
      $$ParticipantsTableAnnotationComposer,
      $$ParticipantsTableCreateCompanionBuilder,
      $$ParticipantsTableUpdateCompanionBuilder,
      (Participant, BaseReferences<_$AppDb, $ParticipantsTable, Participant>),
      Participant,
      PrefetchHooks Function()
    >;
typedef $$SalaryPlansTableCreateCompanionBuilder =
    SalaryPlansCompanion Function({
      required String id,
      required String boardId,
      required String userId,
      required int monthlyIncomeCents,
      required String type,
      Value<int?> commitmentPercent,
      Value<int?> commitmentFixedCents,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SalaryPlansTableUpdateCompanionBuilder =
    SalaryPlansCompanion Function({
      Value<String> id,
      Value<String> boardId,
      Value<String> userId,
      Value<int> monthlyIncomeCents,
      Value<String> type,
      Value<int?> commitmentPercent,
      Value<int?> commitmentFixedCents,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SalaryPlansTableFilterComposer
    extends Composer<_$AppDb, $SalaryPlansTable> {
  $$SalaryPlansTableFilterComposer({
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

  ColumnFilters<String> get boardId => $composableBuilder(
    column: $table.boardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyIncomeCents => $composableBuilder(
    column: $table.monthlyIncomeCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get commitmentPercent => $composableBuilder(
    column: $table.commitmentPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get commitmentFixedCents => $composableBuilder(
    column: $table.commitmentFixedCents,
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

class $$SalaryPlansTableOrderingComposer
    extends Composer<_$AppDb, $SalaryPlansTable> {
  $$SalaryPlansTableOrderingComposer({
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

  ColumnOrderings<String> get boardId => $composableBuilder(
    column: $table.boardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyIncomeCents => $composableBuilder(
    column: $table.monthlyIncomeCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get commitmentPercent => $composableBuilder(
    column: $table.commitmentPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get commitmentFixedCents => $composableBuilder(
    column: $table.commitmentFixedCents,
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

class $$SalaryPlansTableAnnotationComposer
    extends Composer<_$AppDb, $SalaryPlansTable> {
  $$SalaryPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get boardId =>
      $composableBuilder(column: $table.boardId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get monthlyIncomeCents => $composableBuilder(
    column: $table.monthlyIncomeCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get commitmentPercent => $composableBuilder(
    column: $table.commitmentPercent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get commitmentFixedCents => $composableBuilder(
    column: $table.commitmentFixedCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SalaryPlansTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SalaryPlansTable,
          SalaryPlan,
          $$SalaryPlansTableFilterComposer,
          $$SalaryPlansTableOrderingComposer,
          $$SalaryPlansTableAnnotationComposer,
          $$SalaryPlansTableCreateCompanionBuilder,
          $$SalaryPlansTableUpdateCompanionBuilder,
          (SalaryPlan, BaseReferences<_$AppDb, $SalaryPlansTable, SalaryPlan>),
          SalaryPlan,
          PrefetchHooks Function()
        > {
  $$SalaryPlansTableTableManager(_$AppDb db, $SalaryPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalaryPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalaryPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> boardId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> monthlyIncomeCents = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int?> commitmentPercent = const Value.absent(),
                Value<int?> commitmentFixedCents = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalaryPlansCompanion(
                id: id,
                boardId: boardId,
                userId: userId,
                monthlyIncomeCents: monthlyIncomeCents,
                type: type,
                commitmentPercent: commitmentPercent,
                commitmentFixedCents: commitmentFixedCents,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String boardId,
                required String userId,
                required int monthlyIncomeCents,
                required String type,
                Value<int?> commitmentPercent = const Value.absent(),
                Value<int?> commitmentFixedCents = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SalaryPlansCompanion.insert(
                id: id,
                boardId: boardId,
                userId: userId,
                monthlyIncomeCents: monthlyIncomeCents,
                type: type,
                commitmentPercent: commitmentPercent,
                commitmentFixedCents: commitmentFixedCents,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalaryPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SalaryPlansTable,
      SalaryPlan,
      $$SalaryPlansTableFilterComposer,
      $$SalaryPlansTableOrderingComposer,
      $$SalaryPlansTableAnnotationComposer,
      $$SalaryPlansTableCreateCompanionBuilder,
      $$SalaryPlansTableUpdateCompanionBuilder,
      (SalaryPlan, BaseReferences<_$AppDb, $SalaryPlansTable, SalaryPlan>),
      SalaryPlan,
      PrefetchHooks Function()
    >;

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $$BoardsTableTableManager get boards =>
      $$BoardsTableTableManager(_db, _db.boards);
  $$TermMarksTableTableManager get termMarks =>
      $$TermMarksTableTableManager(_db, _db.termMarks);
  $$ParticipantsTableTableManager get participants =>
      $$ParticipantsTableTableManager(_db, _db.participants);
  $$SalaryPlansTableTableManager get salaryPlans =>
      $$SalaryPlansTableTableManager(_db, _db.salaryPlans);
}
