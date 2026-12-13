// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AnimeStatesTable extends AnimeStates
    with TableInfo<$AnimeStatesTable, AnimeState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnimeStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _animeIdMeta = const VerificationMeta(
    'animeId',
  );
  @override
  late final GeneratedColumn<String> animeId = GeneratedColumn<String>(
    'anime_id',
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
  static const VerificationMeta _totalWatchTimeSecondsMeta =
      const VerificationMeta('totalWatchTimeSeconds');
  @override
  late final GeneratedColumn<int> totalWatchTimeSeconds = GeneratedColumn<int>(
    'total_watch_time_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _episodesWatchedMeta = const VerificationMeta(
    'episodesWatched',
  );
  @override
  late final GeneratedColumn<int> episodesWatched = GeneratedColumn<int>(
    'episodes_watched',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    animeId,
    status,
    totalWatchTimeSeconds,
    episodesWatched,
    score,
    isFavorite,
    notes,
    startedAt,
    completedAt,
    isDeleted,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anime_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnimeState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('anime_id')) {
      context.handle(
        _animeIdMeta,
        animeId.isAcceptableOrUnknown(data['anime_id']!, _animeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_animeIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('total_watch_time_seconds')) {
      context.handle(
        _totalWatchTimeSecondsMeta,
        totalWatchTimeSeconds.isAcceptableOrUnknown(
          data['total_watch_time_seconds']!,
          _totalWatchTimeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('episodes_watched')) {
      context.handle(
        _episodesWatchedMeta,
        episodesWatched.isAcceptableOrUnknown(
          data['episodes_watched']!,
          _episodesWatchedMeta,
        ),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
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
  Set<GeneratedColumn> get $primaryKey => {animeId};
  @override
  AnimeState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnimeState(
      animeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anime_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      totalWatchTimeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_watch_time_seconds'],
      )!,
      episodesWatched: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}episodes_watched'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      ),
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AnimeStatesTable createAlias(String alias) {
    return $AnimeStatesTable(attachedDatabase, alias);
  }
}

class AnimeState extends DataClass implements Insertable<AnimeState> {
  final String animeId;
  final String status;
  final int totalWatchTimeSeconds;
  final int episodesWatched;
  final int? score;
  final bool isFavorite;
  final String? notes;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final bool isDeleted;
  final DateTime updatedAt;
  const AnimeState({
    required this.animeId,
    required this.status,
    required this.totalWatchTimeSeconds,
    required this.episodesWatched,
    this.score,
    required this.isFavorite,
    this.notes,
    this.startedAt,
    this.completedAt,
    required this.isDeleted,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['anime_id'] = Variable<String>(animeId);
    map['status'] = Variable<String>(status);
    map['total_watch_time_seconds'] = Variable<int>(totalWatchTimeSeconds);
    map['episodes_watched'] = Variable<int>(episodesWatched);
    if (!nullToAbsent || score != null) {
      map['score'] = Variable<int>(score);
    }
    map['is_favorite'] = Variable<bool>(isFavorite);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AnimeStatesCompanion toCompanion(bool nullToAbsent) {
    return AnimeStatesCompanion(
      animeId: Value(animeId),
      status: Value(status),
      totalWatchTimeSeconds: Value(totalWatchTimeSeconds),
      episodesWatched: Value(episodesWatched),
      score: score == null && nullToAbsent
          ? const Value.absent()
          : Value(score),
      isFavorite: Value(isFavorite),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      isDeleted: Value(isDeleted),
      updatedAt: Value(updatedAt),
    );
  }

  factory AnimeState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnimeState(
      animeId: serializer.fromJson<String>(json['animeId']),
      status: serializer.fromJson<String>(json['status']),
      totalWatchTimeSeconds: serializer.fromJson<int>(
        json['totalWatchTimeSeconds'],
      ),
      episodesWatched: serializer.fromJson<int>(json['episodesWatched']),
      score: serializer.fromJson<int?>(json['score']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      notes: serializer.fromJson<String?>(json['notes']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'animeId': serializer.toJson<String>(animeId),
      'status': serializer.toJson<String>(status),
      'totalWatchTimeSeconds': serializer.toJson<int>(totalWatchTimeSeconds),
      'episodesWatched': serializer.toJson<int>(episodesWatched),
      'score': serializer.toJson<int?>(score),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'notes': serializer.toJson<String?>(notes),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AnimeState copyWith({
    String? animeId,
    String? status,
    int? totalWatchTimeSeconds,
    int? episodesWatched,
    Value<int?> score = const Value.absent(),
    bool? isFavorite,
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    bool? isDeleted,
    DateTime? updatedAt,
  }) => AnimeState(
    animeId: animeId ?? this.animeId,
    status: status ?? this.status,
    totalWatchTimeSeconds: totalWatchTimeSeconds ?? this.totalWatchTimeSeconds,
    episodesWatched: episodesWatched ?? this.episodesWatched,
    score: score.present ? score.value : this.score,
    isFavorite: isFavorite ?? this.isFavorite,
    notes: notes.present ? notes.value : this.notes,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AnimeState copyWithCompanion(AnimeStatesCompanion data) {
    return AnimeState(
      animeId: data.animeId.present ? data.animeId.value : this.animeId,
      status: data.status.present ? data.status.value : this.status,
      totalWatchTimeSeconds: data.totalWatchTimeSeconds.present
          ? data.totalWatchTimeSeconds.value
          : this.totalWatchTimeSeconds,
      episodesWatched: data.episodesWatched.present
          ? data.episodesWatched.value
          : this.episodesWatched,
      score: data.score.present ? data.score.value : this.score,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      notes: data.notes.present ? data.notes.value : this.notes,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnimeState(')
          ..write('animeId: $animeId, ')
          ..write('status: $status, ')
          ..write('totalWatchTimeSeconds: $totalWatchTimeSeconds, ')
          ..write('episodesWatched: $episodesWatched, ')
          ..write('score: $score, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('notes: $notes, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    animeId,
    status,
    totalWatchTimeSeconds,
    episodesWatched,
    score,
    isFavorite,
    notes,
    startedAt,
    completedAt,
    isDeleted,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnimeState &&
          other.animeId == this.animeId &&
          other.status == this.status &&
          other.totalWatchTimeSeconds == this.totalWatchTimeSeconds &&
          other.episodesWatched == this.episodesWatched &&
          other.score == this.score &&
          other.isFavorite == this.isFavorite &&
          other.notes == this.notes &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.isDeleted == this.isDeleted &&
          other.updatedAt == this.updatedAt);
}

class AnimeStatesCompanion extends UpdateCompanion<AnimeState> {
  final Value<String> animeId;
  final Value<String> status;
  final Value<int> totalWatchTimeSeconds;
  final Value<int> episodesWatched;
  final Value<int?> score;
  final Value<bool> isFavorite;
  final Value<String?> notes;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> completedAt;
  final Value<bool> isDeleted;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AnimeStatesCompanion({
    this.animeId = const Value.absent(),
    this.status = const Value.absent(),
    this.totalWatchTimeSeconds = const Value.absent(),
    this.episodesWatched = const Value.absent(),
    this.score = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.notes = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnimeStatesCompanion.insert({
    required String animeId,
    required String status,
    this.totalWatchTimeSeconds = const Value.absent(),
    this.episodesWatched = const Value.absent(),
    this.score = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.notes = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : animeId = Value(animeId),
       status = Value(status),
       updatedAt = Value(updatedAt);
  static Insertable<AnimeState> custom({
    Expression<String>? animeId,
    Expression<String>? status,
    Expression<int>? totalWatchTimeSeconds,
    Expression<int>? episodesWatched,
    Expression<int>? score,
    Expression<bool>? isFavorite,
    Expression<String>? notes,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<bool>? isDeleted,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (animeId != null) 'anime_id': animeId,
      if (status != null) 'status': status,
      if (totalWatchTimeSeconds != null)
        'total_watch_time_seconds': totalWatchTimeSeconds,
      if (episodesWatched != null) 'episodes_watched': episodesWatched,
      if (score != null) 'score': score,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (notes != null) 'notes': notes,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnimeStatesCompanion copyWith({
    Value<String>? animeId,
    Value<String>? status,
    Value<int>? totalWatchTimeSeconds,
    Value<int>? episodesWatched,
    Value<int?>? score,
    Value<bool>? isFavorite,
    Value<String?>? notes,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? completedAt,
    Value<bool>? isDeleted,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AnimeStatesCompanion(
      animeId: animeId ?? this.animeId,
      status: status ?? this.status,
      totalWatchTimeSeconds:
          totalWatchTimeSeconds ?? this.totalWatchTimeSeconds,
      episodesWatched: episodesWatched ?? this.episodesWatched,
      score: score ?? this.score,
      isFavorite: isFavorite ?? this.isFavorite,
      notes: notes ?? this.notes,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (animeId.present) {
      map['anime_id'] = Variable<String>(animeId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (totalWatchTimeSeconds.present) {
      map['total_watch_time_seconds'] = Variable<int>(
        totalWatchTimeSeconds.value,
      );
    }
    if (episodesWatched.present) {
      map['episodes_watched'] = Variable<int>(episodesWatched.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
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
    return (StringBuffer('AnimeStatesCompanion(')
          ..write('animeId: $animeId, ')
          ..write('status: $status, ')
          ..write('totalWatchTimeSeconds: $totalWatchTimeSeconds, ')
          ..write('episodesWatched: $episodesWatched, ')
          ..write('score: $score, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('notes: $notes, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EpisodeProgressTableTable extends EpisodeProgressTable
    with TableInfo<$EpisodeProgressTableTable, EpisodeProgressTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpisodeProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animeIdMeta = const VerificationMeta(
    'animeId',
  );
  @override
  late final GeneratedColumn<String> animeId = GeneratedColumn<String>(
    'anime_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _progressSecondsMeta = const VerificationMeta(
    'progressSeconds',
  );
  @override
  late final GeneratedColumn<int> progressSeconds = GeneratedColumn<int>(
    'progress_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferredReleaseIdMeta =
      const VerificationMeta('preferredReleaseId');
  @override
  late final GeneratedColumn<String> preferredReleaseId =
      GeneratedColumn<String>(
        'preferred_release_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _preferredAudioLangMeta =
      const VerificationMeta('preferredAudioLang');
  @override
  late final GeneratedColumn<String> preferredAudioLang =
      GeneratedColumn<String>(
        'preferred_audio_lang',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _preferredSubLangMeta = const VerificationMeta(
    'preferredSubLang',
  );
  @override
  late final GeneratedColumn<String> preferredSubLang = GeneratedColumn<String>(
    'preferred_sub_lang',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    episodeId,
    animeId,
    progressSeconds,
    durationSeconds,
    isCompleted,
    completedAt,
    preferredReleaseId,
    preferredAudioLang,
    preferredSubLang,
    isDeleted,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episode_progress_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpisodeProgressTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('anime_id')) {
      context.handle(
        _animeIdMeta,
        animeId.isAcceptableOrUnknown(data['anime_id']!, _animeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_animeIdMeta);
    }
    if (data.containsKey('progress_seconds')) {
      context.handle(
        _progressSecondsMeta,
        progressSeconds.isAcceptableOrUnknown(
          data['progress_seconds']!,
          _progressSecondsMeta,
        ),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('preferred_release_id')) {
      context.handle(
        _preferredReleaseIdMeta,
        preferredReleaseId.isAcceptableOrUnknown(
          data['preferred_release_id']!,
          _preferredReleaseIdMeta,
        ),
      );
    }
    if (data.containsKey('preferred_audio_lang')) {
      context.handle(
        _preferredAudioLangMeta,
        preferredAudioLang.isAcceptableOrUnknown(
          data['preferred_audio_lang']!,
          _preferredAudioLangMeta,
        ),
      );
    }
    if (data.containsKey('preferred_sub_lang')) {
      context.handle(
        _preferredSubLangMeta,
        preferredSubLang.isAcceptableOrUnknown(
          data['preferred_sub_lang']!,
          _preferredSubLangMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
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
  Set<GeneratedColumn> get $primaryKey => {episodeId};
  @override
  EpisodeProgressTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodeProgressTableData(
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      animeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anime_id'],
      )!,
      progressSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}progress_seconds'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      preferredReleaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_release_id'],
      ),
      preferredAudioLang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_audio_lang'],
      ),
      preferredSubLang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_sub_lang'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EpisodeProgressTableTable createAlias(String alias) {
    return $EpisodeProgressTableTable(attachedDatabase, alias);
  }
}

class EpisodeProgressTableData extends DataClass
    implements Insertable<EpisodeProgressTableData> {
  final String episodeId;
  final String animeId;
  final int progressSeconds;
  final int? durationSeconds;
  final bool isCompleted;
  final DateTime? completedAt;
  final String? preferredReleaseId;
  final String? preferredAudioLang;
  final String? preferredSubLang;
  final bool isDeleted;
  final DateTime updatedAt;
  const EpisodeProgressTableData({
    required this.episodeId,
    required this.animeId,
    required this.progressSeconds,
    this.durationSeconds,
    required this.isCompleted,
    this.completedAt,
    this.preferredReleaseId,
    this.preferredAudioLang,
    this.preferredSubLang,
    required this.isDeleted,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['episode_id'] = Variable<String>(episodeId);
    map['anime_id'] = Variable<String>(animeId);
    map['progress_seconds'] = Variable<int>(progressSeconds);
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || preferredReleaseId != null) {
      map['preferred_release_id'] = Variable<String>(preferredReleaseId);
    }
    if (!nullToAbsent || preferredAudioLang != null) {
      map['preferred_audio_lang'] = Variable<String>(preferredAudioLang);
    }
    if (!nullToAbsent || preferredSubLang != null) {
      map['preferred_sub_lang'] = Variable<String>(preferredSubLang);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EpisodeProgressTableCompanion toCompanion(bool nullToAbsent) {
    return EpisodeProgressTableCompanion(
      episodeId: Value(episodeId),
      animeId: Value(animeId),
      progressSeconds: Value(progressSeconds),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      isCompleted: Value(isCompleted),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      preferredReleaseId: preferredReleaseId == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredReleaseId),
      preferredAudioLang: preferredAudioLang == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredAudioLang),
      preferredSubLang: preferredSubLang == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredSubLang),
      isDeleted: Value(isDeleted),
      updatedAt: Value(updatedAt),
    );
  }

  factory EpisodeProgressTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodeProgressTableData(
      episodeId: serializer.fromJson<String>(json['episodeId']),
      animeId: serializer.fromJson<String>(json['animeId']),
      progressSeconds: serializer.fromJson<int>(json['progressSeconds']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      preferredReleaseId: serializer.fromJson<String?>(
        json['preferredReleaseId'],
      ),
      preferredAudioLang: serializer.fromJson<String?>(
        json['preferredAudioLang'],
      ),
      preferredSubLang: serializer.fromJson<String?>(json['preferredSubLang']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'episodeId': serializer.toJson<String>(episodeId),
      'animeId': serializer.toJson<String>(animeId),
      'progressSeconds': serializer.toJson<int>(progressSeconds),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'preferredReleaseId': serializer.toJson<String?>(preferredReleaseId),
      'preferredAudioLang': serializer.toJson<String?>(preferredAudioLang),
      'preferredSubLang': serializer.toJson<String?>(preferredSubLang),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EpisodeProgressTableData copyWith({
    String? episodeId,
    String? animeId,
    int? progressSeconds,
    Value<int?> durationSeconds = const Value.absent(),
    bool? isCompleted,
    Value<DateTime?> completedAt = const Value.absent(),
    Value<String?> preferredReleaseId = const Value.absent(),
    Value<String?> preferredAudioLang = const Value.absent(),
    Value<String?> preferredSubLang = const Value.absent(),
    bool? isDeleted,
    DateTime? updatedAt,
  }) => EpisodeProgressTableData(
    episodeId: episodeId ?? this.episodeId,
    animeId: animeId ?? this.animeId,
    progressSeconds: progressSeconds ?? this.progressSeconds,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    isCompleted: isCompleted ?? this.isCompleted,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    preferredReleaseId: preferredReleaseId.present
        ? preferredReleaseId.value
        : this.preferredReleaseId,
    preferredAudioLang: preferredAudioLang.present
        ? preferredAudioLang.value
        : this.preferredAudioLang,
    preferredSubLang: preferredSubLang.present
        ? preferredSubLang.value
        : this.preferredSubLang,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EpisodeProgressTableData copyWithCompanion(
    EpisodeProgressTableCompanion data,
  ) {
    return EpisodeProgressTableData(
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      animeId: data.animeId.present ? data.animeId.value : this.animeId,
      progressSeconds: data.progressSeconds.present
          ? data.progressSeconds.value
          : this.progressSeconds,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      preferredReleaseId: data.preferredReleaseId.present
          ? data.preferredReleaseId.value
          : this.preferredReleaseId,
      preferredAudioLang: data.preferredAudioLang.present
          ? data.preferredAudioLang.value
          : this.preferredAudioLang,
      preferredSubLang: data.preferredSubLang.present
          ? data.preferredSubLang.value
          : this.preferredSubLang,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeProgressTableData(')
          ..write('episodeId: $episodeId, ')
          ..write('animeId: $animeId, ')
          ..write('progressSeconds: $progressSeconds, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('preferredReleaseId: $preferredReleaseId, ')
          ..write('preferredAudioLang: $preferredAudioLang, ')
          ..write('preferredSubLang: $preferredSubLang, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    episodeId,
    animeId,
    progressSeconds,
    durationSeconds,
    isCompleted,
    completedAt,
    preferredReleaseId,
    preferredAudioLang,
    preferredSubLang,
    isDeleted,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodeProgressTableData &&
          other.episodeId == this.episodeId &&
          other.animeId == this.animeId &&
          other.progressSeconds == this.progressSeconds &&
          other.durationSeconds == this.durationSeconds &&
          other.isCompleted == this.isCompleted &&
          other.completedAt == this.completedAt &&
          other.preferredReleaseId == this.preferredReleaseId &&
          other.preferredAudioLang == this.preferredAudioLang &&
          other.preferredSubLang == this.preferredSubLang &&
          other.isDeleted == this.isDeleted &&
          other.updatedAt == this.updatedAt);
}

class EpisodeProgressTableCompanion
    extends UpdateCompanion<EpisodeProgressTableData> {
  final Value<String> episodeId;
  final Value<String> animeId;
  final Value<int> progressSeconds;
  final Value<int?> durationSeconds;
  final Value<bool> isCompleted;
  final Value<DateTime?> completedAt;
  final Value<String?> preferredReleaseId;
  final Value<String?> preferredAudioLang;
  final Value<String?> preferredSubLang;
  final Value<bool> isDeleted;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const EpisodeProgressTableCompanion({
    this.episodeId = const Value.absent(),
    this.animeId = const Value.absent(),
    this.progressSeconds = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.preferredReleaseId = const Value.absent(),
    this.preferredAudioLang = const Value.absent(),
    this.preferredSubLang = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EpisodeProgressTableCompanion.insert({
    required String episodeId,
    required String animeId,
    this.progressSeconds = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.preferredReleaseId = const Value.absent(),
    this.preferredAudioLang = const Value.absent(),
    this.preferredSubLang = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : episodeId = Value(episodeId),
       animeId = Value(animeId),
       updatedAt = Value(updatedAt);
  static Insertable<EpisodeProgressTableData> custom({
    Expression<String>? episodeId,
    Expression<String>? animeId,
    Expression<int>? progressSeconds,
    Expression<int>? durationSeconds,
    Expression<bool>? isCompleted,
    Expression<DateTime>? completedAt,
    Expression<String>? preferredReleaseId,
    Expression<String>? preferredAudioLang,
    Expression<String>? preferredSubLang,
    Expression<bool>? isDeleted,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (episodeId != null) 'episode_id': episodeId,
      if (animeId != null) 'anime_id': animeId,
      if (progressSeconds != null) 'progress_seconds': progressSeconds,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (completedAt != null) 'completed_at': completedAt,
      if (preferredReleaseId != null)
        'preferred_release_id': preferredReleaseId,
      if (preferredAudioLang != null)
        'preferred_audio_lang': preferredAudioLang,
      if (preferredSubLang != null) 'preferred_sub_lang': preferredSubLang,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EpisodeProgressTableCompanion copyWith({
    Value<String>? episodeId,
    Value<String>? animeId,
    Value<int>? progressSeconds,
    Value<int?>? durationSeconds,
    Value<bool>? isCompleted,
    Value<DateTime?>? completedAt,
    Value<String?>? preferredReleaseId,
    Value<String?>? preferredAudioLang,
    Value<String?>? preferredSubLang,
    Value<bool>? isDeleted,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return EpisodeProgressTableCompanion(
      episodeId: episodeId ?? this.episodeId,
      animeId: animeId ?? this.animeId,
      progressSeconds: progressSeconds ?? this.progressSeconds,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      preferredReleaseId: preferredReleaseId ?? this.preferredReleaseId,
      preferredAudioLang: preferredAudioLang ?? this.preferredAudioLang,
      preferredSubLang: preferredSubLang ?? this.preferredSubLang,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (animeId.present) {
      map['anime_id'] = Variable<String>(animeId.value);
    }
    if (progressSeconds.present) {
      map['progress_seconds'] = Variable<int>(progressSeconds.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (preferredReleaseId.present) {
      map['preferred_release_id'] = Variable<String>(preferredReleaseId.value);
    }
    if (preferredAudioLang.present) {
      map['preferred_audio_lang'] = Variable<String>(preferredAudioLang.value);
    }
    if (preferredSubLang.present) {
      map['preferred_sub_lang'] = Variable<String>(preferredSubLang.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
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
    return (StringBuffer('EpisodeProgressTableCompanion(')
          ..write('episodeId: $episodeId, ')
          ..write('animeId: $animeId, ')
          ..write('progressSeconds: $progressSeconds, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('preferredReleaseId: $preferredReleaseId, ')
          ..write('preferredAudioLang: $preferredAudioLang, ')
          ..write('preferredSubLang: $preferredSubLang, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTable extends SyncOutbox
    with TableInfo<$SyncOutboxTable, SyncOutboxData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<OutboxEntityType, String>
  entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<OutboxEntityType>($SyncOutboxTable.$converterentityType);
  static const VerificationMeta _entityKeyMeta = const VerificationMeta(
    'entityKey',
  );
  @override
  late final GeneratedColumn<String> entityKey = GeneratedColumn<String>(
    'entity_key',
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
  static const VerificationMeta _clientRequestIdMeta = const VerificationMeta(
    'clientRequestId',
  );
  @override
  late final GeneratedColumn<String> clientRequestId = GeneratedColumn<String>(
    'client_request_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientSessionIdMeta = const VerificationMeta(
    'clientSessionId',
  );
  @override
  late final GeneratedColumn<String> clientSessionId = GeneratedColumn<String>(
    'client_session_id',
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
    entityType,
    entityKey,
    payloadJson,
    clientRequestId,
    clientSessionId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOutboxData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_key')) {
      context.handle(
        _entityKeyMeta,
        entityKey.isAcceptableOrUnknown(data['entity_key']!, _entityKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_entityKeyMeta);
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
    if (data.containsKey('client_request_id')) {
      context.handle(
        _clientRequestIdMeta,
        clientRequestId.isAcceptableOrUnknown(
          data['client_request_id']!,
          _clientRequestIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientRequestIdMeta);
    }
    if (data.containsKey('client_session_id')) {
      context.handle(
        _clientSessionIdMeta,
        clientSessionId.isAcceptableOrUnknown(
          data['client_session_id']!,
          _clientSessionIdMeta,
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
  SyncOutboxData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityType: $SyncOutboxTable.$converterentityType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}entity_type'],
        )!,
      ),
      entityKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_key'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      clientRequestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_request_id'],
      )!,
      clientSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_session_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SyncOutboxTable createAlias(String alias) {
    return $SyncOutboxTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<OutboxEntityType, String, String>
  $converterentityType = const EnumNameConverter<OutboxEntityType>(
    OutboxEntityType.values,
  );
}

class SyncOutboxData extends DataClass implements Insertable<SyncOutboxData> {
  final int id;
  final OutboxEntityType entityType;
  final String entityKey;
  final String payloadJson;
  final String clientRequestId;
  final String? clientSessionId;
  final DateTime createdAt;
  const SyncOutboxData({
    required this.id,
    required this.entityType,
    required this.entityKey,
    required this.payloadJson,
    required this.clientRequestId,
    this.clientSessionId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['entity_type'] = Variable<String>(
        $SyncOutboxTable.$converterentityType.toSql(entityType),
      );
    }
    map['entity_key'] = Variable<String>(entityKey);
    map['payload_json'] = Variable<String>(payloadJson);
    map['client_request_id'] = Variable<String>(clientRequestId);
    if (!nullToAbsent || clientSessionId != null) {
      map['client_session_id'] = Variable<String>(clientSessionId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncOutboxCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityKey: Value(entityKey),
      payloadJson: Value(payloadJson),
      clientRequestId: Value(clientRequestId),
      clientSessionId: clientSessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(clientSessionId),
      createdAt: Value(createdAt),
    );
  }

  factory SyncOutboxData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxData(
      id: serializer.fromJson<int>(json['id']),
      entityType: $SyncOutboxTable.$converterentityType.fromJson(
        serializer.fromJson<String>(json['entityType']),
      ),
      entityKey: serializer.fromJson<String>(json['entityKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      clientRequestId: serializer.fromJson<String>(json['clientRequestId']),
      clientSessionId: serializer.fromJson<String?>(json['clientSessionId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityType': serializer.toJson<String>(
        $SyncOutboxTable.$converterentityType.toJson(entityType),
      ),
      'entityKey': serializer.toJson<String>(entityKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'clientRequestId': serializer.toJson<String>(clientRequestId),
      'clientSessionId': serializer.toJson<String?>(clientSessionId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncOutboxData copyWith({
    int? id,
    OutboxEntityType? entityType,
    String? entityKey,
    String? payloadJson,
    String? clientRequestId,
    Value<String?> clientSessionId = const Value.absent(),
    DateTime? createdAt,
  }) => SyncOutboxData(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityKey: entityKey ?? this.entityKey,
    payloadJson: payloadJson ?? this.payloadJson,
    clientRequestId: clientRequestId ?? this.clientRequestId,
    clientSessionId: clientSessionId.present
        ? clientSessionId.value
        : this.clientSessionId,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncOutboxData copyWithCompanion(SyncOutboxCompanion data) {
    return SyncOutboxData(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityKey: data.entityKey.present ? data.entityKey.value : this.entityKey,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      clientRequestId: data.clientRequestId.present
          ? data.clientRequestId.value
          : this.clientRequestId,
      clientSessionId: data.clientSessionId.present
          ? data.clientSessionId.value
          : this.clientSessionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxData(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityKey: $entityKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('clientSessionId: $clientSessionId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityKey,
    payloadJson,
    clientRequestId,
    clientSessionId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxData &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityKey == this.entityKey &&
          other.payloadJson == this.payloadJson &&
          other.clientRequestId == this.clientRequestId &&
          other.clientSessionId == this.clientSessionId &&
          other.createdAt == this.createdAt);
}

class SyncOutboxCompanion extends UpdateCompanion<SyncOutboxData> {
  final Value<int> id;
  final Value<OutboxEntityType> entityType;
  final Value<String> entityKey;
  final Value<String> payloadJson;
  final Value<String> clientRequestId;
  final Value<String?> clientSessionId;
  final Value<DateTime> createdAt;
  const SyncOutboxCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.clientRequestId = const Value.absent(),
    this.clientSessionId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncOutboxCompanion.insert({
    this.id = const Value.absent(),
    required OutboxEntityType entityType,
    required String entityKey,
    required String payloadJson,
    required String clientRequestId,
    this.clientSessionId = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : entityType = Value(entityType),
       entityKey = Value(entityKey),
       payloadJson = Value(payloadJson),
       clientRequestId = Value(clientRequestId);
  static Insertable<SyncOutboxData> custom({
    Expression<int>? id,
    Expression<String>? entityType,
    Expression<String>? entityKey,
    Expression<String>? payloadJson,
    Expression<String>? clientRequestId,
    Expression<String>? clientSessionId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityKey != null) 'entity_key': entityKey,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (clientRequestId != null) 'client_request_id': clientRequestId,
      if (clientSessionId != null) 'client_session_id': clientSessionId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncOutboxCompanion copyWith({
    Value<int>? id,
    Value<OutboxEntityType>? entityType,
    Value<String>? entityKey,
    Value<String>? payloadJson,
    Value<String>? clientRequestId,
    Value<String?>? clientSessionId,
    Value<DateTime>? createdAt,
  }) {
    return SyncOutboxCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityKey: entityKey ?? this.entityKey,
      payloadJson: payloadJson ?? this.payloadJson,
      clientRequestId: clientRequestId ?? this.clientRequestId,
      clientSessionId: clientSessionId ?? this.clientSessionId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(
        $SyncOutboxTable.$converterentityType.toSql(entityType.value),
      );
    }
    if (entityKey.present) {
      map['entity_key'] = Variable<String>(entityKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (clientRequestId.present) {
      map['client_request_id'] = Variable<String>(clientRequestId.value);
    }
    if (clientSessionId.present) {
      map['client_session_id'] = Variable<String>(clientSessionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityKey: $entityKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('clientRequestId: $clientRequestId, ')
          ..write('clientSessionId: $clientSessionId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SyncCursorTable extends SyncCursor
    with TableInfo<$SyncCursorTable, SyncCursorData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCursorTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextSyncTokenMeta = const VerificationMeta(
    'nextSyncToken',
  );
  @override
  late final GeneratedColumn<int> nextSyncToken = GeneratedColumn<int>(
    'next_sync_token',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingBatchEndMeta = const VerificationMeta(
    'pendingBatchEnd',
  );
  @override
  late final GeneratedColumn<int> pendingBatchEnd = GeneratedColumn<int>(
    'pending_batch_end',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nextSyncToken, pendingBatchEnd];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_cursor';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCursorData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('next_sync_token')) {
      context.handle(
        _nextSyncTokenMeta,
        nextSyncToken.isAcceptableOrUnknown(
          data['next_sync_token']!,
          _nextSyncTokenMeta,
        ),
      );
    }
    if (data.containsKey('pending_batch_end')) {
      context.handle(
        _pendingBatchEndMeta,
        pendingBatchEnd.isAcceptableOrUnknown(
          data['pending_batch_end']!,
          _pendingBatchEndMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncCursorData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursorData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nextSyncToken: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_sync_token'],
      ),
      pendingBatchEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pending_batch_end'],
      ),
    );
  }

  @override
  $SyncCursorTable createAlias(String alias) {
    return $SyncCursorTable(attachedDatabase, alias);
  }
}

class SyncCursorData extends DataClass implements Insertable<SyncCursorData> {
  final int id;
  final int? nextSyncToken;
  final int? pendingBatchEnd;
  const SyncCursorData({
    required this.id,
    this.nextSyncToken,
    this.pendingBatchEnd,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nextSyncToken != null) {
      map['next_sync_token'] = Variable<int>(nextSyncToken);
    }
    if (!nullToAbsent || pendingBatchEnd != null) {
      map['pending_batch_end'] = Variable<int>(pendingBatchEnd);
    }
    return map;
  }

  SyncCursorCompanion toCompanion(bool nullToAbsent) {
    return SyncCursorCompanion(
      id: Value(id),
      nextSyncToken: nextSyncToken == null && nullToAbsent
          ? const Value.absent()
          : Value(nextSyncToken),
      pendingBatchEnd: pendingBatchEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(pendingBatchEnd),
    );
  }

  factory SyncCursorData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursorData(
      id: serializer.fromJson<int>(json['id']),
      nextSyncToken: serializer.fromJson<int?>(json['nextSyncToken']),
      pendingBatchEnd: serializer.fromJson<int?>(json['pendingBatchEnd']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nextSyncToken': serializer.toJson<int?>(nextSyncToken),
      'pendingBatchEnd': serializer.toJson<int?>(pendingBatchEnd),
    };
  }

  SyncCursorData copyWith({
    int? id,
    Value<int?> nextSyncToken = const Value.absent(),
    Value<int?> pendingBatchEnd = const Value.absent(),
  }) => SyncCursorData(
    id: id ?? this.id,
    nextSyncToken: nextSyncToken.present
        ? nextSyncToken.value
        : this.nextSyncToken,
    pendingBatchEnd: pendingBatchEnd.present
        ? pendingBatchEnd.value
        : this.pendingBatchEnd,
  );
  SyncCursorData copyWithCompanion(SyncCursorCompanion data) {
    return SyncCursorData(
      id: data.id.present ? data.id.value : this.id,
      nextSyncToken: data.nextSyncToken.present
          ? data.nextSyncToken.value
          : this.nextSyncToken,
      pendingBatchEnd: data.pendingBatchEnd.present
          ? data.pendingBatchEnd.value
          : this.pendingBatchEnd,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorData(')
          ..write('id: $id, ')
          ..write('nextSyncToken: $nextSyncToken, ')
          ..write('pendingBatchEnd: $pendingBatchEnd')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nextSyncToken, pendingBatchEnd);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursorData &&
          other.id == this.id &&
          other.nextSyncToken == this.nextSyncToken &&
          other.pendingBatchEnd == this.pendingBatchEnd);
}

class SyncCursorCompanion extends UpdateCompanion<SyncCursorData> {
  final Value<int> id;
  final Value<int?> nextSyncToken;
  final Value<int?> pendingBatchEnd;
  const SyncCursorCompanion({
    this.id = const Value.absent(),
    this.nextSyncToken = const Value.absent(),
    this.pendingBatchEnd = const Value.absent(),
  });
  SyncCursorCompanion.insert({
    this.id = const Value.absent(),
    this.nextSyncToken = const Value.absent(),
    this.pendingBatchEnd = const Value.absent(),
  });
  static Insertable<SyncCursorData> custom({
    Expression<int>? id,
    Expression<int>? nextSyncToken,
    Expression<int>? pendingBatchEnd,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nextSyncToken != null) 'next_sync_token': nextSyncToken,
      if (pendingBatchEnd != null) 'pending_batch_end': pendingBatchEnd,
    });
  }

  SyncCursorCompanion copyWith({
    Value<int>? id,
    Value<int?>? nextSyncToken,
    Value<int?>? pendingBatchEnd,
  }) {
    return SyncCursorCompanion(
      id: id ?? this.id,
      nextSyncToken: nextSyncToken ?? this.nextSyncToken,
      pendingBatchEnd: pendingBatchEnd ?? this.pendingBatchEnd,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nextSyncToken.present) {
      map['next_sync_token'] = Variable<int>(nextSyncToken.value);
    }
    if (pendingBatchEnd.present) {
      map['pending_batch_end'] = Variable<int>(pendingBatchEnd.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorCompanion(')
          ..write('id: $id, ')
          ..write('nextSyncToken: $nextSyncToken, ')
          ..write('pendingBatchEnd: $pendingBatchEnd')
          ..write(')'))
        .toString();
  }
}

class $CachedAnimesTable extends CachedAnimes
    with TableInfo<$CachedAnimesTable, CachedAnime> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedAnimesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _canonicalTitleMeta = const VerificationMeta(
    'canonicalTitle',
  );
  @override
  late final GeneratedColumn<String> canonicalTitle = GeneratedColumn<String>(
    'canonical_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleRomajiMeta = const VerificationMeta(
    'titleRomaji',
  );
  @override
  late final GeneratedColumn<String> titleRomaji = GeneratedColumn<String>(
    'title_romaji',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleEnglishMeta = const VerificationMeta(
    'titleEnglish',
  );
  @override
  late final GeneratedColumn<String> titleEnglish = GeneratedColumn<String>(
    'title_english',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleNativeMeta = const VerificationMeta(
    'titleNative',
  );
  @override
  late final GeneratedColumn<String> titleNative = GeneratedColumn<String>(
    'title_native',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleFrMeta = const VerificationMeta(
    'titleFr',
  );
  @override
  late final GeneratedColumn<String> titleFr = GeneratedColumn<String>(
    'title_fr',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _synopsisMeta = const VerificationMeta(
    'synopsis',
  );
  @override
  late final GeneratedColumn<String> synopsis = GeneratedColumn<String>(
    'synopsis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverImageUrlMeta = const VerificationMeta(
    'coverImageUrl',
  );
  @override
  late final GeneratedColumn<String> coverImageUrl = GeneratedColumn<String>(
    'cover_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bannerImageUrlMeta = const VerificationMeta(
    'bannerImageUrl',
  );
  @override
  late final GeneratedColumn<String> bannerImageUrl = GeneratedColumn<String>(
    'banner_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uhdBannerUrlMeta = const VerificationMeta(
    'uhdBannerUrl',
  );
  @override
  late final GeneratedColumn<String> uhdBannerUrl = GeneratedColumn<String>(
    'uhd_banner_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoImageUrlMeta = const VerificationMeta(
    'logoImageUrl',
  );
  @override
  late final GeneratedColumn<String> logoImageUrl = GeneratedColumn<String>(
    'logo_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('tv'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('releasing'),
  );
  static const VerificationMeta _seasonYearMeta = const VerificationMeta(
    'seasonYear',
  );
  @override
  late final GeneratedColumn<int> seasonYear = GeneratedColumn<int>(
    'season_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonNameMeta = const VerificationMeta(
    'seasonName',
  );
  @override
  late final GeneratedColumn<String> seasonName = GeneratedColumn<String>(
    'season_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _averageScoreMeta = const VerificationMeta(
    'averageScore',
  );
  @override
  late final GeneratedColumn<double> averageScore = GeneratedColumn<double>(
    'average_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _externalPopularityMeta =
      const VerificationMeta('externalPopularity');
  @override
  late final GeneratedColumn<int> externalPopularity = GeneratedColumn<int>(
    'external_popularity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voteCountMeta = const VerificationMeta(
    'voteCount',
  );
  @override
  late final GeneratedColumn<int> voteCount = GeneratedColumn<int>(
    'vote_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _taglineMeta = const VerificationMeta(
    'tagline',
  );
  @override
  late final GeneratedColumn<String> tagline = GeneratedColumn<String>(
    'tagline',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _homepageMeta = const VerificationMeta(
    'homepage',
  );
  @override
  late final GeneratedColumn<String> homepage = GeneratedColumn<String>(
    'homepage',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inProductionMeta = const VerificationMeta(
    'inProduction',
  );
  @override
  late final GeneratedColumn<bool> inProduction = GeneratedColumn<bool>(
    'in_production',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_production" IN (0, 1))',
    ),
  );
  static const VerificationMeta _originalLanguageMeta = const VerificationMeta(
    'originalLanguage',
  );
  @override
  late final GeneratedColumn<String> originalLanguage = GeneratedColumn<String>(
    'original_language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originCountryCsvMeta = const VerificationMeta(
    'originCountryCsv',
  );
  @override
  late final GeneratedColumn<String> originCountryCsv = GeneratedColumn<String>(
    'origin_country_csv',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _languagesCsvMeta = const VerificationMeta(
    'languagesCsv',
  );
  @override
  late final GeneratedColumn<String> languagesCsv = GeneratedColumn<String>(
    'languages_csv',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _numberOfEpisodesMeta = const VerificationMeta(
    'numberOfEpisodes',
  );
  @override
  late final GeneratedColumn<int> numberOfEpisodes = GeneratedColumn<int>(
    'number_of_episodes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numberOfSeasonsMeta = const VerificationMeta(
    'numberOfSeasons',
  );
  @override
  late final GeneratedColumn<int> numberOfSeasons = GeneratedColumn<int>(
    'number_of_seasons',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _episodeRunTimeCsvMeta = const VerificationMeta(
    'episodeRunTimeCsv',
  );
  @override
  late final GeneratedColumn<String> episodeRunTimeCsv =
      GeneratedColumn<String>(
        'episode_run_time_csv',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _tmdbTypeMeta = const VerificationMeta(
    'tmdbType',
  );
  @override
  late final GeneratedColumn<String> tmdbType = GeneratedColumn<String>(
    'tmdb_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  @override
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastAirDateMeta = const VerificationMeta(
    'lastAirDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastAirDate = GeneratedColumn<DateTime>(
    'last_air_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextAiringAtMeta = const VerificationMeta(
    'nextAiringAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAiringAt = GeneratedColumn<DateTime>(
    'next_airing_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _networksCsvMeta = const VerificationMeta(
    'networksCsv',
  );
  @override
  late final GeneratedColumn<String> networksCsv = GeneratedColumn<String>(
    'networks_csv',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdByCsvMeta = const VerificationMeta(
    'createdByCsv',
  );
  @override
  late final GeneratedColumn<String> createdByCsv = GeneratedColumn<String>(
    'created_by_csv',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tmdbIdMeta = const VerificationMeta('tmdbId');
  @override
  late final GeneratedColumn<int> tmdbId = GeneratedColumn<int>(
    'tmdb_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _episodeCountMeta = const VerificationMeta(
    'episodeCount',
  );
  @override
  late final GeneratedColumn<int> episodeCount = GeneratedColumn<int>(
    'episode_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genresCsvMeta = const VerificationMeta(
    'genresCsv',
  );
  @override
  late final GeneratedColumn<String> genresCsv = GeneratedColumn<String>(
    'genres_csv',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    canonicalTitle,
    titleRomaji,
    titleEnglish,
    titleNative,
    titleFr,
    synopsis,
    coverImageUrl,
    bannerImageUrl,
    uhdBannerUrl,
    durationMinutes,
    logoImageUrl,
    colorHex,
    kind,
    status,
    seasonYear,
    seasonName,
    averageScore,
    externalPopularity,
    voteCount,
    tagline,
    homepage,
    inProduction,
    originalLanguage,
    originCountryCsv,
    languagesCsv,
    numberOfEpisodes,
    numberOfSeasons,
    episodeRunTimeCsv,
    tmdbType,
    mediaType,
    lastAirDate,
    nextAiringAt,
    networksCsv,
    createdByCsv,
    tmdbId,
    episodeCount,
    genresCsv,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_animes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedAnime> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('canonical_title')) {
      context.handle(
        _canonicalTitleMeta,
        canonicalTitle.isAcceptableOrUnknown(
          data['canonical_title']!,
          _canonicalTitleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_canonicalTitleMeta);
    }
    if (data.containsKey('title_romaji')) {
      context.handle(
        _titleRomajiMeta,
        titleRomaji.isAcceptableOrUnknown(
          data['title_romaji']!,
          _titleRomajiMeta,
        ),
      );
    }
    if (data.containsKey('title_english')) {
      context.handle(
        _titleEnglishMeta,
        titleEnglish.isAcceptableOrUnknown(
          data['title_english']!,
          _titleEnglishMeta,
        ),
      );
    }
    if (data.containsKey('title_native')) {
      context.handle(
        _titleNativeMeta,
        titleNative.isAcceptableOrUnknown(
          data['title_native']!,
          _titleNativeMeta,
        ),
      );
    }
    if (data.containsKey('title_fr')) {
      context.handle(
        _titleFrMeta,
        titleFr.isAcceptableOrUnknown(data['title_fr']!, _titleFrMeta),
      );
    }
    if (data.containsKey('synopsis')) {
      context.handle(
        _synopsisMeta,
        synopsis.isAcceptableOrUnknown(data['synopsis']!, _synopsisMeta),
      );
    }
    if (data.containsKey('cover_image_url')) {
      context.handle(
        _coverImageUrlMeta,
        coverImageUrl.isAcceptableOrUnknown(
          data['cover_image_url']!,
          _coverImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('banner_image_url')) {
      context.handle(
        _bannerImageUrlMeta,
        bannerImageUrl.isAcceptableOrUnknown(
          data['banner_image_url']!,
          _bannerImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('uhd_banner_url')) {
      context.handle(
        _uhdBannerUrlMeta,
        uhdBannerUrl.isAcceptableOrUnknown(
          data['uhd_banner_url']!,
          _uhdBannerUrlMeta,
        ),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('logo_image_url')) {
      context.handle(
        _logoImageUrlMeta,
        logoImageUrl.isAcceptableOrUnknown(
          data['logo_image_url']!,
          _logoImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('season_year')) {
      context.handle(
        _seasonYearMeta,
        seasonYear.isAcceptableOrUnknown(data['season_year']!, _seasonYearMeta),
      );
    }
    if (data.containsKey('season_name')) {
      context.handle(
        _seasonNameMeta,
        seasonName.isAcceptableOrUnknown(data['season_name']!, _seasonNameMeta),
      );
    }
    if (data.containsKey('average_score')) {
      context.handle(
        _averageScoreMeta,
        averageScore.isAcceptableOrUnknown(
          data['average_score']!,
          _averageScoreMeta,
        ),
      );
    }
    if (data.containsKey('external_popularity')) {
      context.handle(
        _externalPopularityMeta,
        externalPopularity.isAcceptableOrUnknown(
          data['external_popularity']!,
          _externalPopularityMeta,
        ),
      );
    }
    if (data.containsKey('vote_count')) {
      context.handle(
        _voteCountMeta,
        voteCount.isAcceptableOrUnknown(data['vote_count']!, _voteCountMeta),
      );
    }
    if (data.containsKey('tagline')) {
      context.handle(
        _taglineMeta,
        tagline.isAcceptableOrUnknown(data['tagline']!, _taglineMeta),
      );
    }
    if (data.containsKey('homepage')) {
      context.handle(
        _homepageMeta,
        homepage.isAcceptableOrUnknown(data['homepage']!, _homepageMeta),
      );
    }
    if (data.containsKey('in_production')) {
      context.handle(
        _inProductionMeta,
        inProduction.isAcceptableOrUnknown(
          data['in_production']!,
          _inProductionMeta,
        ),
      );
    }
    if (data.containsKey('original_language')) {
      context.handle(
        _originalLanguageMeta,
        originalLanguage.isAcceptableOrUnknown(
          data['original_language']!,
          _originalLanguageMeta,
        ),
      );
    }
    if (data.containsKey('origin_country_csv')) {
      context.handle(
        _originCountryCsvMeta,
        originCountryCsv.isAcceptableOrUnknown(
          data['origin_country_csv']!,
          _originCountryCsvMeta,
        ),
      );
    }
    if (data.containsKey('languages_csv')) {
      context.handle(
        _languagesCsvMeta,
        languagesCsv.isAcceptableOrUnknown(
          data['languages_csv']!,
          _languagesCsvMeta,
        ),
      );
    }
    if (data.containsKey('number_of_episodes')) {
      context.handle(
        _numberOfEpisodesMeta,
        numberOfEpisodes.isAcceptableOrUnknown(
          data['number_of_episodes']!,
          _numberOfEpisodesMeta,
        ),
      );
    }
    if (data.containsKey('number_of_seasons')) {
      context.handle(
        _numberOfSeasonsMeta,
        numberOfSeasons.isAcceptableOrUnknown(
          data['number_of_seasons']!,
          _numberOfSeasonsMeta,
        ),
      );
    }
    if (data.containsKey('episode_run_time_csv')) {
      context.handle(
        _episodeRunTimeCsvMeta,
        episodeRunTimeCsv.isAcceptableOrUnknown(
          data['episode_run_time_csv']!,
          _episodeRunTimeCsvMeta,
        ),
      );
    }
    if (data.containsKey('tmdb_type')) {
      context.handle(
        _tmdbTypeMeta,
        tmdbType.isAcceptableOrUnknown(data['tmdb_type']!, _tmdbTypeMeta),
      );
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    }
    if (data.containsKey('last_air_date')) {
      context.handle(
        _lastAirDateMeta,
        lastAirDate.isAcceptableOrUnknown(
          data['last_air_date']!,
          _lastAirDateMeta,
        ),
      );
    }
    if (data.containsKey('next_airing_at')) {
      context.handle(
        _nextAiringAtMeta,
        nextAiringAt.isAcceptableOrUnknown(
          data['next_airing_at']!,
          _nextAiringAtMeta,
        ),
      );
    }
    if (data.containsKey('networks_csv')) {
      context.handle(
        _networksCsvMeta,
        networksCsv.isAcceptableOrUnknown(
          data['networks_csv']!,
          _networksCsvMeta,
        ),
      );
    }
    if (data.containsKey('created_by_csv')) {
      context.handle(
        _createdByCsvMeta,
        createdByCsv.isAcceptableOrUnknown(
          data['created_by_csv']!,
          _createdByCsvMeta,
        ),
      );
    }
    if (data.containsKey('tmdb_id')) {
      context.handle(
        _tmdbIdMeta,
        tmdbId.isAcceptableOrUnknown(data['tmdb_id']!, _tmdbIdMeta),
      );
    }
    if (data.containsKey('episode_count')) {
      context.handle(
        _episodeCountMeta,
        episodeCount.isAcceptableOrUnknown(
          data['episode_count']!,
          _episodeCountMeta,
        ),
      );
    }
    if (data.containsKey('genres_csv')) {
      context.handle(
        _genresCsvMeta,
        genresCsv.isAcceptableOrUnknown(data['genres_csv']!, _genresCsvMeta),
      );
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedAnime map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedAnime(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      canonicalTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_title'],
      )!,
      titleRomaji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_romaji'],
      ),
      titleEnglish: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_english'],
      ),
      titleNative: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_native'],
      ),
      titleFr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_fr'],
      ),
      synopsis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}synopsis'],
      ),
      coverImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_image_url'],
      ),
      bannerImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}banner_image_url'],
      ),
      uhdBannerUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uhd_banner_url'],
      ),
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      ),
      logoImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_image_url'],
      ),
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      seasonYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}season_year'],
      ),
      seasonName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}season_name'],
      ),
      averageScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_score'],
      ),
      externalPopularity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}external_popularity'],
      ),
      voteCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vote_count'],
      ),
      tagline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tagline'],
      ),
      homepage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}homepage'],
      ),
      inProduction: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_production'],
      ),
      originalLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_language'],
      ),
      originCountryCsv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_country_csv'],
      )!,
      languagesCsv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}languages_csv'],
      )!,
      numberOfEpisodes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_episodes'],
      ),
      numberOfSeasons: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_seasons'],
      ),
      episodeRunTimeCsv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_run_time_csv'],
      )!,
      tmdbType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tmdb_type'],
      ),
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      ),
      lastAirDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_air_date'],
      ),
      nextAiringAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_airing_at'],
      ),
      networksCsv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}networks_csv'],
      )!,
      createdByCsv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_csv'],
      )!,
      tmdbId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tmdb_id'],
      ),
      episodeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}episode_count'],
      ),
      genresCsv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genres_csv'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $CachedAnimesTable createAlias(String alias) {
    return $CachedAnimesTable(attachedDatabase, alias);
  }
}

class CachedAnime extends DataClass implements Insertable<CachedAnime> {
  final String id;
  final String canonicalTitle;
  final String? titleRomaji;
  final String? titleEnglish;
  final String? titleNative;
  final String? titleFr;
  final String? synopsis;
  final String? coverImageUrl;
  final String? bannerImageUrl;
  final String? uhdBannerUrl;
  final int? durationMinutes;
  final String? logoImageUrl;
  final String? colorHex;
  final String kind;
  final String status;
  final int? seasonYear;
  final String? seasonName;
  final double? averageScore;
  final int? externalPopularity;
  final int? voteCount;
  final String? tagline;
  final String? homepage;
  final bool? inProduction;
  final String? originalLanguage;
  final String originCountryCsv;
  final String languagesCsv;
  final int? numberOfEpisodes;
  final int? numberOfSeasons;
  final String episodeRunTimeCsv;
  final String? tmdbType;
  final String? mediaType;
  final DateTime? lastAirDate;
  final DateTime? nextAiringAt;
  final String networksCsv;
  final String createdByCsv;
  final int? tmdbId;
  final int? episodeCount;

  /// Genres sérialisés — une table de jointure serait du luxe pour un cache
  /// que l'on peut vider sans conséquence.
  final String genresCsv;
  final DateTime cachedAt;
  const CachedAnime({
    required this.id,
    required this.canonicalTitle,
    this.titleRomaji,
    this.titleEnglish,
    this.titleNative,
    this.titleFr,
    this.synopsis,
    this.coverImageUrl,
    this.bannerImageUrl,
    this.uhdBannerUrl,
    this.durationMinutes,
    this.logoImageUrl,
    this.colorHex,
    required this.kind,
    required this.status,
    this.seasonYear,
    this.seasonName,
    this.averageScore,
    this.externalPopularity,
    this.voteCount,
    this.tagline,
    this.homepage,
    this.inProduction,
    this.originalLanguage,
    required this.originCountryCsv,
    required this.languagesCsv,
    this.numberOfEpisodes,
    this.numberOfSeasons,
    required this.episodeRunTimeCsv,
    this.tmdbType,
    this.mediaType,
    this.lastAirDate,
    this.nextAiringAt,
    required this.networksCsv,
    required this.createdByCsv,
    this.tmdbId,
    this.episodeCount,
    required this.genresCsv,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['canonical_title'] = Variable<String>(canonicalTitle);
    if (!nullToAbsent || titleRomaji != null) {
      map['title_romaji'] = Variable<String>(titleRomaji);
    }
    if (!nullToAbsent || titleEnglish != null) {
      map['title_english'] = Variable<String>(titleEnglish);
    }
    if (!nullToAbsent || titleNative != null) {
      map['title_native'] = Variable<String>(titleNative);
    }
    if (!nullToAbsent || titleFr != null) {
      map['title_fr'] = Variable<String>(titleFr);
    }
    if (!nullToAbsent || synopsis != null) {
      map['synopsis'] = Variable<String>(synopsis);
    }
    if (!nullToAbsent || coverImageUrl != null) {
      map['cover_image_url'] = Variable<String>(coverImageUrl);
    }
    if (!nullToAbsent || bannerImageUrl != null) {
      map['banner_image_url'] = Variable<String>(bannerImageUrl);
    }
    if (!nullToAbsent || uhdBannerUrl != null) {
      map['uhd_banner_url'] = Variable<String>(uhdBannerUrl);
    }
    if (!nullToAbsent || durationMinutes != null) {
      map['duration_minutes'] = Variable<int>(durationMinutes);
    }
    if (!nullToAbsent || logoImageUrl != null) {
      map['logo_image_url'] = Variable<String>(logoImageUrl);
    }
    if (!nullToAbsent || colorHex != null) {
      map['color_hex'] = Variable<String>(colorHex);
    }
    map['kind'] = Variable<String>(kind);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || seasonYear != null) {
      map['season_year'] = Variable<int>(seasonYear);
    }
    if (!nullToAbsent || seasonName != null) {
      map['season_name'] = Variable<String>(seasonName);
    }
    if (!nullToAbsent || averageScore != null) {
      map['average_score'] = Variable<double>(averageScore);
    }
    if (!nullToAbsent || externalPopularity != null) {
      map['external_popularity'] = Variable<int>(externalPopularity);
    }
    if (!nullToAbsent || voteCount != null) {
      map['vote_count'] = Variable<int>(voteCount);
    }
    if (!nullToAbsent || tagline != null) {
      map['tagline'] = Variable<String>(tagline);
    }
    if (!nullToAbsent || homepage != null) {
      map['homepage'] = Variable<String>(homepage);
    }
    if (!nullToAbsent || inProduction != null) {
      map['in_production'] = Variable<bool>(inProduction);
    }
    if (!nullToAbsent || originalLanguage != null) {
      map['original_language'] = Variable<String>(originalLanguage);
    }
    map['origin_country_csv'] = Variable<String>(originCountryCsv);
    map['languages_csv'] = Variable<String>(languagesCsv);
    if (!nullToAbsent || numberOfEpisodes != null) {
      map['number_of_episodes'] = Variable<int>(numberOfEpisodes);
    }
    if (!nullToAbsent || numberOfSeasons != null) {
      map['number_of_seasons'] = Variable<int>(numberOfSeasons);
    }
    map['episode_run_time_csv'] = Variable<String>(episodeRunTimeCsv);
    if (!nullToAbsent || tmdbType != null) {
      map['tmdb_type'] = Variable<String>(tmdbType);
    }
    if (!nullToAbsent || mediaType != null) {
      map['media_type'] = Variable<String>(mediaType);
    }
    if (!nullToAbsent || lastAirDate != null) {
      map['last_air_date'] = Variable<DateTime>(lastAirDate);
    }
    if (!nullToAbsent || nextAiringAt != null) {
      map['next_airing_at'] = Variable<DateTime>(nextAiringAt);
    }
    map['networks_csv'] = Variable<String>(networksCsv);
    map['created_by_csv'] = Variable<String>(createdByCsv);
    if (!nullToAbsent || tmdbId != null) {
      map['tmdb_id'] = Variable<int>(tmdbId);
    }
    if (!nullToAbsent || episodeCount != null) {
      map['episode_count'] = Variable<int>(episodeCount);
    }
    map['genres_csv'] = Variable<String>(genresCsv);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  CachedAnimesCompanion toCompanion(bool nullToAbsent) {
    return CachedAnimesCompanion(
      id: Value(id),
      canonicalTitle: Value(canonicalTitle),
      titleRomaji: titleRomaji == null && nullToAbsent
          ? const Value.absent()
          : Value(titleRomaji),
      titleEnglish: titleEnglish == null && nullToAbsent
          ? const Value.absent()
          : Value(titleEnglish),
      titleNative: titleNative == null && nullToAbsent
          ? const Value.absent()
          : Value(titleNative),
      titleFr: titleFr == null && nullToAbsent
          ? const Value.absent()
          : Value(titleFr),
      synopsis: synopsis == null && nullToAbsent
          ? const Value.absent()
          : Value(synopsis),
      coverImageUrl: coverImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(coverImageUrl),
      bannerImageUrl: bannerImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(bannerImageUrl),
      uhdBannerUrl: uhdBannerUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(uhdBannerUrl),
      durationMinutes: durationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMinutes),
      logoImageUrl: logoImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(logoImageUrl),
      colorHex: colorHex == null && nullToAbsent
          ? const Value.absent()
          : Value(colorHex),
      kind: Value(kind),
      status: Value(status),
      seasonYear: seasonYear == null && nullToAbsent
          ? const Value.absent()
          : Value(seasonYear),
      seasonName: seasonName == null && nullToAbsent
          ? const Value.absent()
          : Value(seasonName),
      averageScore: averageScore == null && nullToAbsent
          ? const Value.absent()
          : Value(averageScore),
      externalPopularity: externalPopularity == null && nullToAbsent
          ? const Value.absent()
          : Value(externalPopularity),
      voteCount: voteCount == null && nullToAbsent
          ? const Value.absent()
          : Value(voteCount),
      tagline: tagline == null && nullToAbsent
          ? const Value.absent()
          : Value(tagline),
      homepage: homepage == null && nullToAbsent
          ? const Value.absent()
          : Value(homepage),
      inProduction: inProduction == null && nullToAbsent
          ? const Value.absent()
          : Value(inProduction),
      originalLanguage: originalLanguage == null && nullToAbsent
          ? const Value.absent()
          : Value(originalLanguage),
      originCountryCsv: Value(originCountryCsv),
      languagesCsv: Value(languagesCsv),
      numberOfEpisodes: numberOfEpisodes == null && nullToAbsent
          ? const Value.absent()
          : Value(numberOfEpisodes),
      numberOfSeasons: numberOfSeasons == null && nullToAbsent
          ? const Value.absent()
          : Value(numberOfSeasons),
      episodeRunTimeCsv: Value(episodeRunTimeCsv),
      tmdbType: tmdbType == null && nullToAbsent
          ? const Value.absent()
          : Value(tmdbType),
      mediaType: mediaType == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaType),
      lastAirDate: lastAirDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAirDate),
      nextAiringAt: nextAiringAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAiringAt),
      networksCsv: Value(networksCsv),
      createdByCsv: Value(createdByCsv),
      tmdbId: tmdbId == null && nullToAbsent
          ? const Value.absent()
          : Value(tmdbId),
      episodeCount: episodeCount == null && nullToAbsent
          ? const Value.absent()
          : Value(episodeCount),
      genresCsv: Value(genresCsv),
      cachedAt: Value(cachedAt),
    );
  }

  factory CachedAnime.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedAnime(
      id: serializer.fromJson<String>(json['id']),
      canonicalTitle: serializer.fromJson<String>(json['canonicalTitle']),
      titleRomaji: serializer.fromJson<String?>(json['titleRomaji']),
      titleEnglish: serializer.fromJson<String?>(json['titleEnglish']),
      titleNative: serializer.fromJson<String?>(json['titleNative']),
      titleFr: serializer.fromJson<String?>(json['titleFr']),
      synopsis: serializer.fromJson<String?>(json['synopsis']),
      coverImageUrl: serializer.fromJson<String?>(json['coverImageUrl']),
      bannerImageUrl: serializer.fromJson<String?>(json['bannerImageUrl']),
      uhdBannerUrl: serializer.fromJson<String?>(json['uhdBannerUrl']),
      durationMinutes: serializer.fromJson<int?>(json['durationMinutes']),
      logoImageUrl: serializer.fromJson<String?>(json['logoImageUrl']),
      colorHex: serializer.fromJson<String?>(json['colorHex']),
      kind: serializer.fromJson<String>(json['kind']),
      status: serializer.fromJson<String>(json['status']),
      seasonYear: serializer.fromJson<int?>(json['seasonYear']),
      seasonName: serializer.fromJson<String?>(json['seasonName']),
      averageScore: serializer.fromJson<double?>(json['averageScore']),
      externalPopularity: serializer.fromJson<int?>(json['externalPopularity']),
      voteCount: serializer.fromJson<int?>(json['voteCount']),
      tagline: serializer.fromJson<String?>(json['tagline']),
      homepage: serializer.fromJson<String?>(json['homepage']),
      inProduction: serializer.fromJson<bool?>(json['inProduction']),
      originalLanguage: serializer.fromJson<String?>(json['originalLanguage']),
      originCountryCsv: serializer.fromJson<String>(json['originCountryCsv']),
      languagesCsv: serializer.fromJson<String>(json['languagesCsv']),
      numberOfEpisodes: serializer.fromJson<int?>(json['numberOfEpisodes']),
      numberOfSeasons: serializer.fromJson<int?>(json['numberOfSeasons']),
      episodeRunTimeCsv: serializer.fromJson<String>(json['episodeRunTimeCsv']),
      tmdbType: serializer.fromJson<String?>(json['tmdbType']),
      mediaType: serializer.fromJson<String?>(json['mediaType']),
      lastAirDate: serializer.fromJson<DateTime?>(json['lastAirDate']),
      nextAiringAt: serializer.fromJson<DateTime?>(json['nextAiringAt']),
      networksCsv: serializer.fromJson<String>(json['networksCsv']),
      createdByCsv: serializer.fromJson<String>(json['createdByCsv']),
      tmdbId: serializer.fromJson<int?>(json['tmdbId']),
      episodeCount: serializer.fromJson<int?>(json['episodeCount']),
      genresCsv: serializer.fromJson<String>(json['genresCsv']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'canonicalTitle': serializer.toJson<String>(canonicalTitle),
      'titleRomaji': serializer.toJson<String?>(titleRomaji),
      'titleEnglish': serializer.toJson<String?>(titleEnglish),
      'titleNative': serializer.toJson<String?>(titleNative),
      'titleFr': serializer.toJson<String?>(titleFr),
      'synopsis': serializer.toJson<String?>(synopsis),
      'coverImageUrl': serializer.toJson<String?>(coverImageUrl),
      'bannerImageUrl': serializer.toJson<String?>(bannerImageUrl),
      'uhdBannerUrl': serializer.toJson<String?>(uhdBannerUrl),
      'durationMinutes': serializer.toJson<int?>(durationMinutes),
      'logoImageUrl': serializer.toJson<String?>(logoImageUrl),
      'colorHex': serializer.toJson<String?>(colorHex),
      'kind': serializer.toJson<String>(kind),
      'status': serializer.toJson<String>(status),
      'seasonYear': serializer.toJson<int?>(seasonYear),
      'seasonName': serializer.toJson<String?>(seasonName),
      'averageScore': serializer.toJson<double?>(averageScore),
      'externalPopularity': serializer.toJson<int?>(externalPopularity),
      'voteCount': serializer.toJson<int?>(voteCount),
      'tagline': serializer.toJson<String?>(tagline),
      'homepage': serializer.toJson<String?>(homepage),
      'inProduction': serializer.toJson<bool?>(inProduction),
      'originalLanguage': serializer.toJson<String?>(originalLanguage),
      'originCountryCsv': serializer.toJson<String>(originCountryCsv),
      'languagesCsv': serializer.toJson<String>(languagesCsv),
      'numberOfEpisodes': serializer.toJson<int?>(numberOfEpisodes),
      'numberOfSeasons': serializer.toJson<int?>(numberOfSeasons),
      'episodeRunTimeCsv': serializer.toJson<String>(episodeRunTimeCsv),
      'tmdbType': serializer.toJson<String?>(tmdbType),
      'mediaType': serializer.toJson<String?>(mediaType),
      'lastAirDate': serializer.toJson<DateTime?>(lastAirDate),
      'nextAiringAt': serializer.toJson<DateTime?>(nextAiringAt),
      'networksCsv': serializer.toJson<String>(networksCsv),
      'createdByCsv': serializer.toJson<String>(createdByCsv),
      'tmdbId': serializer.toJson<int?>(tmdbId),
      'episodeCount': serializer.toJson<int?>(episodeCount),
      'genresCsv': serializer.toJson<String>(genresCsv),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  CachedAnime copyWith({
    String? id,
    String? canonicalTitle,
    Value<String?> titleRomaji = const Value.absent(),
    Value<String?> titleEnglish = const Value.absent(),
    Value<String?> titleNative = const Value.absent(),
    Value<String?> titleFr = const Value.absent(),
    Value<String?> synopsis = const Value.absent(),
    Value<String?> coverImageUrl = const Value.absent(),
    Value<String?> bannerImageUrl = const Value.absent(),
    Value<String?> uhdBannerUrl = const Value.absent(),
    Value<int?> durationMinutes = const Value.absent(),
    Value<String?> logoImageUrl = const Value.absent(),
    Value<String?> colorHex = const Value.absent(),
    String? kind,
    String? status,
    Value<int?> seasonYear = const Value.absent(),
    Value<String?> seasonName = const Value.absent(),
    Value<double?> averageScore = const Value.absent(),
    Value<int?> externalPopularity = const Value.absent(),
    Value<int?> voteCount = const Value.absent(),
    Value<String?> tagline = const Value.absent(),
    Value<String?> homepage = const Value.absent(),
    Value<bool?> inProduction = const Value.absent(),
    Value<String?> originalLanguage = const Value.absent(),
    String? originCountryCsv,
    String? languagesCsv,
    Value<int?> numberOfEpisodes = const Value.absent(),
    Value<int?> numberOfSeasons = const Value.absent(),
    String? episodeRunTimeCsv,
    Value<String?> tmdbType = const Value.absent(),
    Value<String?> mediaType = const Value.absent(),
    Value<DateTime?> lastAirDate = const Value.absent(),
    Value<DateTime?> nextAiringAt = const Value.absent(),
    String? networksCsv,
    String? createdByCsv,
    Value<int?> tmdbId = const Value.absent(),
    Value<int?> episodeCount = const Value.absent(),
    String? genresCsv,
    DateTime? cachedAt,
  }) => CachedAnime(
    id: id ?? this.id,
    canonicalTitle: canonicalTitle ?? this.canonicalTitle,
    titleRomaji: titleRomaji.present ? titleRomaji.value : this.titleRomaji,
    titleEnglish: titleEnglish.present ? titleEnglish.value : this.titleEnglish,
    titleNative: titleNative.present ? titleNative.value : this.titleNative,
    titleFr: titleFr.present ? titleFr.value : this.titleFr,
    synopsis: synopsis.present ? synopsis.value : this.synopsis,
    coverImageUrl: coverImageUrl.present
        ? coverImageUrl.value
        : this.coverImageUrl,
    bannerImageUrl: bannerImageUrl.present
        ? bannerImageUrl.value
        : this.bannerImageUrl,
    uhdBannerUrl: uhdBannerUrl.present ? uhdBannerUrl.value : this.uhdBannerUrl,
    durationMinutes: durationMinutes.present
        ? durationMinutes.value
        : this.durationMinutes,
    logoImageUrl: logoImageUrl.present ? logoImageUrl.value : this.logoImageUrl,
    colorHex: colorHex.present ? colorHex.value : this.colorHex,
    kind: kind ?? this.kind,
    status: status ?? this.status,
    seasonYear: seasonYear.present ? seasonYear.value : this.seasonYear,
    seasonName: seasonName.present ? seasonName.value : this.seasonName,
    averageScore: averageScore.present ? averageScore.value : this.averageScore,
    externalPopularity: externalPopularity.present
        ? externalPopularity.value
        : this.externalPopularity,
    voteCount: voteCount.present ? voteCount.value : this.voteCount,
    tagline: tagline.present ? tagline.value : this.tagline,
    homepage: homepage.present ? homepage.value : this.homepage,
    inProduction: inProduction.present ? inProduction.value : this.inProduction,
    originalLanguage: originalLanguage.present
        ? originalLanguage.value
        : this.originalLanguage,
    originCountryCsv: originCountryCsv ?? this.originCountryCsv,
    languagesCsv: languagesCsv ?? this.languagesCsv,
    numberOfEpisodes: numberOfEpisodes.present
        ? numberOfEpisodes.value
        : this.numberOfEpisodes,
    numberOfSeasons: numberOfSeasons.present
        ? numberOfSeasons.value
        : this.numberOfSeasons,
    episodeRunTimeCsv: episodeRunTimeCsv ?? this.episodeRunTimeCsv,
    tmdbType: tmdbType.present ? tmdbType.value : this.tmdbType,
    mediaType: mediaType.present ? mediaType.value : this.mediaType,
    lastAirDate: lastAirDate.present ? lastAirDate.value : this.lastAirDate,
    nextAiringAt: nextAiringAt.present ? nextAiringAt.value : this.nextAiringAt,
    networksCsv: networksCsv ?? this.networksCsv,
    createdByCsv: createdByCsv ?? this.createdByCsv,
    tmdbId: tmdbId.present ? tmdbId.value : this.tmdbId,
    episodeCount: episodeCount.present ? episodeCount.value : this.episodeCount,
    genresCsv: genresCsv ?? this.genresCsv,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  CachedAnime copyWithCompanion(CachedAnimesCompanion data) {
    return CachedAnime(
      id: data.id.present ? data.id.value : this.id,
      canonicalTitle: data.canonicalTitle.present
          ? data.canonicalTitle.value
          : this.canonicalTitle,
      titleRomaji: data.titleRomaji.present
          ? data.titleRomaji.value
          : this.titleRomaji,
      titleEnglish: data.titleEnglish.present
          ? data.titleEnglish.value
          : this.titleEnglish,
      titleNative: data.titleNative.present
          ? data.titleNative.value
          : this.titleNative,
      titleFr: data.titleFr.present ? data.titleFr.value : this.titleFr,
      synopsis: data.synopsis.present ? data.synopsis.value : this.synopsis,
      coverImageUrl: data.coverImageUrl.present
          ? data.coverImageUrl.value
          : this.coverImageUrl,
      bannerImageUrl: data.bannerImageUrl.present
          ? data.bannerImageUrl.value
          : this.bannerImageUrl,
      uhdBannerUrl: data.uhdBannerUrl.present
          ? data.uhdBannerUrl.value
          : this.uhdBannerUrl,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      logoImageUrl: data.logoImageUrl.present
          ? data.logoImageUrl.value
          : this.logoImageUrl,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      kind: data.kind.present ? data.kind.value : this.kind,
      status: data.status.present ? data.status.value : this.status,
      seasonYear: data.seasonYear.present
          ? data.seasonYear.value
          : this.seasonYear,
      seasonName: data.seasonName.present
          ? data.seasonName.value
          : this.seasonName,
      averageScore: data.averageScore.present
          ? data.averageScore.value
          : this.averageScore,
      externalPopularity: data.externalPopularity.present
          ? data.externalPopularity.value
          : this.externalPopularity,
      voteCount: data.voteCount.present ? data.voteCount.value : this.voteCount,
      tagline: data.tagline.present ? data.tagline.value : this.tagline,
      homepage: data.homepage.present ? data.homepage.value : this.homepage,
      inProduction: data.inProduction.present
          ? data.inProduction.value
          : this.inProduction,
      originalLanguage: data.originalLanguage.present
          ? data.originalLanguage.value
          : this.originalLanguage,
      originCountryCsv: data.originCountryCsv.present
          ? data.originCountryCsv.value
          : this.originCountryCsv,
      languagesCsv: data.languagesCsv.present
          ? data.languagesCsv.value
          : this.languagesCsv,
      numberOfEpisodes: data.numberOfEpisodes.present
          ? data.numberOfEpisodes.value
          : this.numberOfEpisodes,
      numberOfSeasons: data.numberOfSeasons.present
          ? data.numberOfSeasons.value
          : this.numberOfSeasons,
      episodeRunTimeCsv: data.episodeRunTimeCsv.present
          ? data.episodeRunTimeCsv.value
          : this.episodeRunTimeCsv,
      tmdbType: data.tmdbType.present ? data.tmdbType.value : this.tmdbType,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      lastAirDate: data.lastAirDate.present
          ? data.lastAirDate.value
          : this.lastAirDate,
      nextAiringAt: data.nextAiringAt.present
          ? data.nextAiringAt.value
          : this.nextAiringAt,
      networksCsv: data.networksCsv.present
          ? data.networksCsv.value
          : this.networksCsv,
      createdByCsv: data.createdByCsv.present
          ? data.createdByCsv.value
          : this.createdByCsv,
      tmdbId: data.tmdbId.present ? data.tmdbId.value : this.tmdbId,
      episodeCount: data.episodeCount.present
          ? data.episodeCount.value
          : this.episodeCount,
      genresCsv: data.genresCsv.present ? data.genresCsv.value : this.genresCsv,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedAnime(')
          ..write('id: $id, ')
          ..write('canonicalTitle: $canonicalTitle, ')
          ..write('titleRomaji: $titleRomaji, ')
          ..write('titleEnglish: $titleEnglish, ')
          ..write('titleNative: $titleNative, ')
          ..write('titleFr: $titleFr, ')
          ..write('synopsis: $synopsis, ')
          ..write('coverImageUrl: $coverImageUrl, ')
          ..write('bannerImageUrl: $bannerImageUrl, ')
          ..write('uhdBannerUrl: $uhdBannerUrl, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('logoImageUrl: $logoImageUrl, ')
          ..write('colorHex: $colorHex, ')
          ..write('kind: $kind, ')
          ..write('status: $status, ')
          ..write('seasonYear: $seasonYear, ')
          ..write('seasonName: $seasonName, ')
          ..write('averageScore: $averageScore, ')
          ..write('externalPopularity: $externalPopularity, ')
          ..write('voteCount: $voteCount, ')
          ..write('tagline: $tagline, ')
          ..write('homepage: $homepage, ')
          ..write('inProduction: $inProduction, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('originCountryCsv: $originCountryCsv, ')
          ..write('languagesCsv: $languagesCsv, ')
          ..write('numberOfEpisodes: $numberOfEpisodes, ')
          ..write('numberOfSeasons: $numberOfSeasons, ')
          ..write('episodeRunTimeCsv: $episodeRunTimeCsv, ')
          ..write('tmdbType: $tmdbType, ')
          ..write('mediaType: $mediaType, ')
          ..write('lastAirDate: $lastAirDate, ')
          ..write('nextAiringAt: $nextAiringAt, ')
          ..write('networksCsv: $networksCsv, ')
          ..write('createdByCsv: $createdByCsv, ')
          ..write('tmdbId: $tmdbId, ')
          ..write('episodeCount: $episodeCount, ')
          ..write('genresCsv: $genresCsv, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    canonicalTitle,
    titleRomaji,
    titleEnglish,
    titleNative,
    titleFr,
    synopsis,
    coverImageUrl,
    bannerImageUrl,
    uhdBannerUrl,
    durationMinutes,
    logoImageUrl,
    colorHex,
    kind,
    status,
    seasonYear,
    seasonName,
    averageScore,
    externalPopularity,
    voteCount,
    tagline,
    homepage,
    inProduction,
    originalLanguage,
    originCountryCsv,
    languagesCsv,
    numberOfEpisodes,
    numberOfSeasons,
    episodeRunTimeCsv,
    tmdbType,
    mediaType,
    lastAirDate,
    nextAiringAt,
    networksCsv,
    createdByCsv,
    tmdbId,
    episodeCount,
    genresCsv,
    cachedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedAnime &&
          other.id == this.id &&
          other.canonicalTitle == this.canonicalTitle &&
          other.titleRomaji == this.titleRomaji &&
          other.titleEnglish == this.titleEnglish &&
          other.titleNative == this.titleNative &&
          other.titleFr == this.titleFr &&
          other.synopsis == this.synopsis &&
          other.coverImageUrl == this.coverImageUrl &&
          other.bannerImageUrl == this.bannerImageUrl &&
          other.uhdBannerUrl == this.uhdBannerUrl &&
          other.durationMinutes == this.durationMinutes &&
          other.logoImageUrl == this.logoImageUrl &&
          other.colorHex == this.colorHex &&
          other.kind == this.kind &&
          other.status == this.status &&
          other.seasonYear == this.seasonYear &&
          other.seasonName == this.seasonName &&
          other.averageScore == this.averageScore &&
          other.externalPopularity == this.externalPopularity &&
          other.voteCount == this.voteCount &&
          other.tagline == this.tagline &&
          other.homepage == this.homepage &&
          other.inProduction == this.inProduction &&
          other.originalLanguage == this.originalLanguage &&
          other.originCountryCsv == this.originCountryCsv &&
          other.languagesCsv == this.languagesCsv &&
          other.numberOfEpisodes == this.numberOfEpisodes &&
          other.numberOfSeasons == this.numberOfSeasons &&
          other.episodeRunTimeCsv == this.episodeRunTimeCsv &&
          other.tmdbType == this.tmdbType &&
          other.mediaType == this.mediaType &&
          other.lastAirDate == this.lastAirDate &&
          other.nextAiringAt == this.nextAiringAt &&
          other.networksCsv == this.networksCsv &&
          other.createdByCsv == this.createdByCsv &&
          other.tmdbId == this.tmdbId &&
          other.episodeCount == this.episodeCount &&
          other.genresCsv == this.genresCsv &&
          other.cachedAt == this.cachedAt);
}

class CachedAnimesCompanion extends UpdateCompanion<CachedAnime> {
  final Value<String> id;
  final Value<String> canonicalTitle;
  final Value<String?> titleRomaji;
  final Value<String?> titleEnglish;
  final Value<String?> titleNative;
  final Value<String?> titleFr;
  final Value<String?> synopsis;
  final Value<String?> coverImageUrl;
  final Value<String?> bannerImageUrl;
  final Value<String?> uhdBannerUrl;
  final Value<int?> durationMinutes;
  final Value<String?> logoImageUrl;
  final Value<String?> colorHex;
  final Value<String> kind;
  final Value<String> status;
  final Value<int?> seasonYear;
  final Value<String?> seasonName;
  final Value<double?> averageScore;
  final Value<int?> externalPopularity;
  final Value<int?> voteCount;
  final Value<String?> tagline;
  final Value<String?> homepage;
  final Value<bool?> inProduction;
  final Value<String?> originalLanguage;
  final Value<String> originCountryCsv;
  final Value<String> languagesCsv;
  final Value<int?> numberOfEpisodes;
  final Value<int?> numberOfSeasons;
  final Value<String> episodeRunTimeCsv;
  final Value<String?> tmdbType;
  final Value<String?> mediaType;
  final Value<DateTime?> lastAirDate;
  final Value<DateTime?> nextAiringAt;
  final Value<String> networksCsv;
  final Value<String> createdByCsv;
  final Value<int?> tmdbId;
  final Value<int?> episodeCount;
  final Value<String> genresCsv;
  final Value<DateTime> cachedAt;
  final Value<int> rowid;
  const CachedAnimesCompanion({
    this.id = const Value.absent(),
    this.canonicalTitle = const Value.absent(),
    this.titleRomaji = const Value.absent(),
    this.titleEnglish = const Value.absent(),
    this.titleNative = const Value.absent(),
    this.titleFr = const Value.absent(),
    this.synopsis = const Value.absent(),
    this.coverImageUrl = const Value.absent(),
    this.bannerImageUrl = const Value.absent(),
    this.uhdBannerUrl = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.logoImageUrl = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.kind = const Value.absent(),
    this.status = const Value.absent(),
    this.seasonYear = const Value.absent(),
    this.seasonName = const Value.absent(),
    this.averageScore = const Value.absent(),
    this.externalPopularity = const Value.absent(),
    this.voteCount = const Value.absent(),
    this.tagline = const Value.absent(),
    this.homepage = const Value.absent(),
    this.inProduction = const Value.absent(),
    this.originalLanguage = const Value.absent(),
    this.originCountryCsv = const Value.absent(),
    this.languagesCsv = const Value.absent(),
    this.numberOfEpisodes = const Value.absent(),
    this.numberOfSeasons = const Value.absent(),
    this.episodeRunTimeCsv = const Value.absent(),
    this.tmdbType = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.lastAirDate = const Value.absent(),
    this.nextAiringAt = const Value.absent(),
    this.networksCsv = const Value.absent(),
    this.createdByCsv = const Value.absent(),
    this.tmdbId = const Value.absent(),
    this.episodeCount = const Value.absent(),
    this.genresCsv = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedAnimesCompanion.insert({
    required String id,
    required String canonicalTitle,
    this.titleRomaji = const Value.absent(),
    this.titleEnglish = const Value.absent(),
    this.titleNative = const Value.absent(),
    this.titleFr = const Value.absent(),
    this.synopsis = const Value.absent(),
    this.coverImageUrl = const Value.absent(),
    this.bannerImageUrl = const Value.absent(),
    this.uhdBannerUrl = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.logoImageUrl = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.kind = const Value.absent(),
    this.status = const Value.absent(),
    this.seasonYear = const Value.absent(),
    this.seasonName = const Value.absent(),
    this.averageScore = const Value.absent(),
    this.externalPopularity = const Value.absent(),
    this.voteCount = const Value.absent(),
    this.tagline = const Value.absent(),
    this.homepage = const Value.absent(),
    this.inProduction = const Value.absent(),
    this.originalLanguage = const Value.absent(),
    this.originCountryCsv = const Value.absent(),
    this.languagesCsv = const Value.absent(),
    this.numberOfEpisodes = const Value.absent(),
    this.numberOfSeasons = const Value.absent(),
    this.episodeRunTimeCsv = const Value.absent(),
    this.tmdbType = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.lastAirDate = const Value.absent(),
    this.nextAiringAt = const Value.absent(),
    this.networksCsv = const Value.absent(),
    this.createdByCsv = const Value.absent(),
    this.tmdbId = const Value.absent(),
    this.episodeCount = const Value.absent(),
    this.genresCsv = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       canonicalTitle = Value(canonicalTitle);
  static Insertable<CachedAnime> custom({
    Expression<String>? id,
    Expression<String>? canonicalTitle,
    Expression<String>? titleRomaji,
    Expression<String>? titleEnglish,
    Expression<String>? titleNative,
    Expression<String>? titleFr,
    Expression<String>? synopsis,
    Expression<String>? coverImageUrl,
    Expression<String>? bannerImageUrl,
    Expression<String>? uhdBannerUrl,
    Expression<int>? durationMinutes,
    Expression<String>? logoImageUrl,
    Expression<String>? colorHex,
    Expression<String>? kind,
    Expression<String>? status,
    Expression<int>? seasonYear,
    Expression<String>? seasonName,
    Expression<double>? averageScore,
    Expression<int>? externalPopularity,
    Expression<int>? voteCount,
    Expression<String>? tagline,
    Expression<String>? homepage,
    Expression<bool>? inProduction,
    Expression<String>? originalLanguage,
    Expression<String>? originCountryCsv,
    Expression<String>? languagesCsv,
    Expression<int>? numberOfEpisodes,
    Expression<int>? numberOfSeasons,
    Expression<String>? episodeRunTimeCsv,
    Expression<String>? tmdbType,
    Expression<String>? mediaType,
    Expression<DateTime>? lastAirDate,
    Expression<DateTime>? nextAiringAt,
    Expression<String>? networksCsv,
    Expression<String>? createdByCsv,
    Expression<int>? tmdbId,
    Expression<int>? episodeCount,
    Expression<String>? genresCsv,
    Expression<DateTime>? cachedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (canonicalTitle != null) 'canonical_title': canonicalTitle,
      if (titleRomaji != null) 'title_romaji': titleRomaji,
      if (titleEnglish != null) 'title_english': titleEnglish,
      if (titleNative != null) 'title_native': titleNative,
      if (titleFr != null) 'title_fr': titleFr,
      if (synopsis != null) 'synopsis': synopsis,
      if (coverImageUrl != null) 'cover_image_url': coverImageUrl,
      if (bannerImageUrl != null) 'banner_image_url': bannerImageUrl,
      if (uhdBannerUrl != null) 'uhd_banner_url': uhdBannerUrl,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (logoImageUrl != null) 'logo_image_url': logoImageUrl,
      if (colorHex != null) 'color_hex': colorHex,
      if (kind != null) 'kind': kind,
      if (status != null) 'status': status,
      if (seasonYear != null) 'season_year': seasonYear,
      if (seasonName != null) 'season_name': seasonName,
      if (averageScore != null) 'average_score': averageScore,
      if (externalPopularity != null) 'external_popularity': externalPopularity,
      if (voteCount != null) 'vote_count': voteCount,
      if (tagline != null) 'tagline': tagline,
      if (homepage != null) 'homepage': homepage,
      if (inProduction != null) 'in_production': inProduction,
      if (originalLanguage != null) 'original_language': originalLanguage,
      if (originCountryCsv != null) 'origin_country_csv': originCountryCsv,
      if (languagesCsv != null) 'languages_csv': languagesCsv,
      if (numberOfEpisodes != null) 'number_of_episodes': numberOfEpisodes,
      if (numberOfSeasons != null) 'number_of_seasons': numberOfSeasons,
      if (episodeRunTimeCsv != null) 'episode_run_time_csv': episodeRunTimeCsv,
      if (tmdbType != null) 'tmdb_type': tmdbType,
      if (mediaType != null) 'media_type': mediaType,
      if (lastAirDate != null) 'last_air_date': lastAirDate,
      if (nextAiringAt != null) 'next_airing_at': nextAiringAt,
      if (networksCsv != null) 'networks_csv': networksCsv,
      if (createdByCsv != null) 'created_by_csv': createdByCsv,
      if (tmdbId != null) 'tmdb_id': tmdbId,
      if (episodeCount != null) 'episode_count': episodeCount,
      if (genresCsv != null) 'genres_csv': genresCsv,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedAnimesCompanion copyWith({
    Value<String>? id,
    Value<String>? canonicalTitle,
    Value<String?>? titleRomaji,
    Value<String?>? titleEnglish,
    Value<String?>? titleNative,
    Value<String?>? titleFr,
    Value<String?>? synopsis,
    Value<String?>? coverImageUrl,
    Value<String?>? bannerImageUrl,
    Value<String?>? uhdBannerUrl,
    Value<int?>? durationMinutes,
    Value<String?>? logoImageUrl,
    Value<String?>? colorHex,
    Value<String>? kind,
    Value<String>? status,
    Value<int?>? seasonYear,
    Value<String?>? seasonName,
    Value<double?>? averageScore,
    Value<int?>? externalPopularity,
    Value<int?>? voteCount,
    Value<String?>? tagline,
    Value<String?>? homepage,
    Value<bool?>? inProduction,
    Value<String?>? originalLanguage,
    Value<String>? originCountryCsv,
    Value<String>? languagesCsv,
    Value<int?>? numberOfEpisodes,
    Value<int?>? numberOfSeasons,
    Value<String>? episodeRunTimeCsv,
    Value<String?>? tmdbType,
    Value<String?>? mediaType,
    Value<DateTime?>? lastAirDate,
    Value<DateTime?>? nextAiringAt,
    Value<String>? networksCsv,
    Value<String>? createdByCsv,
    Value<int?>? tmdbId,
    Value<int?>? episodeCount,
    Value<String>? genresCsv,
    Value<DateTime>? cachedAt,
    Value<int>? rowid,
  }) {
    return CachedAnimesCompanion(
      id: id ?? this.id,
      canonicalTitle: canonicalTitle ?? this.canonicalTitle,
      titleRomaji: titleRomaji ?? this.titleRomaji,
      titleEnglish: titleEnglish ?? this.titleEnglish,
      titleNative: titleNative ?? this.titleNative,
      titleFr: titleFr ?? this.titleFr,
      synopsis: synopsis ?? this.synopsis,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      bannerImageUrl: bannerImageUrl ?? this.bannerImageUrl,
      uhdBannerUrl: uhdBannerUrl ?? this.uhdBannerUrl,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      logoImageUrl: logoImageUrl ?? this.logoImageUrl,
      colorHex: colorHex ?? this.colorHex,
      kind: kind ?? this.kind,
      status: status ?? this.status,
      seasonYear: seasonYear ?? this.seasonYear,
      seasonName: seasonName ?? this.seasonName,
      averageScore: averageScore ?? this.averageScore,
      externalPopularity: externalPopularity ?? this.externalPopularity,
      voteCount: voteCount ?? this.voteCount,
      tagline: tagline ?? this.tagline,
      homepage: homepage ?? this.homepage,
      inProduction: inProduction ?? this.inProduction,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      originCountryCsv: originCountryCsv ?? this.originCountryCsv,
      languagesCsv: languagesCsv ?? this.languagesCsv,
      numberOfEpisodes: numberOfEpisodes ?? this.numberOfEpisodes,
      numberOfSeasons: numberOfSeasons ?? this.numberOfSeasons,
      episodeRunTimeCsv: episodeRunTimeCsv ?? this.episodeRunTimeCsv,
      tmdbType: tmdbType ?? this.tmdbType,
      mediaType: mediaType ?? this.mediaType,
      lastAirDate: lastAirDate ?? this.lastAirDate,
      nextAiringAt: nextAiringAt ?? this.nextAiringAt,
      networksCsv: networksCsv ?? this.networksCsv,
      createdByCsv: createdByCsv ?? this.createdByCsv,
      tmdbId: tmdbId ?? this.tmdbId,
      episodeCount: episodeCount ?? this.episodeCount,
      genresCsv: genresCsv ?? this.genresCsv,
      cachedAt: cachedAt ?? this.cachedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (canonicalTitle.present) {
      map['canonical_title'] = Variable<String>(canonicalTitle.value);
    }
    if (titleRomaji.present) {
      map['title_romaji'] = Variable<String>(titleRomaji.value);
    }
    if (titleEnglish.present) {
      map['title_english'] = Variable<String>(titleEnglish.value);
    }
    if (titleNative.present) {
      map['title_native'] = Variable<String>(titleNative.value);
    }
    if (titleFr.present) {
      map['title_fr'] = Variable<String>(titleFr.value);
    }
    if (synopsis.present) {
      map['synopsis'] = Variable<String>(synopsis.value);
    }
    if (coverImageUrl.present) {
      map['cover_image_url'] = Variable<String>(coverImageUrl.value);
    }
    if (bannerImageUrl.present) {
      map['banner_image_url'] = Variable<String>(bannerImageUrl.value);
    }
    if (uhdBannerUrl.present) {
      map['uhd_banner_url'] = Variable<String>(uhdBannerUrl.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (logoImageUrl.present) {
      map['logo_image_url'] = Variable<String>(logoImageUrl.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (seasonYear.present) {
      map['season_year'] = Variable<int>(seasonYear.value);
    }
    if (seasonName.present) {
      map['season_name'] = Variable<String>(seasonName.value);
    }
    if (averageScore.present) {
      map['average_score'] = Variable<double>(averageScore.value);
    }
    if (externalPopularity.present) {
      map['external_popularity'] = Variable<int>(externalPopularity.value);
    }
    if (voteCount.present) {
      map['vote_count'] = Variable<int>(voteCount.value);
    }
    if (tagline.present) {
      map['tagline'] = Variable<String>(tagline.value);
    }
    if (homepage.present) {
      map['homepage'] = Variable<String>(homepage.value);
    }
    if (inProduction.present) {
      map['in_production'] = Variable<bool>(inProduction.value);
    }
    if (originalLanguage.present) {
      map['original_language'] = Variable<String>(originalLanguage.value);
    }
    if (originCountryCsv.present) {
      map['origin_country_csv'] = Variable<String>(originCountryCsv.value);
    }
    if (languagesCsv.present) {
      map['languages_csv'] = Variable<String>(languagesCsv.value);
    }
    if (numberOfEpisodes.present) {
      map['number_of_episodes'] = Variable<int>(numberOfEpisodes.value);
    }
    if (numberOfSeasons.present) {
      map['number_of_seasons'] = Variable<int>(numberOfSeasons.value);
    }
    if (episodeRunTimeCsv.present) {
      map['episode_run_time_csv'] = Variable<String>(episodeRunTimeCsv.value);
    }
    if (tmdbType.present) {
      map['tmdb_type'] = Variable<String>(tmdbType.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (lastAirDate.present) {
      map['last_air_date'] = Variable<DateTime>(lastAirDate.value);
    }
    if (nextAiringAt.present) {
      map['next_airing_at'] = Variable<DateTime>(nextAiringAt.value);
    }
    if (networksCsv.present) {
      map['networks_csv'] = Variable<String>(networksCsv.value);
    }
    if (createdByCsv.present) {
      map['created_by_csv'] = Variable<String>(createdByCsv.value);
    }
    if (tmdbId.present) {
      map['tmdb_id'] = Variable<int>(tmdbId.value);
    }
    if (episodeCount.present) {
      map['episode_count'] = Variable<int>(episodeCount.value);
    }
    if (genresCsv.present) {
      map['genres_csv'] = Variable<String>(genresCsv.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedAnimesCompanion(')
          ..write('id: $id, ')
          ..write('canonicalTitle: $canonicalTitle, ')
          ..write('titleRomaji: $titleRomaji, ')
          ..write('titleEnglish: $titleEnglish, ')
          ..write('titleNative: $titleNative, ')
          ..write('titleFr: $titleFr, ')
          ..write('synopsis: $synopsis, ')
          ..write('coverImageUrl: $coverImageUrl, ')
          ..write('bannerImageUrl: $bannerImageUrl, ')
          ..write('uhdBannerUrl: $uhdBannerUrl, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('logoImageUrl: $logoImageUrl, ')
          ..write('colorHex: $colorHex, ')
          ..write('kind: $kind, ')
          ..write('status: $status, ')
          ..write('seasonYear: $seasonYear, ')
          ..write('seasonName: $seasonName, ')
          ..write('averageScore: $averageScore, ')
          ..write('externalPopularity: $externalPopularity, ')
          ..write('voteCount: $voteCount, ')
          ..write('tagline: $tagline, ')
          ..write('homepage: $homepage, ')
          ..write('inProduction: $inProduction, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('originCountryCsv: $originCountryCsv, ')
          ..write('languagesCsv: $languagesCsv, ')
          ..write('numberOfEpisodes: $numberOfEpisodes, ')
          ..write('numberOfSeasons: $numberOfSeasons, ')
          ..write('episodeRunTimeCsv: $episodeRunTimeCsv, ')
          ..write('tmdbType: $tmdbType, ')
          ..write('mediaType: $mediaType, ')
          ..write('lastAirDate: $lastAirDate, ')
          ..write('nextAiringAt: $nextAiringAt, ')
          ..write('networksCsv: $networksCsv, ')
          ..write('createdByCsv: $createdByCsv, ')
          ..write('tmdbId: $tmdbId, ')
          ..write('episodeCount: $episodeCount, ')
          ..write('genresCsv: $genresCsv, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedEpisodesTable extends CachedEpisodes
    with TableInfo<$CachedEpisodesTable, CachedEpisode> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedEpisodesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animeIdMeta = const VerificationMeta(
    'animeId',
  );
  @override
  late final GeneratedColumn<String> animeId = GeneratedColumn<String>(
    'anime_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seasonNumberMeta = const VerificationMeta(
    'seasonNumber',
  );
  @override
  late final GeneratedColumn<int> seasonNumber = GeneratedColumn<int>(
    'season_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _episodeNumberMeta = const VerificationMeta(
    'episodeNumber',
  );
  @override
  late final GeneratedColumn<int> episodeNumber = GeneratedColumn<int>(
    'episode_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleFrMeta = const VerificationMeta(
    'titleFr',
  );
  @override
  late final GeneratedColumn<String> titleFr = GeneratedColumn<String>(
    'title_fr',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _thumbnailUrlMeta = const VerificationMeta(
    'thumbnailUrl',
  );
  @override
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>(
    'thumbnail_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stillImageUrlMeta = const VerificationMeta(
    'stillImageUrl',
  );
  @override
  late final GeneratedColumn<String> stillImageUrl = GeneratedColumn<String>(
    'still_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _synopsisMeta = const VerificationMeta(
    'synopsis',
  );
  @override
  late final GeneratedColumn<String> synopsis = GeneratedColumn<String>(
    'synopsis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overviewMeta = const VerificationMeta(
    'overview',
  );
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
    'overview',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overviewFrMeta = const VerificationMeta(
    'overviewFr',
  );
  @override
  late final GeneratedColumn<String> overviewFr = GeneratedColumn<String>(
    'overview_fr',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tmdbVoteAverageMeta = const VerificationMeta(
    'tmdbVoteAverage',
  );
  @override
  late final GeneratedColumn<double> tmdbVoteAverage = GeneratedColumn<double>(
    'tmdb_vote_average',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tmdbVoteCountMeta = const VerificationMeta(
    'tmdbVoteCount',
  );
  @override
  late final GeneratedColumn<int> tmdbVoteCount = GeneratedColumn<int>(
    'tmdb_vote_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceCountMeta = const VerificationMeta(
    'sourceCount',
  );
  @override
  late final GeneratedColumn<int> sourceCount = GeneratedColumn<int>(
    'source_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _airDateMeta = const VerificationMeta(
    'airDate',
  );
  @override
  late final GeneratedColumn<DateTime> airDate = GeneratedColumn<DateTime>(
    'air_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    animeId,
    seasonNumber,
    episodeNumber,
    title,
    titleFr,
    thumbnailUrl,
    stillImageUrl,
    synopsis,
    overview,
    overviewFr,
    tmdbVoteAverage,
    tmdbVoteCount,
    durationSeconds,
    sourceCount,
    airDate,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_episodes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedEpisode> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('anime_id')) {
      context.handle(
        _animeIdMeta,
        animeId.isAcceptableOrUnknown(data['anime_id']!, _animeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_animeIdMeta);
    }
    if (data.containsKey('season_number')) {
      context.handle(
        _seasonNumberMeta,
        seasonNumber.isAcceptableOrUnknown(
          data['season_number']!,
          _seasonNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_seasonNumberMeta);
    }
    if (data.containsKey('episode_number')) {
      context.handle(
        _episodeNumberMeta,
        episodeNumber.isAcceptableOrUnknown(
          data['episode_number']!,
          _episodeNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_episodeNumberMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('title_fr')) {
      context.handle(
        _titleFrMeta,
        titleFr.isAcceptableOrUnknown(data['title_fr']!, _titleFrMeta),
      );
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(
        _thumbnailUrlMeta,
        thumbnailUrl.isAcceptableOrUnknown(
          data['thumbnail_url']!,
          _thumbnailUrlMeta,
        ),
      );
    }
    if (data.containsKey('still_image_url')) {
      context.handle(
        _stillImageUrlMeta,
        stillImageUrl.isAcceptableOrUnknown(
          data['still_image_url']!,
          _stillImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('synopsis')) {
      context.handle(
        _synopsisMeta,
        synopsis.isAcceptableOrUnknown(data['synopsis']!, _synopsisMeta),
      );
    }
    if (data.containsKey('overview')) {
      context.handle(
        _overviewMeta,
        overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta),
      );
    }
    if (data.containsKey('overview_fr')) {
      context.handle(
        _overviewFrMeta,
        overviewFr.isAcceptableOrUnknown(data['overview_fr']!, _overviewFrMeta),
      );
    }
    if (data.containsKey('tmdb_vote_average')) {
      context.handle(
        _tmdbVoteAverageMeta,
        tmdbVoteAverage.isAcceptableOrUnknown(
          data['tmdb_vote_average']!,
          _tmdbVoteAverageMeta,
        ),
      );
    }
    if (data.containsKey('tmdb_vote_count')) {
      context.handle(
        _tmdbVoteCountMeta,
        tmdbVoteCount.isAcceptableOrUnknown(
          data['tmdb_vote_count']!,
          _tmdbVoteCountMeta,
        ),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('source_count')) {
      context.handle(
        _sourceCountMeta,
        sourceCount.isAcceptableOrUnknown(
          data['source_count']!,
          _sourceCountMeta,
        ),
      );
    }
    if (data.containsKey('air_date')) {
      context.handle(
        _airDateMeta,
        airDate.isAcceptableOrUnknown(data['air_date']!, _airDateMeta),
      );
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedEpisode map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedEpisode(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      animeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anime_id'],
      )!,
      seasonNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}season_number'],
      )!,
      episodeNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}episode_number'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      titleFr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_fr'],
      ),
      thumbnailUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_url'],
      ),
      stillImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}still_image_url'],
      ),
      synopsis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}synopsis'],
      ),
      overview: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}overview'],
      ),
      overviewFr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}overview_fr'],
      ),
      tmdbVoteAverage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tmdb_vote_average'],
      ),
      tmdbVoteCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tmdb_vote_count'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      sourceCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_count'],
      )!,
      airDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}air_date'],
      ),
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $CachedEpisodesTable createAlias(String alias) {
    return $CachedEpisodesTable(attachedDatabase, alias);
  }
}

class CachedEpisode extends DataClass implements Insertable<CachedEpisode> {
  final String id;
  final String animeId;
  final int seasonNumber;
  final int episodeNumber;
  final String? title;
  final String? titleFr;
  final String? thumbnailUrl;
  final String? stillImageUrl;
  final String? synopsis;
  final String? overview;
  final String? overviewFr;
  final double? tmdbVoteAverage;
  final int? tmdbVoteCount;
  final int? durationSeconds;
  final int sourceCount;
  final DateTime? airDate;
  final DateTime cachedAt;
  const CachedEpisode({
    required this.id,
    required this.animeId,
    required this.seasonNumber,
    required this.episodeNumber,
    this.title,
    this.titleFr,
    this.thumbnailUrl,
    this.stillImageUrl,
    this.synopsis,
    this.overview,
    this.overviewFr,
    this.tmdbVoteAverage,
    this.tmdbVoteCount,
    this.durationSeconds,
    required this.sourceCount,
    this.airDate,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['anime_id'] = Variable<String>(animeId);
    map['season_number'] = Variable<int>(seasonNumber);
    map['episode_number'] = Variable<int>(episodeNumber);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || titleFr != null) {
      map['title_fr'] = Variable<String>(titleFr);
    }
    if (!nullToAbsent || thumbnailUrl != null) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl);
    }
    if (!nullToAbsent || stillImageUrl != null) {
      map['still_image_url'] = Variable<String>(stillImageUrl);
    }
    if (!nullToAbsent || synopsis != null) {
      map['synopsis'] = Variable<String>(synopsis);
    }
    if (!nullToAbsent || overview != null) {
      map['overview'] = Variable<String>(overview);
    }
    if (!nullToAbsent || overviewFr != null) {
      map['overview_fr'] = Variable<String>(overviewFr);
    }
    if (!nullToAbsent || tmdbVoteAverage != null) {
      map['tmdb_vote_average'] = Variable<double>(tmdbVoteAverage);
    }
    if (!nullToAbsent || tmdbVoteCount != null) {
      map['tmdb_vote_count'] = Variable<int>(tmdbVoteCount);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    map['source_count'] = Variable<int>(sourceCount);
    if (!nullToAbsent || airDate != null) {
      map['air_date'] = Variable<DateTime>(airDate);
    }
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  CachedEpisodesCompanion toCompanion(bool nullToAbsent) {
    return CachedEpisodesCompanion(
      id: Value(id),
      animeId: Value(animeId),
      seasonNumber: Value(seasonNumber),
      episodeNumber: Value(episodeNumber),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      titleFr: titleFr == null && nullToAbsent
          ? const Value.absent()
          : Value(titleFr),
      thumbnailUrl: thumbnailUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailUrl),
      stillImageUrl: stillImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(stillImageUrl),
      synopsis: synopsis == null && nullToAbsent
          ? const Value.absent()
          : Value(synopsis),
      overview: overview == null && nullToAbsent
          ? const Value.absent()
          : Value(overview),
      overviewFr: overviewFr == null && nullToAbsent
          ? const Value.absent()
          : Value(overviewFr),
      tmdbVoteAverage: tmdbVoteAverage == null && nullToAbsent
          ? const Value.absent()
          : Value(tmdbVoteAverage),
      tmdbVoteCount: tmdbVoteCount == null && nullToAbsent
          ? const Value.absent()
          : Value(tmdbVoteCount),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      sourceCount: Value(sourceCount),
      airDate: airDate == null && nullToAbsent
          ? const Value.absent()
          : Value(airDate),
      cachedAt: Value(cachedAt),
    );
  }

  factory CachedEpisode.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedEpisode(
      id: serializer.fromJson<String>(json['id']),
      animeId: serializer.fromJson<String>(json['animeId']),
      seasonNumber: serializer.fromJson<int>(json['seasonNumber']),
      episodeNumber: serializer.fromJson<int>(json['episodeNumber']),
      title: serializer.fromJson<String?>(json['title']),
      titleFr: serializer.fromJson<String?>(json['titleFr']),
      thumbnailUrl: serializer.fromJson<String?>(json['thumbnailUrl']),
      stillImageUrl: serializer.fromJson<String?>(json['stillImageUrl']),
      synopsis: serializer.fromJson<String?>(json['synopsis']),
      overview: serializer.fromJson<String?>(json['overview']),
      overviewFr: serializer.fromJson<String?>(json['overviewFr']),
      tmdbVoteAverage: serializer.fromJson<double?>(json['tmdbVoteAverage']),
      tmdbVoteCount: serializer.fromJson<int?>(json['tmdbVoteCount']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      sourceCount: serializer.fromJson<int>(json['sourceCount']),
      airDate: serializer.fromJson<DateTime?>(json['airDate']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'animeId': serializer.toJson<String>(animeId),
      'seasonNumber': serializer.toJson<int>(seasonNumber),
      'episodeNumber': serializer.toJson<int>(episodeNumber),
      'title': serializer.toJson<String?>(title),
      'titleFr': serializer.toJson<String?>(titleFr),
      'thumbnailUrl': serializer.toJson<String?>(thumbnailUrl),
      'stillImageUrl': serializer.toJson<String?>(stillImageUrl),
      'synopsis': serializer.toJson<String?>(synopsis),
      'overview': serializer.toJson<String?>(overview),
      'overviewFr': serializer.toJson<String?>(overviewFr),
      'tmdbVoteAverage': serializer.toJson<double?>(tmdbVoteAverage),
      'tmdbVoteCount': serializer.toJson<int?>(tmdbVoteCount),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'sourceCount': serializer.toJson<int>(sourceCount),
      'airDate': serializer.toJson<DateTime?>(airDate),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  CachedEpisode copyWith({
    String? id,
    String? animeId,
    int? seasonNumber,
    int? episodeNumber,
    Value<String?> title = const Value.absent(),
    Value<String?> titleFr = const Value.absent(),
    Value<String?> thumbnailUrl = const Value.absent(),
    Value<String?> stillImageUrl = const Value.absent(),
    Value<String?> synopsis = const Value.absent(),
    Value<String?> overview = const Value.absent(),
    Value<String?> overviewFr = const Value.absent(),
    Value<double?> tmdbVoteAverage = const Value.absent(),
    Value<int?> tmdbVoteCount = const Value.absent(),
    Value<int?> durationSeconds = const Value.absent(),
    int? sourceCount,
    Value<DateTime?> airDate = const Value.absent(),
    DateTime? cachedAt,
  }) => CachedEpisode(
    id: id ?? this.id,
    animeId: animeId ?? this.animeId,
    seasonNumber: seasonNumber ?? this.seasonNumber,
    episodeNumber: episodeNumber ?? this.episodeNumber,
    title: title.present ? title.value : this.title,
    titleFr: titleFr.present ? titleFr.value : this.titleFr,
    thumbnailUrl: thumbnailUrl.present ? thumbnailUrl.value : this.thumbnailUrl,
    stillImageUrl: stillImageUrl.present
        ? stillImageUrl.value
        : this.stillImageUrl,
    synopsis: synopsis.present ? synopsis.value : this.synopsis,
    overview: overview.present ? overview.value : this.overview,
    overviewFr: overviewFr.present ? overviewFr.value : this.overviewFr,
    tmdbVoteAverage: tmdbVoteAverage.present
        ? tmdbVoteAverage.value
        : this.tmdbVoteAverage,
    tmdbVoteCount: tmdbVoteCount.present
        ? tmdbVoteCount.value
        : this.tmdbVoteCount,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    sourceCount: sourceCount ?? this.sourceCount,
    airDate: airDate.present ? airDate.value : this.airDate,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  CachedEpisode copyWithCompanion(CachedEpisodesCompanion data) {
    return CachedEpisode(
      id: data.id.present ? data.id.value : this.id,
      animeId: data.animeId.present ? data.animeId.value : this.animeId,
      seasonNumber: data.seasonNumber.present
          ? data.seasonNumber.value
          : this.seasonNumber,
      episodeNumber: data.episodeNumber.present
          ? data.episodeNumber.value
          : this.episodeNumber,
      title: data.title.present ? data.title.value : this.title,
      titleFr: data.titleFr.present ? data.titleFr.value : this.titleFr,
      thumbnailUrl: data.thumbnailUrl.present
          ? data.thumbnailUrl.value
          : this.thumbnailUrl,
      stillImageUrl: data.stillImageUrl.present
          ? data.stillImageUrl.value
          : this.stillImageUrl,
      synopsis: data.synopsis.present ? data.synopsis.value : this.synopsis,
      overview: data.overview.present ? data.overview.value : this.overview,
      overviewFr: data.overviewFr.present
          ? data.overviewFr.value
          : this.overviewFr,
      tmdbVoteAverage: data.tmdbVoteAverage.present
          ? data.tmdbVoteAverage.value
          : this.tmdbVoteAverage,
      tmdbVoteCount: data.tmdbVoteCount.present
          ? data.tmdbVoteCount.value
          : this.tmdbVoteCount,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      sourceCount: data.sourceCount.present
          ? data.sourceCount.value
          : this.sourceCount,
      airDate: data.airDate.present ? data.airDate.value : this.airDate,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedEpisode(')
          ..write('id: $id, ')
          ..write('animeId: $animeId, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('episodeNumber: $episodeNumber, ')
          ..write('title: $title, ')
          ..write('titleFr: $titleFr, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('stillImageUrl: $stillImageUrl, ')
          ..write('synopsis: $synopsis, ')
          ..write('overview: $overview, ')
          ..write('overviewFr: $overviewFr, ')
          ..write('tmdbVoteAverage: $tmdbVoteAverage, ')
          ..write('tmdbVoteCount: $tmdbVoteCount, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('sourceCount: $sourceCount, ')
          ..write('airDate: $airDate, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    animeId,
    seasonNumber,
    episodeNumber,
    title,
    titleFr,
    thumbnailUrl,
    stillImageUrl,
    synopsis,
    overview,
    overviewFr,
    tmdbVoteAverage,
    tmdbVoteCount,
    durationSeconds,
    sourceCount,
    airDate,
    cachedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedEpisode &&
          other.id == this.id &&
          other.animeId == this.animeId &&
          other.seasonNumber == this.seasonNumber &&
          other.episodeNumber == this.episodeNumber &&
          other.title == this.title &&
          other.titleFr == this.titleFr &&
          other.thumbnailUrl == this.thumbnailUrl &&
          other.stillImageUrl == this.stillImageUrl &&
          other.synopsis == this.synopsis &&
          other.overview == this.overview &&
          other.overviewFr == this.overviewFr &&
          other.tmdbVoteAverage == this.tmdbVoteAverage &&
          other.tmdbVoteCount == this.tmdbVoteCount &&
          other.durationSeconds == this.durationSeconds &&
          other.sourceCount == this.sourceCount &&
          other.airDate == this.airDate &&
          other.cachedAt == this.cachedAt);
}

class CachedEpisodesCompanion extends UpdateCompanion<CachedEpisode> {
  final Value<String> id;
  final Value<String> animeId;
  final Value<int> seasonNumber;
  final Value<int> episodeNumber;
  final Value<String?> title;
  final Value<String?> titleFr;
  final Value<String?> thumbnailUrl;
  final Value<String?> stillImageUrl;
  final Value<String?> synopsis;
  final Value<String?> overview;
  final Value<String?> overviewFr;
  final Value<double?> tmdbVoteAverage;
  final Value<int?> tmdbVoteCount;
  final Value<int?> durationSeconds;
  final Value<int> sourceCount;
  final Value<DateTime?> airDate;
  final Value<DateTime> cachedAt;
  final Value<int> rowid;
  const CachedEpisodesCompanion({
    this.id = const Value.absent(),
    this.animeId = const Value.absent(),
    this.seasonNumber = const Value.absent(),
    this.episodeNumber = const Value.absent(),
    this.title = const Value.absent(),
    this.titleFr = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.stillImageUrl = const Value.absent(),
    this.synopsis = const Value.absent(),
    this.overview = const Value.absent(),
    this.overviewFr = const Value.absent(),
    this.tmdbVoteAverage = const Value.absent(),
    this.tmdbVoteCount = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.sourceCount = const Value.absent(),
    this.airDate = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedEpisodesCompanion.insert({
    required String id,
    required String animeId,
    required int seasonNumber,
    required int episodeNumber,
    this.title = const Value.absent(),
    this.titleFr = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.stillImageUrl = const Value.absent(),
    this.synopsis = const Value.absent(),
    this.overview = const Value.absent(),
    this.overviewFr = const Value.absent(),
    this.tmdbVoteAverage = const Value.absent(),
    this.tmdbVoteCount = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.sourceCount = const Value.absent(),
    this.airDate = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       animeId = Value(animeId),
       seasonNumber = Value(seasonNumber),
       episodeNumber = Value(episodeNumber);
  static Insertable<CachedEpisode> custom({
    Expression<String>? id,
    Expression<String>? animeId,
    Expression<int>? seasonNumber,
    Expression<int>? episodeNumber,
    Expression<String>? title,
    Expression<String>? titleFr,
    Expression<String>? thumbnailUrl,
    Expression<String>? stillImageUrl,
    Expression<String>? synopsis,
    Expression<String>? overview,
    Expression<String>? overviewFr,
    Expression<double>? tmdbVoteAverage,
    Expression<int>? tmdbVoteCount,
    Expression<int>? durationSeconds,
    Expression<int>? sourceCount,
    Expression<DateTime>? airDate,
    Expression<DateTime>? cachedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (animeId != null) 'anime_id': animeId,
      if (seasonNumber != null) 'season_number': seasonNumber,
      if (episodeNumber != null) 'episode_number': episodeNumber,
      if (title != null) 'title': title,
      if (titleFr != null) 'title_fr': titleFr,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (stillImageUrl != null) 'still_image_url': stillImageUrl,
      if (synopsis != null) 'synopsis': synopsis,
      if (overview != null) 'overview': overview,
      if (overviewFr != null) 'overview_fr': overviewFr,
      if (tmdbVoteAverage != null) 'tmdb_vote_average': tmdbVoteAverage,
      if (tmdbVoteCount != null) 'tmdb_vote_count': tmdbVoteCount,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (sourceCount != null) 'source_count': sourceCount,
      if (airDate != null) 'air_date': airDate,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedEpisodesCompanion copyWith({
    Value<String>? id,
    Value<String>? animeId,
    Value<int>? seasonNumber,
    Value<int>? episodeNumber,
    Value<String?>? title,
    Value<String?>? titleFr,
    Value<String?>? thumbnailUrl,
    Value<String?>? stillImageUrl,
    Value<String?>? synopsis,
    Value<String?>? overview,
    Value<String?>? overviewFr,
    Value<double?>? tmdbVoteAverage,
    Value<int?>? tmdbVoteCount,
    Value<int?>? durationSeconds,
    Value<int>? sourceCount,
    Value<DateTime?>? airDate,
    Value<DateTime>? cachedAt,
    Value<int>? rowid,
  }) {
    return CachedEpisodesCompanion(
      id: id ?? this.id,
      animeId: animeId ?? this.animeId,
      seasonNumber: seasonNumber ?? this.seasonNumber,
      episodeNumber: episodeNumber ?? this.episodeNumber,
      title: title ?? this.title,
      titleFr: titleFr ?? this.titleFr,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      stillImageUrl: stillImageUrl ?? this.stillImageUrl,
      synopsis: synopsis ?? this.synopsis,
      overview: overview ?? this.overview,
      overviewFr: overviewFr ?? this.overviewFr,
      tmdbVoteAverage: tmdbVoteAverage ?? this.tmdbVoteAverage,
      tmdbVoteCount: tmdbVoteCount ?? this.tmdbVoteCount,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      sourceCount: sourceCount ?? this.sourceCount,
      airDate: airDate ?? this.airDate,
      cachedAt: cachedAt ?? this.cachedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (animeId.present) {
      map['anime_id'] = Variable<String>(animeId.value);
    }
    if (seasonNumber.present) {
      map['season_number'] = Variable<int>(seasonNumber.value);
    }
    if (episodeNumber.present) {
      map['episode_number'] = Variable<int>(episodeNumber.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (titleFr.present) {
      map['title_fr'] = Variable<String>(titleFr.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (stillImageUrl.present) {
      map['still_image_url'] = Variable<String>(stillImageUrl.value);
    }
    if (synopsis.present) {
      map['synopsis'] = Variable<String>(synopsis.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (overviewFr.present) {
      map['overview_fr'] = Variable<String>(overviewFr.value);
    }
    if (tmdbVoteAverage.present) {
      map['tmdb_vote_average'] = Variable<double>(tmdbVoteAverage.value);
    }
    if (tmdbVoteCount.present) {
      map['tmdb_vote_count'] = Variable<int>(tmdbVoteCount.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (sourceCount.present) {
      map['source_count'] = Variable<int>(sourceCount.value);
    }
    if (airDate.present) {
      map['air_date'] = Variable<DateTime>(airDate.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedEpisodesCompanion(')
          ..write('id: $id, ')
          ..write('animeId: $animeId, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('episodeNumber: $episodeNumber, ')
          ..write('title: $title, ')
          ..write('titleFr: $titleFr, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('stillImageUrl: $stillImageUrl, ')
          ..write('synopsis: $synopsis, ')
          ..write('overview: $overview, ')
          ..write('overviewFr: $overviewFr, ')
          ..write('tmdbVoteAverage: $tmdbVoteAverage, ')
          ..write('tmdbVoteCount: $tmdbVoteCount, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('sourceCount: $sourceCount, ')
          ..write('airDate: $airDate, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedSeasonsTable extends CachedSeasons
    with TableInfo<$CachedSeasonsTable, CachedSeason> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedSeasonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _animeIdMeta = const VerificationMeta(
    'animeId',
  );
  @override
  late final GeneratedColumn<String> animeId = GeneratedColumn<String>(
    'anime_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seasonNumberMeta = const VerificationMeta(
    'seasonNumber',
  );
  @override
  late final GeneratedColumn<int> seasonNumber = GeneratedColumn<int>(
    'season_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _episodeCountMeta = const VerificationMeta(
    'episodeCount',
  );
  @override
  late final GeneratedColumn<int> episodeCount = GeneratedColumn<int>(
    'episode_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    animeId,
    seasonNumber,
    title,
    episodeCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_seasons';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedSeason> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('anime_id')) {
      context.handle(
        _animeIdMeta,
        animeId.isAcceptableOrUnknown(data['anime_id']!, _animeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_animeIdMeta);
    }
    if (data.containsKey('season_number')) {
      context.handle(
        _seasonNumberMeta,
        seasonNumber.isAcceptableOrUnknown(
          data['season_number']!,
          _seasonNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_seasonNumberMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('episode_count')) {
      context.handle(
        _episodeCountMeta,
        episodeCount.isAcceptableOrUnknown(
          data['episode_count']!,
          _episodeCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {animeId, seasonNumber};
  @override
  CachedSeason map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedSeason(
      animeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anime_id'],
      )!,
      seasonNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}season_number'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      episodeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}episode_count'],
      ),
    );
  }

  @override
  $CachedSeasonsTable createAlias(String alias) {
    return $CachedSeasonsTable(attachedDatabase, alias);
  }
}

class CachedSeason extends DataClass implements Insertable<CachedSeason> {
  final String animeId;
  final int seasonNumber;
  final String? title;
  final int? episodeCount;
  const CachedSeason({
    required this.animeId,
    required this.seasonNumber,
    this.title,
    this.episodeCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['anime_id'] = Variable<String>(animeId);
    map['season_number'] = Variable<int>(seasonNumber);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || episodeCount != null) {
      map['episode_count'] = Variable<int>(episodeCount);
    }
    return map;
  }

  CachedSeasonsCompanion toCompanion(bool nullToAbsent) {
    return CachedSeasonsCompanion(
      animeId: Value(animeId),
      seasonNumber: Value(seasonNumber),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      episodeCount: episodeCount == null && nullToAbsent
          ? const Value.absent()
          : Value(episodeCount),
    );
  }

  factory CachedSeason.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedSeason(
      animeId: serializer.fromJson<String>(json['animeId']),
      seasonNumber: serializer.fromJson<int>(json['seasonNumber']),
      title: serializer.fromJson<String?>(json['title']),
      episodeCount: serializer.fromJson<int?>(json['episodeCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'animeId': serializer.toJson<String>(animeId),
      'seasonNumber': serializer.toJson<int>(seasonNumber),
      'title': serializer.toJson<String?>(title),
      'episodeCount': serializer.toJson<int?>(episodeCount),
    };
  }

  CachedSeason copyWith({
    String? animeId,
    int? seasonNumber,
    Value<String?> title = const Value.absent(),
    Value<int?> episodeCount = const Value.absent(),
  }) => CachedSeason(
    animeId: animeId ?? this.animeId,
    seasonNumber: seasonNumber ?? this.seasonNumber,
    title: title.present ? title.value : this.title,
    episodeCount: episodeCount.present ? episodeCount.value : this.episodeCount,
  );
  CachedSeason copyWithCompanion(CachedSeasonsCompanion data) {
    return CachedSeason(
      animeId: data.animeId.present ? data.animeId.value : this.animeId,
      seasonNumber: data.seasonNumber.present
          ? data.seasonNumber.value
          : this.seasonNumber,
      title: data.title.present ? data.title.value : this.title,
      episodeCount: data.episodeCount.present
          ? data.episodeCount.value
          : this.episodeCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedSeason(')
          ..write('animeId: $animeId, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('title: $title, ')
          ..write('episodeCount: $episodeCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(animeId, seasonNumber, title, episodeCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedSeason &&
          other.animeId == this.animeId &&
          other.seasonNumber == this.seasonNumber &&
          other.title == this.title &&
          other.episodeCount == this.episodeCount);
}

class CachedSeasonsCompanion extends UpdateCompanion<CachedSeason> {
  final Value<String> animeId;
  final Value<int> seasonNumber;
  final Value<String?> title;
  final Value<int?> episodeCount;
  final Value<int> rowid;
  const CachedSeasonsCompanion({
    this.animeId = const Value.absent(),
    this.seasonNumber = const Value.absent(),
    this.title = const Value.absent(),
    this.episodeCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedSeasonsCompanion.insert({
    required String animeId,
    required int seasonNumber,
    this.title = const Value.absent(),
    this.episodeCount = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : animeId = Value(animeId),
       seasonNumber = Value(seasonNumber);
  static Insertable<CachedSeason> custom({
    Expression<String>? animeId,
    Expression<int>? seasonNumber,
    Expression<String>? title,
    Expression<int>? episodeCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (animeId != null) 'anime_id': animeId,
      if (seasonNumber != null) 'season_number': seasonNumber,
      if (title != null) 'title': title,
      if (episodeCount != null) 'episode_count': episodeCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedSeasonsCompanion copyWith({
    Value<String>? animeId,
    Value<int>? seasonNumber,
    Value<String?>? title,
    Value<int?>? episodeCount,
    Value<int>? rowid,
  }) {
    return CachedSeasonsCompanion(
      animeId: animeId ?? this.animeId,
      seasonNumber: seasonNumber ?? this.seasonNumber,
      title: title ?? this.title,
      episodeCount: episodeCount ?? this.episodeCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (animeId.present) {
      map['anime_id'] = Variable<String>(animeId.value);
    }
    if (seasonNumber.present) {
      map['season_number'] = Variable<int>(seasonNumber.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (episodeCount.present) {
      map['episode_count'] = Variable<int>(episodeCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedSeasonsCompanion(')
          ..write('animeId: $animeId, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('title: $title, ')
          ..write('episodeCount: $episodeCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedHomeSectionsTable extends CachedHomeSections
    with TableInfo<$CachedHomeSectionsTable, CachedHomeSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedHomeSectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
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
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _animeIdsCsvMeta = const VerificationMeta(
    'animeIdsCsv',
  );
  @override
  late final GeneratedColumn<String> animeIdsCsv = GeneratedColumn<String>(
    'anime_ids_csv',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    key,
    title,
    position,
    animeIdsCsv,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_home_sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedHomeSection> instance, {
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
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('anime_ids_csv')) {
      context.handle(
        _animeIdsCsvMeta,
        animeIdsCsv.isAcceptableOrUnknown(
          data['anime_ids_csv']!,
          _animeIdsCsvMeta,
        ),
      );
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  CachedHomeSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedHomeSection(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      animeIdsCsv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anime_ids_csv'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $CachedHomeSectionsTable createAlias(String alias) {
    return $CachedHomeSectionsTable(attachedDatabase, alias);
  }
}

class CachedHomeSection extends DataClass
    implements Insertable<CachedHomeSection> {
  final String key;
  final String title;
  final int position;

  /// Identifiants d'œuvres, dans l'ordre — les métadonnées sont dans
  /// [CachedAnimes].
  final String animeIdsCsv;
  final DateTime cachedAt;
  const CachedHomeSection({
    required this.key,
    required this.title,
    required this.position,
    required this.animeIdsCsv,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['title'] = Variable<String>(title);
    map['position'] = Variable<int>(position);
    map['anime_ids_csv'] = Variable<String>(animeIdsCsv);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  CachedHomeSectionsCompanion toCompanion(bool nullToAbsent) {
    return CachedHomeSectionsCompanion(
      key: Value(key),
      title: Value(title),
      position: Value(position),
      animeIdsCsv: Value(animeIdsCsv),
      cachedAt: Value(cachedAt),
    );
  }

  factory CachedHomeSection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedHomeSection(
      key: serializer.fromJson<String>(json['key']),
      title: serializer.fromJson<String>(json['title']),
      position: serializer.fromJson<int>(json['position']),
      animeIdsCsv: serializer.fromJson<String>(json['animeIdsCsv']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'title': serializer.toJson<String>(title),
      'position': serializer.toJson<int>(position),
      'animeIdsCsv': serializer.toJson<String>(animeIdsCsv),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  CachedHomeSection copyWith({
    String? key,
    String? title,
    int? position,
    String? animeIdsCsv,
    DateTime? cachedAt,
  }) => CachedHomeSection(
    key: key ?? this.key,
    title: title ?? this.title,
    position: position ?? this.position,
    animeIdsCsv: animeIdsCsv ?? this.animeIdsCsv,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  CachedHomeSection copyWithCompanion(CachedHomeSectionsCompanion data) {
    return CachedHomeSection(
      key: data.key.present ? data.key.value : this.key,
      title: data.title.present ? data.title.value : this.title,
      position: data.position.present ? data.position.value : this.position,
      animeIdsCsv: data.animeIdsCsv.present
          ? data.animeIdsCsv.value
          : this.animeIdsCsv,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedHomeSection(')
          ..write('key: $key, ')
          ..write('title: $title, ')
          ..write('position: $position, ')
          ..write('animeIdsCsv: $animeIdsCsv, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, title, position, animeIdsCsv, cachedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedHomeSection &&
          other.key == this.key &&
          other.title == this.title &&
          other.position == this.position &&
          other.animeIdsCsv == this.animeIdsCsv &&
          other.cachedAt == this.cachedAt);
}

class CachedHomeSectionsCompanion extends UpdateCompanion<CachedHomeSection> {
  final Value<String> key;
  final Value<String> title;
  final Value<int> position;
  final Value<String> animeIdsCsv;
  final Value<DateTime> cachedAt;
  final Value<int> rowid;
  const CachedHomeSectionsCompanion({
    this.key = const Value.absent(),
    this.title = const Value.absent(),
    this.position = const Value.absent(),
    this.animeIdsCsv = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedHomeSectionsCompanion.insert({
    required String key,
    required String title,
    this.position = const Value.absent(),
    this.animeIdsCsv = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       title = Value(title);
  static Insertable<CachedHomeSection> custom({
    Expression<String>? key,
    Expression<String>? title,
    Expression<int>? position,
    Expression<String>? animeIdsCsv,
    Expression<DateTime>? cachedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (title != null) 'title': title,
      if (position != null) 'position': position,
      if (animeIdsCsv != null) 'anime_ids_csv': animeIdsCsv,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedHomeSectionsCompanion copyWith({
    Value<String>? key,
    Value<String>? title,
    Value<int>? position,
    Value<String>? animeIdsCsv,
    Value<DateTime>? cachedAt,
    Value<int>? rowid,
  }) {
    return CachedHomeSectionsCompanion(
      key: key ?? this.key,
      title: title ?? this.title,
      position: position ?? this.position,
      animeIdsCsv: animeIdsCsv ?? this.animeIdsCsv,
      cachedAt: cachedAt ?? this.cachedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (animeIdsCsv.present) {
      map['anime_ids_csv'] = Variable<String>(animeIdsCsv.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedHomeSectionsCompanion(')
          ..write('key: $key, ')
          ..write('title: $title, ')
          ..write('position: $position, ')
          ..write('animeIdsCsv: $animeIdsCsv, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AnimeStatesTable animeStates = $AnimeStatesTable(this);
  late final $EpisodeProgressTableTable episodeProgressTable =
      $EpisodeProgressTableTable(this);
  late final $SyncOutboxTable syncOutbox = $SyncOutboxTable(this);
  late final $SyncCursorTable syncCursor = $SyncCursorTable(this);
  late final $CachedAnimesTable cachedAnimes = $CachedAnimesTable(this);
  late final $CachedEpisodesTable cachedEpisodes = $CachedEpisodesTable(this);
  late final $CachedSeasonsTable cachedSeasons = $CachedSeasonsTable(this);
  late final $CachedHomeSectionsTable cachedHomeSections =
      $CachedHomeSectionsTable(this);
  late final AnimeStateDao animeStateDao = AnimeStateDao(this as AppDatabase);
  late final EpisodeProgressDao episodeProgressDao = EpisodeProgressDao(
    this as AppDatabase,
  );
  late final SyncOutboxDao syncOutboxDao = SyncOutboxDao(this as AppDatabase);
  late final CatalogCacheDao catalogCacheDao = CatalogCacheDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    animeStates,
    episodeProgressTable,
    syncOutbox,
    syncCursor,
    cachedAnimes,
    cachedEpisodes,
    cachedSeasons,
    cachedHomeSections,
  ];
}

typedef $$AnimeStatesTableCreateCompanionBuilder =
    AnimeStatesCompanion Function({
      required String animeId,
      required String status,
      Value<int> totalWatchTimeSeconds,
      Value<int> episodesWatched,
      Value<int?> score,
      Value<bool> isFavorite,
      Value<String?> notes,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<bool> isDeleted,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AnimeStatesTableUpdateCompanionBuilder =
    AnimeStatesCompanion Function({
      Value<String> animeId,
      Value<String> status,
      Value<int> totalWatchTimeSeconds,
      Value<int> episodesWatched,
      Value<int?> score,
      Value<bool> isFavorite,
      Value<String?> notes,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<bool> isDeleted,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AnimeStatesTableFilterComposer
    extends Composer<_$AppDatabase, $AnimeStatesTable> {
  $$AnimeStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalWatchTimeSeconds => $composableBuilder(
    column: $table.totalWatchTimeSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get episodesWatched => $composableBuilder(
    column: $table.episodesWatched,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnimeStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $AnimeStatesTable> {
  $$AnimeStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalWatchTimeSeconds => $composableBuilder(
    column: $table.totalWatchTimeSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get episodesWatched => $composableBuilder(
    column: $table.episodesWatched,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnimeStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnimeStatesTable> {
  $$AnimeStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get animeId =>
      $composableBuilder(column: $table.animeId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get totalWatchTimeSeconds => $composableBuilder(
    column: $table.totalWatchTimeSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get episodesWatched => $composableBuilder(
    column: $table.episodesWatched,
    builder: (column) => column,
  );

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AnimeStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnimeStatesTable,
          AnimeState,
          $$AnimeStatesTableFilterComposer,
          $$AnimeStatesTableOrderingComposer,
          $$AnimeStatesTableAnnotationComposer,
          $$AnimeStatesTableCreateCompanionBuilder,
          $$AnimeStatesTableUpdateCompanionBuilder,
          (
            AnimeState,
            BaseReferences<_$AppDatabase, $AnimeStatesTable, AnimeState>,
          ),
          AnimeState,
          PrefetchHooks Function()
        > {
  $$AnimeStatesTableTableManager(_$AppDatabase db, $AnimeStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnimeStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnimeStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnimeStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> animeId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> totalWatchTimeSeconds = const Value.absent(),
                Value<int> episodesWatched = const Value.absent(),
                Value<int?> score = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnimeStatesCompanion(
                animeId: animeId,
                status: status,
                totalWatchTimeSeconds: totalWatchTimeSeconds,
                episodesWatched: episodesWatched,
                score: score,
                isFavorite: isFavorite,
                notes: notes,
                startedAt: startedAt,
                completedAt: completedAt,
                isDeleted: isDeleted,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String animeId,
                required String status,
                Value<int> totalWatchTimeSeconds = const Value.absent(),
                Value<int> episodesWatched = const Value.absent(),
                Value<int?> score = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AnimeStatesCompanion.insert(
                animeId: animeId,
                status: status,
                totalWatchTimeSeconds: totalWatchTimeSeconds,
                episodesWatched: episodesWatched,
                score: score,
                isFavorite: isFavorite,
                notes: notes,
                startedAt: startedAt,
                completedAt: completedAt,
                isDeleted: isDeleted,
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

typedef $$AnimeStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnimeStatesTable,
      AnimeState,
      $$AnimeStatesTableFilterComposer,
      $$AnimeStatesTableOrderingComposer,
      $$AnimeStatesTableAnnotationComposer,
      $$AnimeStatesTableCreateCompanionBuilder,
      $$AnimeStatesTableUpdateCompanionBuilder,
      (
        AnimeState,
        BaseReferences<_$AppDatabase, $AnimeStatesTable, AnimeState>,
      ),
      AnimeState,
      PrefetchHooks Function()
    >;
typedef $$EpisodeProgressTableTableCreateCompanionBuilder =
    EpisodeProgressTableCompanion Function({
      required String episodeId,
      required String animeId,
      Value<int> progressSeconds,
      Value<int?> durationSeconds,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
      Value<String?> preferredReleaseId,
      Value<String?> preferredAudioLang,
      Value<String?> preferredSubLang,
      Value<bool> isDeleted,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$EpisodeProgressTableTableUpdateCompanionBuilder =
    EpisodeProgressTableCompanion Function({
      Value<String> episodeId,
      Value<String> animeId,
      Value<int> progressSeconds,
      Value<int?> durationSeconds,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
      Value<String?> preferredReleaseId,
      Value<String?> preferredAudioLang,
      Value<String?> preferredSubLang,
      Value<bool> isDeleted,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$EpisodeProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $EpisodeProgressTableTable> {
  $$EpisodeProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get progressSeconds => $composableBuilder(
    column: $table.progressSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredReleaseId => $composableBuilder(
    column: $table.preferredReleaseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredAudioLang => $composableBuilder(
    column: $table.preferredAudioLang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredSubLang => $composableBuilder(
    column: $table.preferredSubLang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EpisodeProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EpisodeProgressTableTable> {
  $$EpisodeProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get progressSeconds => $composableBuilder(
    column: $table.progressSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredReleaseId => $composableBuilder(
    column: $table.preferredReleaseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredAudioLang => $composableBuilder(
    column: $table.preferredAudioLang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredSubLang => $composableBuilder(
    column: $table.preferredSubLang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EpisodeProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EpisodeProgressTableTable> {
  $$EpisodeProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get episodeId =>
      $composableBuilder(column: $table.episodeId, builder: (column) => column);

  GeneratedColumn<String> get animeId =>
      $composableBuilder(column: $table.animeId, builder: (column) => column);

  GeneratedColumn<int> get progressSeconds => $composableBuilder(
    column: $table.progressSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredReleaseId => $composableBuilder(
    column: $table.preferredReleaseId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredAudioLang => $composableBuilder(
    column: $table.preferredAudioLang,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredSubLang => $composableBuilder(
    column: $table.preferredSubLang,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$EpisodeProgressTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EpisodeProgressTableTable,
          EpisodeProgressTableData,
          $$EpisodeProgressTableTableFilterComposer,
          $$EpisodeProgressTableTableOrderingComposer,
          $$EpisodeProgressTableTableAnnotationComposer,
          $$EpisodeProgressTableTableCreateCompanionBuilder,
          $$EpisodeProgressTableTableUpdateCompanionBuilder,
          (
            EpisodeProgressTableData,
            BaseReferences<
              _$AppDatabase,
              $EpisodeProgressTableTable,
              EpisodeProgressTableData
            >,
          ),
          EpisodeProgressTableData,
          PrefetchHooks Function()
        > {
  $$EpisodeProgressTableTableTableManager(
    _$AppDatabase db,
    $EpisodeProgressTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpisodeProgressTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EpisodeProgressTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EpisodeProgressTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> episodeId = const Value.absent(),
                Value<String> animeId = const Value.absent(),
                Value<int> progressSeconds = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> preferredReleaseId = const Value.absent(),
                Value<String?> preferredAudioLang = const Value.absent(),
                Value<String?> preferredSubLang = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpisodeProgressTableCompanion(
                episodeId: episodeId,
                animeId: animeId,
                progressSeconds: progressSeconds,
                durationSeconds: durationSeconds,
                isCompleted: isCompleted,
                completedAt: completedAt,
                preferredReleaseId: preferredReleaseId,
                preferredAudioLang: preferredAudioLang,
                preferredSubLang: preferredSubLang,
                isDeleted: isDeleted,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String episodeId,
                required String animeId,
                Value<int> progressSeconds = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> preferredReleaseId = const Value.absent(),
                Value<String?> preferredAudioLang = const Value.absent(),
                Value<String?> preferredSubLang = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EpisodeProgressTableCompanion.insert(
                episodeId: episodeId,
                animeId: animeId,
                progressSeconds: progressSeconds,
                durationSeconds: durationSeconds,
                isCompleted: isCompleted,
                completedAt: completedAt,
                preferredReleaseId: preferredReleaseId,
                preferredAudioLang: preferredAudioLang,
                preferredSubLang: preferredSubLang,
                isDeleted: isDeleted,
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

typedef $$EpisodeProgressTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EpisodeProgressTableTable,
      EpisodeProgressTableData,
      $$EpisodeProgressTableTableFilterComposer,
      $$EpisodeProgressTableTableOrderingComposer,
      $$EpisodeProgressTableTableAnnotationComposer,
      $$EpisodeProgressTableTableCreateCompanionBuilder,
      $$EpisodeProgressTableTableUpdateCompanionBuilder,
      (
        EpisodeProgressTableData,
        BaseReferences<
          _$AppDatabase,
          $EpisodeProgressTableTable,
          EpisodeProgressTableData
        >,
      ),
      EpisodeProgressTableData,
      PrefetchHooks Function()
    >;
typedef $$SyncOutboxTableCreateCompanionBuilder = SyncOutboxCompanion Function({
  Value<int> id,
  required OutboxEntityType entityType,
  required String entityKey,
  required String payloadJson,
  required String clientRequestId,
  Value<String?> clientSessionId,
  Value<DateTime> createdAt,
});
typedef $$SyncOutboxTableUpdateCompanionBuilder = SyncOutboxCompanion Function({
  Value<int> id,
  Value<OutboxEntityType> entityType,
  Value<String> entityKey,
  Value<String> payloadJson,
  Value<String> clientRequestId,
  Value<String?> clientSessionId,
  Value<DateTime> createdAt,
});

class $$SyncOutboxTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableFilterComposer({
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

  ColumnWithTypeConverterFilters<OutboxEntityType, OutboxEntityType, String>
  get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get entityKey => $composableBuilder(
    column: $table.entityKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientRequestId => $composableBuilder(
    column: $table.clientRequestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncOutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableOrderingComposer({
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

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityKey => $composableBuilder(
    column: $table.entityKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientRequestId => $composableBuilder(
    column: $table.clientRequestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncOutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<OutboxEntityType, String> get entityType =>
      $composableBuilder(
        column: $table.entityType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get entityKey =>
      $composableBuilder(column: $table.entityKey, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientRequestId => $composableBuilder(
    column: $table.clientRequestId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncOutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncOutboxTable,
          SyncOutboxData,
          $$SyncOutboxTableFilterComposer,
          $$SyncOutboxTableOrderingComposer,
          $$SyncOutboxTableAnnotationComposer,
          $$SyncOutboxTableCreateCompanionBuilder,
          $$SyncOutboxTableUpdateCompanionBuilder,
          (
            SyncOutboxData,
            BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxData>,
          ),
          SyncOutboxData,
          PrefetchHooks Function()
        > {
  $$SyncOutboxTableTableManager(_$AppDatabase db, $SyncOutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<OutboxEntityType> entityType = const Value.absent(),
                Value<String> entityKey = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> clientRequestId = const Value.absent(),
                Value<String?> clientSessionId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncOutboxCompanion(
                id: id,
                entityType: entityType,
                entityKey: entityKey,
                payloadJson: payloadJson,
                clientRequestId: clientRequestId,
                clientSessionId: clientSessionId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required OutboxEntityType entityType,
                required String entityKey,
                required String payloadJson,
                required String clientRequestId,
                Value<String?> clientSessionId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncOutboxCompanion.insert(
                id: id,
                entityType: entityType,
                entityKey: entityKey,
                payloadJson: payloadJson,
                clientRequestId: clientRequestId,
                clientSessionId: clientSessionId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncOutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncOutboxTable,
      SyncOutboxData,
      $$SyncOutboxTableFilterComposer,
      $$SyncOutboxTableOrderingComposer,
      $$SyncOutboxTableAnnotationComposer,
      $$SyncOutboxTableCreateCompanionBuilder,
      $$SyncOutboxTableUpdateCompanionBuilder,
      (
        SyncOutboxData,
        BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxData>,
      ),
      SyncOutboxData,
      PrefetchHooks Function()
    >;
typedef $$SyncCursorTableCreateCompanionBuilder = SyncCursorCompanion Function({
  Value<int> id,
  Value<int?> nextSyncToken,
  Value<int?> pendingBatchEnd,
});
typedef $$SyncCursorTableUpdateCompanionBuilder = SyncCursorCompanion Function({
  Value<int> id,
  Value<int?> nextSyncToken,
  Value<int?> pendingBatchEnd,
});

class $$SyncCursorTableFilterComposer
    extends Composer<_$AppDatabase, $SyncCursorTable> {
  $$SyncCursorTableFilterComposer({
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

  ColumnFilters<int> get nextSyncToken => $composableBuilder(
    column: $table.nextSyncToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendingBatchEnd => $composableBuilder(
    column: $table.pendingBatchEnd,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncCursorTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncCursorTable> {
  $$SyncCursorTableOrderingComposer({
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

  ColumnOrderings<int> get nextSyncToken => $composableBuilder(
    column: $table.nextSyncToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendingBatchEnd => $composableBuilder(
    column: $table.pendingBatchEnd,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncCursorTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncCursorTable> {
  $$SyncCursorTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get nextSyncToken => $composableBuilder(
    column: $table.nextSyncToken,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pendingBatchEnd => $composableBuilder(
    column: $table.pendingBatchEnd,
    builder: (column) => column,
  );
}

class $$SyncCursorTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncCursorTable,
          SyncCursorData,
          $$SyncCursorTableFilterComposer,
          $$SyncCursorTableOrderingComposer,
          $$SyncCursorTableAnnotationComposer,
          $$SyncCursorTableCreateCompanionBuilder,
          $$SyncCursorTableUpdateCompanionBuilder,
          (
            SyncCursorData,
            BaseReferences<_$AppDatabase, $SyncCursorTable, SyncCursorData>,
          ),
          SyncCursorData,
          PrefetchHooks Function()
        > {
  $$SyncCursorTableTableManager(_$AppDatabase db, $SyncCursorTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncCursorTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncCursorTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncCursorTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> nextSyncToken = const Value.absent(),
                Value<int?> pendingBatchEnd = const Value.absent(),
              }) => SyncCursorCompanion(
                id: id,
                nextSyncToken: nextSyncToken,
                pendingBatchEnd: pendingBatchEnd,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> nextSyncToken = const Value.absent(),
                Value<int?> pendingBatchEnd = const Value.absent(),
              }) => SyncCursorCompanion.insert(
                id: id,
                nextSyncToken: nextSyncToken,
                pendingBatchEnd: pendingBatchEnd,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCursorTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncCursorTable,
      SyncCursorData,
      $$SyncCursorTableFilterComposer,
      $$SyncCursorTableOrderingComposer,
      $$SyncCursorTableAnnotationComposer,
      $$SyncCursorTableCreateCompanionBuilder,
      $$SyncCursorTableUpdateCompanionBuilder,
      (
        SyncCursorData,
        BaseReferences<_$AppDatabase, $SyncCursorTable, SyncCursorData>,
      ),
      SyncCursorData,
      PrefetchHooks Function()
    >;
typedef $$CachedAnimesTableCreateCompanionBuilder =
    CachedAnimesCompanion Function({
      required String id,
      required String canonicalTitle,
      Value<String?> titleRomaji,
      Value<String?> titleEnglish,
      Value<String?> titleNative,
      Value<String?> titleFr,
      Value<String?> synopsis,
      Value<String?> coverImageUrl,
      Value<String?> bannerImageUrl,
      Value<String?> uhdBannerUrl,
      Value<int?> durationMinutes,
      Value<String?> logoImageUrl,
      Value<String?> colorHex,
      Value<String> kind,
      Value<String> status,
      Value<int?> seasonYear,
      Value<String?> seasonName,
      Value<double?> averageScore,
      Value<int?> externalPopularity,
      Value<int?> voteCount,
      Value<String?> tagline,
      Value<String?> homepage,
      Value<bool?> inProduction,
      Value<String?> originalLanguage,
      Value<String> originCountryCsv,
      Value<String> languagesCsv,
      Value<int?> numberOfEpisodes,
      Value<int?> numberOfSeasons,
      Value<String> episodeRunTimeCsv,
      Value<String?> tmdbType,
      Value<String?> mediaType,
      Value<DateTime?> lastAirDate,
      Value<DateTime?> nextAiringAt,
      Value<String> networksCsv,
      Value<String> createdByCsv,
      Value<int?> tmdbId,
      Value<int?> episodeCount,
      Value<String> genresCsv,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });
typedef $$CachedAnimesTableUpdateCompanionBuilder =
    CachedAnimesCompanion Function({
      Value<String> id,
      Value<String> canonicalTitle,
      Value<String?> titleRomaji,
      Value<String?> titleEnglish,
      Value<String?> titleNative,
      Value<String?> titleFr,
      Value<String?> synopsis,
      Value<String?> coverImageUrl,
      Value<String?> bannerImageUrl,
      Value<String?> uhdBannerUrl,
      Value<int?> durationMinutes,
      Value<String?> logoImageUrl,
      Value<String?> colorHex,
      Value<String> kind,
      Value<String> status,
      Value<int?> seasonYear,
      Value<String?> seasonName,
      Value<double?> averageScore,
      Value<int?> externalPopularity,
      Value<int?> voteCount,
      Value<String?> tagline,
      Value<String?> homepage,
      Value<bool?> inProduction,
      Value<String?> originalLanguage,
      Value<String> originCountryCsv,
      Value<String> languagesCsv,
      Value<int?> numberOfEpisodes,
      Value<int?> numberOfSeasons,
      Value<String> episodeRunTimeCsv,
      Value<String?> tmdbType,
      Value<String?> mediaType,
      Value<DateTime?> lastAirDate,
      Value<DateTime?> nextAiringAt,
      Value<String> networksCsv,
      Value<String> createdByCsv,
      Value<int?> tmdbId,
      Value<int?> episodeCount,
      Value<String> genresCsv,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });

class $$CachedAnimesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedAnimesTable> {
  $$CachedAnimesTableFilterComposer({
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

  ColumnFilters<String> get canonicalTitle => $composableBuilder(
    column: $table.canonicalTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleRomaji => $composableBuilder(
    column: $table.titleRomaji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleEnglish => $composableBuilder(
    column: $table.titleEnglish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleNative => $composableBuilder(
    column: $table.titleNative,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleFr => $composableBuilder(
    column: $table.titleFr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get synopsis => $composableBuilder(
    column: $table.synopsis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bannerImageUrl => $composableBuilder(
    column: $table.bannerImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uhdBannerUrl => $composableBuilder(
    column: $table.uhdBannerUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoImageUrl => $composableBuilder(
    column: $table.logoImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seasonYear => $composableBuilder(
    column: $table.seasonYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seasonName => $composableBuilder(
    column: $table.seasonName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averageScore => $composableBuilder(
    column: $table.averageScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get externalPopularity => $composableBuilder(
    column: $table.externalPopularity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voteCount => $composableBuilder(
    column: $table.voteCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagline => $composableBuilder(
    column: $table.tagline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get homepage => $composableBuilder(
    column: $table.homepage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inProduction => $composableBuilder(
    column: $table.inProduction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originCountryCsv => $composableBuilder(
    column: $table.originCountryCsv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languagesCsv => $composableBuilder(
    column: $table.languagesCsv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfEpisodes => $composableBuilder(
    column: $table.numberOfEpisodes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfSeasons => $composableBuilder(
    column: $table.numberOfSeasons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get episodeRunTimeCsv => $composableBuilder(
    column: $table.episodeRunTimeCsv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tmdbType => $composableBuilder(
    column: $table.tmdbType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastAirDate => $composableBuilder(
    column: $table.lastAirDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAiringAt => $composableBuilder(
    column: $table.nextAiringAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get networksCsv => $composableBuilder(
    column: $table.networksCsv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdByCsv => $composableBuilder(
    column: $table.createdByCsv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tmdbId => $composableBuilder(
    column: $table.tmdbId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get episodeCount => $composableBuilder(
    column: $table.episodeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genresCsv => $composableBuilder(
    column: $table.genresCsv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedAnimesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedAnimesTable> {
  $$CachedAnimesTableOrderingComposer({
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

  ColumnOrderings<String> get canonicalTitle => $composableBuilder(
    column: $table.canonicalTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleRomaji => $composableBuilder(
    column: $table.titleRomaji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleEnglish => $composableBuilder(
    column: $table.titleEnglish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleNative => $composableBuilder(
    column: $table.titleNative,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleFr => $composableBuilder(
    column: $table.titleFr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get synopsis => $composableBuilder(
    column: $table.synopsis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bannerImageUrl => $composableBuilder(
    column: $table.bannerImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uhdBannerUrl => $composableBuilder(
    column: $table.uhdBannerUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoImageUrl => $composableBuilder(
    column: $table.logoImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seasonYear => $composableBuilder(
    column: $table.seasonYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seasonName => $composableBuilder(
    column: $table.seasonName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averageScore => $composableBuilder(
    column: $table.averageScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get externalPopularity => $composableBuilder(
    column: $table.externalPopularity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voteCount => $composableBuilder(
    column: $table.voteCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagline => $composableBuilder(
    column: $table.tagline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homepage => $composableBuilder(
    column: $table.homepage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inProduction => $composableBuilder(
    column: $table.inProduction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originCountryCsv => $composableBuilder(
    column: $table.originCountryCsv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languagesCsv => $composableBuilder(
    column: $table.languagesCsv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfEpisodes => $composableBuilder(
    column: $table.numberOfEpisodes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfSeasons => $composableBuilder(
    column: $table.numberOfSeasons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get episodeRunTimeCsv => $composableBuilder(
    column: $table.episodeRunTimeCsv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tmdbType => $composableBuilder(
    column: $table.tmdbType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastAirDate => $composableBuilder(
    column: $table.lastAirDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAiringAt => $composableBuilder(
    column: $table.nextAiringAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get networksCsv => $composableBuilder(
    column: $table.networksCsv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdByCsv => $composableBuilder(
    column: $table.createdByCsv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tmdbId => $composableBuilder(
    column: $table.tmdbId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get episodeCount => $composableBuilder(
    column: $table.episodeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genresCsv => $composableBuilder(
    column: $table.genresCsv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedAnimesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedAnimesTable> {
  $$CachedAnimesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get canonicalTitle => $composableBuilder(
    column: $table.canonicalTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titleRomaji => $composableBuilder(
    column: $table.titleRomaji,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titleEnglish => $composableBuilder(
    column: $table.titleEnglish,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titleNative => $composableBuilder(
    column: $table.titleNative,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titleFr =>
      $composableBuilder(column: $table.titleFr, builder: (column) => column);

  GeneratedColumn<String> get synopsis =>
      $composableBuilder(column: $table.synopsis, builder: (column) => column);

  GeneratedColumn<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bannerImageUrl => $composableBuilder(
    column: $table.bannerImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uhdBannerUrl => $composableBuilder(
    column: $table.uhdBannerUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logoImageUrl => $composableBuilder(
    column: $table.logoImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get seasonYear => $composableBuilder(
    column: $table.seasonYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get seasonName => $composableBuilder(
    column: $table.seasonName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get averageScore => $composableBuilder(
    column: $table.averageScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get externalPopularity => $composableBuilder(
    column: $table.externalPopularity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get voteCount =>
      $composableBuilder(column: $table.voteCount, builder: (column) => column);

  GeneratedColumn<String> get tagline =>
      $composableBuilder(column: $table.tagline, builder: (column) => column);

  GeneratedColumn<String> get homepage =>
      $composableBuilder(column: $table.homepage, builder: (column) => column);

  GeneratedColumn<bool> get inProduction => $composableBuilder(
    column: $table.inProduction,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originCountryCsv => $composableBuilder(
    column: $table.originCountryCsv,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languagesCsv => $composableBuilder(
    column: $table.languagesCsv,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numberOfEpisodes => $composableBuilder(
    column: $table.numberOfEpisodes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numberOfSeasons => $composableBuilder(
    column: $table.numberOfSeasons,
    builder: (column) => column,
  );

  GeneratedColumn<String> get episodeRunTimeCsv => $composableBuilder(
    column: $table.episodeRunTimeCsv,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tmdbType =>
      $composableBuilder(column: $table.tmdbType, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAirDate => $composableBuilder(
    column: $table.lastAirDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextAiringAt => $composableBuilder(
    column: $table.nextAiringAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get networksCsv => $composableBuilder(
    column: $table.networksCsv,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdByCsv => $composableBuilder(
    column: $table.createdByCsv,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tmdbId =>
      $composableBuilder(column: $table.tmdbId, builder: (column) => column);

  GeneratedColumn<int> get episodeCount => $composableBuilder(
    column: $table.episodeCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get genresCsv =>
      $composableBuilder(column: $table.genresCsv, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$CachedAnimesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedAnimesTable,
          CachedAnime,
          $$CachedAnimesTableFilterComposer,
          $$CachedAnimesTableOrderingComposer,
          $$CachedAnimesTableAnnotationComposer,
          $$CachedAnimesTableCreateCompanionBuilder,
          $$CachedAnimesTableUpdateCompanionBuilder,
          (
            CachedAnime,
            BaseReferences<_$AppDatabase, $CachedAnimesTable, CachedAnime>,
          ),
          CachedAnime,
          PrefetchHooks Function()
        > {
  $$CachedAnimesTableTableManager(_$AppDatabase db, $CachedAnimesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedAnimesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedAnimesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedAnimesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> canonicalTitle = const Value.absent(),
                Value<String?> titleRomaji = const Value.absent(),
                Value<String?> titleEnglish = const Value.absent(),
                Value<String?> titleNative = const Value.absent(),
                Value<String?> titleFr = const Value.absent(),
                Value<String?> synopsis = const Value.absent(),
                Value<String?> coverImageUrl = const Value.absent(),
                Value<String?> bannerImageUrl = const Value.absent(),
                Value<String?> uhdBannerUrl = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<String?> logoImageUrl = const Value.absent(),
                Value<String?> colorHex = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> seasonYear = const Value.absent(),
                Value<String?> seasonName = const Value.absent(),
                Value<double?> averageScore = const Value.absent(),
                Value<int?> externalPopularity = const Value.absent(),
                Value<int?> voteCount = const Value.absent(),
                Value<String?> tagline = const Value.absent(),
                Value<String?> homepage = const Value.absent(),
                Value<bool?> inProduction = const Value.absent(),
                Value<String?> originalLanguage = const Value.absent(),
                Value<String> originCountryCsv = const Value.absent(),
                Value<String> languagesCsv = const Value.absent(),
                Value<int?> numberOfEpisodes = const Value.absent(),
                Value<int?> numberOfSeasons = const Value.absent(),
                Value<String> episodeRunTimeCsv = const Value.absent(),
                Value<String?> tmdbType = const Value.absent(),
                Value<String?> mediaType = const Value.absent(),
                Value<DateTime?> lastAirDate = const Value.absent(),
                Value<DateTime?> nextAiringAt = const Value.absent(),
                Value<String> networksCsv = const Value.absent(),
                Value<String> createdByCsv = const Value.absent(),
                Value<int?> tmdbId = const Value.absent(),
                Value<int?> episodeCount = const Value.absent(),
                Value<String> genresCsv = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedAnimesCompanion(
                id: id,
                canonicalTitle: canonicalTitle,
                titleRomaji: titleRomaji,
                titleEnglish: titleEnglish,
                titleNative: titleNative,
                titleFr: titleFr,
                synopsis: synopsis,
                coverImageUrl: coverImageUrl,
                bannerImageUrl: bannerImageUrl,
                uhdBannerUrl: uhdBannerUrl,
                durationMinutes: durationMinutes,
                logoImageUrl: logoImageUrl,
                colorHex: colorHex,
                kind: kind,
                status: status,
                seasonYear: seasonYear,
                seasonName: seasonName,
                averageScore: averageScore,
                externalPopularity: externalPopularity,
                voteCount: voteCount,
                tagline: tagline,
                homepage: homepage,
                inProduction: inProduction,
                originalLanguage: originalLanguage,
                originCountryCsv: originCountryCsv,
                languagesCsv: languagesCsv,
                numberOfEpisodes: numberOfEpisodes,
                numberOfSeasons: numberOfSeasons,
                episodeRunTimeCsv: episodeRunTimeCsv,
                tmdbType: tmdbType,
                mediaType: mediaType,
                lastAirDate: lastAirDate,
                nextAiringAt: nextAiringAt,
                networksCsv: networksCsv,
                createdByCsv: createdByCsv,
                tmdbId: tmdbId,
                episodeCount: episodeCount,
                genresCsv: genresCsv,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String canonicalTitle,
                Value<String?> titleRomaji = const Value.absent(),
                Value<String?> titleEnglish = const Value.absent(),
                Value<String?> titleNative = const Value.absent(),
                Value<String?> titleFr = const Value.absent(),
                Value<String?> synopsis = const Value.absent(),
                Value<String?> coverImageUrl = const Value.absent(),
                Value<String?> bannerImageUrl = const Value.absent(),
                Value<String?> uhdBannerUrl = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<String?> logoImageUrl = const Value.absent(),
                Value<String?> colorHex = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> seasonYear = const Value.absent(),
                Value<String?> seasonName = const Value.absent(),
                Value<double?> averageScore = const Value.absent(),
                Value<int?> externalPopularity = const Value.absent(),
                Value<int?> voteCount = const Value.absent(),
                Value<String?> tagline = const Value.absent(),
                Value<String?> homepage = const Value.absent(),
                Value<bool?> inProduction = const Value.absent(),
                Value<String?> originalLanguage = const Value.absent(),
                Value<String> originCountryCsv = const Value.absent(),
                Value<String> languagesCsv = const Value.absent(),
                Value<int?> numberOfEpisodes = const Value.absent(),
                Value<int?> numberOfSeasons = const Value.absent(),
                Value<String> episodeRunTimeCsv = const Value.absent(),
                Value<String?> tmdbType = const Value.absent(),
                Value<String?> mediaType = const Value.absent(),
                Value<DateTime?> lastAirDate = const Value.absent(),
                Value<DateTime?> nextAiringAt = const Value.absent(),
                Value<String> networksCsv = const Value.absent(),
                Value<String> createdByCsv = const Value.absent(),
                Value<int?> tmdbId = const Value.absent(),
                Value<int?> episodeCount = const Value.absent(),
                Value<String> genresCsv = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedAnimesCompanion.insert(
                id: id,
                canonicalTitle: canonicalTitle,
                titleRomaji: titleRomaji,
                titleEnglish: titleEnglish,
                titleNative: titleNative,
                titleFr: titleFr,
                synopsis: synopsis,
                coverImageUrl: coverImageUrl,
                bannerImageUrl: bannerImageUrl,
                uhdBannerUrl: uhdBannerUrl,
                durationMinutes: durationMinutes,
                logoImageUrl: logoImageUrl,
                colorHex: colorHex,
                kind: kind,
                status: status,
                seasonYear: seasonYear,
                seasonName: seasonName,
                averageScore: averageScore,
                externalPopularity: externalPopularity,
                voteCount: voteCount,
                tagline: tagline,
                homepage: homepage,
                inProduction: inProduction,
                originalLanguage: originalLanguage,
                originCountryCsv: originCountryCsv,
                languagesCsv: languagesCsv,
                numberOfEpisodes: numberOfEpisodes,
                numberOfSeasons: numberOfSeasons,
                episodeRunTimeCsv: episodeRunTimeCsv,
                tmdbType: tmdbType,
                mediaType: mediaType,
                lastAirDate: lastAirDate,
                nextAiringAt: nextAiringAt,
                networksCsv: networksCsv,
                createdByCsv: createdByCsv,
                tmdbId: tmdbId,
                episodeCount: episodeCount,
                genresCsv: genresCsv,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedAnimesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedAnimesTable,
      CachedAnime,
      $$CachedAnimesTableFilterComposer,
      $$CachedAnimesTableOrderingComposer,
      $$CachedAnimesTableAnnotationComposer,
      $$CachedAnimesTableCreateCompanionBuilder,
      $$CachedAnimesTableUpdateCompanionBuilder,
      (
        CachedAnime,
        BaseReferences<_$AppDatabase, $CachedAnimesTable, CachedAnime>,
      ),
      CachedAnime,
      PrefetchHooks Function()
    >;
typedef $$CachedEpisodesTableCreateCompanionBuilder =
    CachedEpisodesCompanion Function({
      required String id,
      required String animeId,
      required int seasonNumber,
      required int episodeNumber,
      Value<String?> title,
      Value<String?> titleFr,
      Value<String?> thumbnailUrl,
      Value<String?> stillImageUrl,
      Value<String?> synopsis,
      Value<String?> overview,
      Value<String?> overviewFr,
      Value<double?> tmdbVoteAverage,
      Value<int?> tmdbVoteCount,
      Value<int?> durationSeconds,
      Value<int> sourceCount,
      Value<DateTime?> airDate,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });
typedef $$CachedEpisodesTableUpdateCompanionBuilder =
    CachedEpisodesCompanion Function({
      Value<String> id,
      Value<String> animeId,
      Value<int> seasonNumber,
      Value<int> episodeNumber,
      Value<String?> title,
      Value<String?> titleFr,
      Value<String?> thumbnailUrl,
      Value<String?> stillImageUrl,
      Value<String?> synopsis,
      Value<String?> overview,
      Value<String?> overviewFr,
      Value<double?> tmdbVoteAverage,
      Value<int?> tmdbVoteCount,
      Value<int?> durationSeconds,
      Value<int> sourceCount,
      Value<DateTime?> airDate,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });

class $$CachedEpisodesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedEpisodesTable> {
  $$CachedEpisodesTableFilterComposer({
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

  ColumnFilters<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get episodeNumber => $composableBuilder(
    column: $table.episodeNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleFr => $composableBuilder(
    column: $table.titleFr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailUrl => $composableBuilder(
    column: $table.thumbnailUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stillImageUrl => $composableBuilder(
    column: $table.stillImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get synopsis => $composableBuilder(
    column: $table.synopsis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overviewFr => $composableBuilder(
    column: $table.overviewFr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tmdbVoteAverage => $composableBuilder(
    column: $table.tmdbVoteAverage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tmdbVoteCount => $composableBuilder(
    column: $table.tmdbVoteCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceCount => $composableBuilder(
    column: $table.sourceCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get airDate => $composableBuilder(
    column: $table.airDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedEpisodesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedEpisodesTable> {
  $$CachedEpisodesTableOrderingComposer({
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

  ColumnOrderings<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get episodeNumber => $composableBuilder(
    column: $table.episodeNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleFr => $composableBuilder(
    column: $table.titleFr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailUrl => $composableBuilder(
    column: $table.thumbnailUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stillImageUrl => $composableBuilder(
    column: $table.stillImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get synopsis => $composableBuilder(
    column: $table.synopsis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overviewFr => $composableBuilder(
    column: $table.overviewFr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tmdbVoteAverage => $composableBuilder(
    column: $table.tmdbVoteAverage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tmdbVoteCount => $composableBuilder(
    column: $table.tmdbVoteCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceCount => $composableBuilder(
    column: $table.sourceCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get airDate => $composableBuilder(
    column: $table.airDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedEpisodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedEpisodesTable> {
  $$CachedEpisodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get animeId =>
      $composableBuilder(column: $table.animeId, builder: (column) => column);

  GeneratedColumn<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get episodeNumber => $composableBuilder(
    column: $table.episodeNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get titleFr =>
      $composableBuilder(column: $table.titleFr, builder: (column) => column);

  GeneratedColumn<String> get thumbnailUrl => $composableBuilder(
    column: $table.thumbnailUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stillImageUrl => $composableBuilder(
    column: $table.stillImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get synopsis =>
      $composableBuilder(column: $table.synopsis, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<String> get overviewFr => $composableBuilder(
    column: $table.overviewFr,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tmdbVoteAverage => $composableBuilder(
    column: $table.tmdbVoteAverage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tmdbVoteCount => $composableBuilder(
    column: $table.tmdbVoteCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceCount => $composableBuilder(
    column: $table.sourceCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get airDate =>
      $composableBuilder(column: $table.airDate, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$CachedEpisodesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedEpisodesTable,
          CachedEpisode,
          $$CachedEpisodesTableFilterComposer,
          $$CachedEpisodesTableOrderingComposer,
          $$CachedEpisodesTableAnnotationComposer,
          $$CachedEpisodesTableCreateCompanionBuilder,
          $$CachedEpisodesTableUpdateCompanionBuilder,
          (
            CachedEpisode,
            BaseReferences<_$AppDatabase, $CachedEpisodesTable, CachedEpisode>,
          ),
          CachedEpisode,
          PrefetchHooks Function()
        > {
  $$CachedEpisodesTableTableManager(
    _$AppDatabase db,
    $CachedEpisodesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedEpisodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedEpisodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedEpisodesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> animeId = const Value.absent(),
                Value<int> seasonNumber = const Value.absent(),
                Value<int> episodeNumber = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> titleFr = const Value.absent(),
                Value<String?> thumbnailUrl = const Value.absent(),
                Value<String?> stillImageUrl = const Value.absent(),
                Value<String?> synopsis = const Value.absent(),
                Value<String?> overview = const Value.absent(),
                Value<String?> overviewFr = const Value.absent(),
                Value<double?> tmdbVoteAverage = const Value.absent(),
                Value<int?> tmdbVoteCount = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<int> sourceCount = const Value.absent(),
                Value<DateTime?> airDate = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedEpisodesCompanion(
                id: id,
                animeId: animeId,
                seasonNumber: seasonNumber,
                episodeNumber: episodeNumber,
                title: title,
                titleFr: titleFr,
                thumbnailUrl: thumbnailUrl,
                stillImageUrl: stillImageUrl,
                synopsis: synopsis,
                overview: overview,
                overviewFr: overviewFr,
                tmdbVoteAverage: tmdbVoteAverage,
                tmdbVoteCount: tmdbVoteCount,
                durationSeconds: durationSeconds,
                sourceCount: sourceCount,
                airDate: airDate,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String animeId,
                required int seasonNumber,
                required int episodeNumber,
                Value<String?> title = const Value.absent(),
                Value<String?> titleFr = const Value.absent(),
                Value<String?> thumbnailUrl = const Value.absent(),
                Value<String?> stillImageUrl = const Value.absent(),
                Value<String?> synopsis = const Value.absent(),
                Value<String?> overview = const Value.absent(),
                Value<String?> overviewFr = const Value.absent(),
                Value<double?> tmdbVoteAverage = const Value.absent(),
                Value<int?> tmdbVoteCount = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<int> sourceCount = const Value.absent(),
                Value<DateTime?> airDate = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedEpisodesCompanion.insert(
                id: id,
                animeId: animeId,
                seasonNumber: seasonNumber,
                episodeNumber: episodeNumber,
                title: title,
                titleFr: titleFr,
                thumbnailUrl: thumbnailUrl,
                stillImageUrl: stillImageUrl,
                synopsis: synopsis,
                overview: overview,
                overviewFr: overviewFr,
                tmdbVoteAverage: tmdbVoteAverage,
                tmdbVoteCount: tmdbVoteCount,
                durationSeconds: durationSeconds,
                sourceCount: sourceCount,
                airDate: airDate,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedEpisodesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedEpisodesTable,
      CachedEpisode,
      $$CachedEpisodesTableFilterComposer,
      $$CachedEpisodesTableOrderingComposer,
      $$CachedEpisodesTableAnnotationComposer,
      $$CachedEpisodesTableCreateCompanionBuilder,
      $$CachedEpisodesTableUpdateCompanionBuilder,
      (
        CachedEpisode,
        BaseReferences<_$AppDatabase, $CachedEpisodesTable, CachedEpisode>,
      ),
      CachedEpisode,
      PrefetchHooks Function()
    >;
typedef $$CachedSeasonsTableCreateCompanionBuilder =
    CachedSeasonsCompanion Function({
      required String animeId,
      required int seasonNumber,
      Value<String?> title,
      Value<int?> episodeCount,
      Value<int> rowid,
    });
typedef $$CachedSeasonsTableUpdateCompanionBuilder =
    CachedSeasonsCompanion Function({
      Value<String> animeId,
      Value<int> seasonNumber,
      Value<String?> title,
      Value<int?> episodeCount,
      Value<int> rowid,
    });

class $$CachedSeasonsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedSeasonsTable> {
  $$CachedSeasonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get episodeCount => $composableBuilder(
    column: $table.episodeCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedSeasonsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedSeasonsTable> {
  $$CachedSeasonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get animeId => $composableBuilder(
    column: $table.animeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get episodeCount => $composableBuilder(
    column: $table.episodeCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedSeasonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedSeasonsTable> {
  $$CachedSeasonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get animeId =>
      $composableBuilder(column: $table.animeId, builder: (column) => column);

  GeneratedColumn<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get episodeCount => $composableBuilder(
    column: $table.episodeCount,
    builder: (column) => column,
  );
}

class $$CachedSeasonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedSeasonsTable,
          CachedSeason,
          $$CachedSeasonsTableFilterComposer,
          $$CachedSeasonsTableOrderingComposer,
          $$CachedSeasonsTableAnnotationComposer,
          $$CachedSeasonsTableCreateCompanionBuilder,
          $$CachedSeasonsTableUpdateCompanionBuilder,
          (
            CachedSeason,
            BaseReferences<_$AppDatabase, $CachedSeasonsTable, CachedSeason>,
          ),
          CachedSeason,
          PrefetchHooks Function()
        > {
  $$CachedSeasonsTableTableManager(_$AppDatabase db, $CachedSeasonsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedSeasonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedSeasonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedSeasonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> animeId = const Value.absent(),
                Value<int> seasonNumber = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<int?> episodeCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedSeasonsCompanion(
                animeId: animeId,
                seasonNumber: seasonNumber,
                title: title,
                episodeCount: episodeCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String animeId,
                required int seasonNumber,
                Value<String?> title = const Value.absent(),
                Value<int?> episodeCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedSeasonsCompanion.insert(
                animeId: animeId,
                seasonNumber: seasonNumber,
                title: title,
                episodeCount: episodeCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedSeasonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedSeasonsTable,
      CachedSeason,
      $$CachedSeasonsTableFilterComposer,
      $$CachedSeasonsTableOrderingComposer,
      $$CachedSeasonsTableAnnotationComposer,
      $$CachedSeasonsTableCreateCompanionBuilder,
      $$CachedSeasonsTableUpdateCompanionBuilder,
      (
        CachedSeason,
        BaseReferences<_$AppDatabase, $CachedSeasonsTable, CachedSeason>,
      ),
      CachedSeason,
      PrefetchHooks Function()
    >;
typedef $$CachedHomeSectionsTableCreateCompanionBuilder =
    CachedHomeSectionsCompanion Function({
      required String key,
      required String title,
      Value<int> position,
      Value<String> animeIdsCsv,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });
typedef $$CachedHomeSectionsTableUpdateCompanionBuilder =
    CachedHomeSectionsCompanion Function({
      Value<String> key,
      Value<String> title,
      Value<int> position,
      Value<String> animeIdsCsv,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });

class $$CachedHomeSectionsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedHomeSectionsTable> {
  $$CachedHomeSectionsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animeIdsCsv => $composableBuilder(
    column: $table.animeIdsCsv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedHomeSectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedHomeSectionsTable> {
  $$CachedHomeSectionsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animeIdsCsv => $composableBuilder(
    column: $table.animeIdsCsv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedHomeSectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedHomeSectionsTable> {
  $$CachedHomeSectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get animeIdsCsv => $composableBuilder(
    column: $table.animeIdsCsv,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$CachedHomeSectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedHomeSectionsTable,
          CachedHomeSection,
          $$CachedHomeSectionsTableFilterComposer,
          $$CachedHomeSectionsTableOrderingComposer,
          $$CachedHomeSectionsTableAnnotationComposer,
          $$CachedHomeSectionsTableCreateCompanionBuilder,
          $$CachedHomeSectionsTableUpdateCompanionBuilder,
          (
            CachedHomeSection,
            BaseReferences<
              _$AppDatabase,
              $CachedHomeSectionsTable,
              CachedHomeSection
            >,
          ),
          CachedHomeSection,
          PrefetchHooks Function()
        > {
  $$CachedHomeSectionsTableTableManager(
    _$AppDatabase db,
    $CachedHomeSectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedHomeSectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedHomeSectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedHomeSectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> animeIdsCsv = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedHomeSectionsCompanion(
                key: key,
                title: title,
                position: position,
                animeIdsCsv: animeIdsCsv,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String title,
                Value<int> position = const Value.absent(),
                Value<String> animeIdsCsv = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedHomeSectionsCompanion.insert(
                key: key,
                title: title,
                position: position,
                animeIdsCsv: animeIdsCsv,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedHomeSectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedHomeSectionsTable,
      CachedHomeSection,
      $$CachedHomeSectionsTableFilterComposer,
      $$CachedHomeSectionsTableOrderingComposer,
      $$CachedHomeSectionsTableAnnotationComposer,
      $$CachedHomeSectionsTableCreateCompanionBuilder,
      $$CachedHomeSectionsTableUpdateCompanionBuilder,
      (
        CachedHomeSection,
        BaseReferences<
          _$AppDatabase,
          $CachedHomeSectionsTable,
          CachedHomeSection
        >,
      ),
      CachedHomeSection,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AnimeStatesTableTableManager get animeStates =>
      $$AnimeStatesTableTableManager(_db, _db.animeStates);
  $$EpisodeProgressTableTableTableManager get episodeProgressTable =>
      $$EpisodeProgressTableTableTableManager(_db, _db.episodeProgressTable);
  $$SyncOutboxTableTableManager get syncOutbox =>
      $$SyncOutboxTableTableManager(_db, _db.syncOutbox);
  $$SyncCursorTableTableManager get syncCursor =>
      $$SyncCursorTableTableManager(_db, _db.syncCursor);
  $$CachedAnimesTableTableManager get cachedAnimes =>
      $$CachedAnimesTableTableManager(_db, _db.cachedAnimes);
  $$CachedEpisodesTableTableManager get cachedEpisodes =>
      $$CachedEpisodesTableTableManager(_db, _db.cachedEpisodes);
  $$CachedSeasonsTableTableManager get cachedSeasons =>
      $$CachedSeasonsTableTableManager(_db, _db.cachedSeasons);
  $$CachedHomeSectionsTableTableManager get cachedHomeSections =>
      $$CachedHomeSectionsTableTableManager(_db, _db.cachedHomeSections);
}
