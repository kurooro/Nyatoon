// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnimeStateInDto _$AnimeStateInDtoFromJson(Map<String, dynamic> json) =>
    _AnimeStateInDto(
      animeId: json['anime_id'] as String,
      status: json['status'] as String,
      totalWatchTimeSeconds:
          (json['total_watch_time_seconds'] as num?)?.toInt() ?? 0,
      episodesWatched: (json['episodes_watched'] as num?)?.toInt() ?? 0,
      score: (json['score'] as num?)?.toInt(),
      isFavorite: json['is_favorite'] as bool? ?? false,
      notes: json['notes'] as String?,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      isDeleted: json['is_deleted'] as bool? ?? false,
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$AnimeStateInDtoToJson(_AnimeStateInDto instance) =>
    <String, dynamic>{
      'anime_id': instance.animeId,
      'status': instance.status,
      'total_watch_time_seconds': instance.totalWatchTimeSeconds,
      'episodes_watched': instance.episodesWatched,
      'score': instance.score,
      'is_favorite': instance.isFavorite,
      'notes': instance.notes,
      'started_at': instance.startedAt?.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
      'is_deleted': instance.isDeleted,
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_AnimeStateOutDto _$AnimeStateOutDtoFromJson(Map<String, dynamic> json) =>
    _AnimeStateOutDto(
      animeId: json['anime_id'] as String,
      status: json['status'] as String,
      totalWatchTimeSeconds: (json['total_watch_time_seconds'] as num).toInt(),
      episodesWatched: (json['episodes_watched'] as num).toInt(),
      score: (json['score'] as num?)?.toInt(),
      isFavorite: json['is_favorite'] as bool,
      notes: json['notes'] as String?,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      isDeleted: json['is_deleted'] as bool,
      updatedAt: DateTime.parse(json['updated_at'] as String),
      revision: (json['revision'] as num).toInt(),
    );

Map<String, dynamic> _$AnimeStateOutDtoToJson(_AnimeStateOutDto instance) =>
    <String, dynamic>{
      'anime_id': instance.animeId,
      'status': instance.status,
      'total_watch_time_seconds': instance.totalWatchTimeSeconds,
      'episodes_watched': instance.episodesWatched,
      'score': instance.score,
      'is_favorite': instance.isFavorite,
      'notes': instance.notes,
      'started_at': instance.startedAt?.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
      'is_deleted': instance.isDeleted,
      'updated_at': instance.updatedAt.toIso8601String(),
      'revision': instance.revision,
    };

_EpisodeProgressInDto _$EpisodeProgressInDtoFromJson(
  Map<String, dynamic> json,
) => _EpisodeProgressInDto(
  episodeId: json['episode_id'] as String,
  animeId: json['anime_id'] as String,
  progressSeconds: (json['progress_seconds'] as num?)?.toInt() ?? 0,
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
  isCompleted: json['is_completed'] as bool? ?? false,
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
  preferredReleaseId: json['preferred_release_id'] as String?,
  preferredAudioLang: json['preferred_audio_lang'] as String?,
  preferredSubLang: json['preferred_sub_lang'] as String?,
  isDeleted: json['is_deleted'] as bool? ?? false,
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$EpisodeProgressInDtoToJson(
  _EpisodeProgressInDto instance,
) => <String, dynamic>{
  'episode_id': instance.episodeId,
  'anime_id': instance.animeId,
  'progress_seconds': instance.progressSeconds,
  'duration_seconds': instance.durationSeconds,
  'is_completed': instance.isCompleted,
  'completed_at': instance.completedAt?.toIso8601String(),
  'preferred_release_id': instance.preferredReleaseId,
  'preferred_audio_lang': instance.preferredAudioLang,
  'preferred_sub_lang': instance.preferredSubLang,
  'is_deleted': instance.isDeleted,
  'updated_at': instance.updatedAt.toIso8601String(),
};

_EpisodeProgressOutDto _$EpisodeProgressOutDtoFromJson(
  Map<String, dynamic> json,
) => _EpisodeProgressOutDto(
  episodeId: json['episode_id'] as String,
  animeId: json['anime_id'] as String,
  progressSeconds: (json['progress_seconds'] as num).toInt(),
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
  isCompleted: json['is_completed'] as bool,
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
  preferredReleaseId: json['preferred_release_id'] as String?,
  preferredAudioLang: json['preferred_audio_lang'] as String?,
  preferredSubLang: json['preferred_sub_lang'] as String?,
  isDeleted: json['is_deleted'] as bool,
  updatedAt: DateTime.parse(json['updated_at'] as String),
  revision: (json['revision'] as num).toInt(),
);

Map<String, dynamic> _$EpisodeProgressOutDtoToJson(
  _EpisodeProgressOutDto instance,
) => <String, dynamic>{
  'episode_id': instance.episodeId,
  'anime_id': instance.animeId,
  'progress_seconds': instance.progressSeconds,
  'duration_seconds': instance.durationSeconds,
  'is_completed': instance.isCompleted,
  'completed_at': instance.completedAt?.toIso8601String(),
  'preferred_release_id': instance.preferredReleaseId,
  'preferred_audio_lang': instance.preferredAudioLang,
  'preferred_sub_lang': instance.preferredSubLang,
  'is_deleted': instance.isDeleted,
  'updated_at': instance.updatedAt.toIso8601String(),
  'revision': instance.revision,
};

_WatchSessionInDto _$WatchSessionInDtoFromJson(Map<String, dynamic> json) =>
    _WatchSessionInDto(
      clientSessionId: json['client_session_id'] as String,
      animeId: json['anime_id'] as String,
      episodeId: json['episode_id'] as String?,
      startedAt: DateTime.parse(json['started_at'] as String),
      endedAt: json['ended_at'] == null
          ? null
          : DateTime.parse(json['ended_at'] as String),
      watchedSeconds: (json['watched_seconds'] as num).toInt(),
      fromPositionSeconds:
          (json['from_position_seconds'] as num?)?.toInt() ?? 0,
      toPositionSeconds: (json['to_position_seconds'] as num?)?.toInt() ?? 0,
      releaseId: json['release_id'] as String?,
    );

Map<String, dynamic> _$WatchSessionInDtoToJson(_WatchSessionInDto instance) =>
    <String, dynamic>{
      'client_session_id': instance.clientSessionId,
      'anime_id': instance.animeId,
      'episode_id': instance.episodeId,
      'started_at': instance.startedAt.toIso8601String(),
      'ended_at': instance.endedAt?.toIso8601String(),
      'watched_seconds': instance.watchedSeconds,
      'from_position_seconds': instance.fromPositionSeconds,
      'to_position_seconds': instance.toPositionSeconds,
      'release_id': instance.releaseId,
    };

_SyncStateRequestDto _$SyncStateRequestDtoFromJson(
  Map<String, dynamic> json,
) => _SyncStateRequestDto(
  deviceId: json['device_id'] as String,
  clientRequestId: json['client_request_id'] as String?,
  lastSyncToken: (json['last_sync_token'] as num?)?.toInt(),
  clientTime: json['client_time'] == null
      ? null
      : DateTime.parse(json['client_time'] as String),
  animeStates:
      (json['anime_states'] as List<dynamic>?)
          ?.map((e) => AnimeStateInDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  episodeProgress:
      (json['episode_progress'] as List<dynamic>?)
          ?.map((e) => EpisodeProgressInDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  watchSessions:
      (json['watch_sessions'] as List<dynamic>?)
          ?.map((e) => WatchSessionInDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$SyncStateRequestDtoToJson(
  _SyncStateRequestDto instance,
) => <String, dynamic>{
  'device_id': instance.deviceId,
  'client_request_id': instance.clientRequestId,
  'last_sync_token': instance.lastSyncToken,
  'client_time': instance.clientTime?.toIso8601String(),
  'anime_states': instance.animeStates,
  'episode_progress': instance.episodeProgress,
  'watch_sessions': instance.watchSessions,
};

_SyncAppliedDto _$SyncAppliedDtoFromJson(Map<String, dynamic> json) =>
    _SyncAppliedDto(
      animeStates:
          (json['anime_states'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      episodeProgress:
          (json['episode_progress'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      watchSessionsAccepted:
          (json['watch_sessions_accepted'] as num?)?.toInt() ?? 0,
      watchSessionsDuplicate:
          (json['watch_sessions_duplicate'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SyncAppliedDtoToJson(_SyncAppliedDto instance) =>
    <String, dynamic>{
      'anime_states': instance.animeStates,
      'episode_progress': instance.episodeProgress,
      'watch_sessions_accepted': instance.watchSessionsAccepted,
      'watch_sessions_duplicate': instance.watchSessionsDuplicate,
    };

_SyncConflictDto _$SyncConflictDtoFromJson(Map<String, dynamic> json) =>
    _SyncConflictDto(
      entity: json['entity'] as String,
      key: json['key'] as String,
      reason: json['reason'] as String,
      serverValue: json['server_value'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$SyncConflictDtoToJson(_SyncConflictDto instance) =>
    <String, dynamic>{
      'entity': instance.entity,
      'key': instance.key,
      'reason': instance.reason,
      'server_value': instance.serverValue,
    };

_SyncServerChangesDto _$SyncServerChangesDtoFromJson(
  Map<String, dynamic> json,
) => _SyncServerChangesDto(
  animeStates:
      (json['anime_states'] as List<dynamic>?)
          ?.map((e) => AnimeStateOutDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  episodeProgress:
      (json['episode_progress'] as List<dynamic>?)
          ?.map(
            (e) => EpisodeProgressOutDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$SyncServerChangesDtoToJson(
  _SyncServerChangesDto instance,
) => <String, dynamic>{
  'anime_states': instance.animeStates,
  'episode_progress': instance.episodeProgress,
};

_SyncStateResponseDto _$SyncStateResponseDtoFromJson(
  Map<String, dynamic> json,
) => _SyncStateResponseDto(
  serverTime: DateTime.parse(json['server_time'] as String),
  nextSyncToken: (json['next_sync_token'] as num).toInt(),
  applied: SyncAppliedDto.fromJson(json['applied'] as Map<String, dynamic>),
  conflicts:
      (json['conflicts'] as List<dynamic>?)
          ?.map((e) => SyncConflictDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  serverChanges: SyncServerChangesDto.fromJson(
    json['server_changes'] as Map<String, dynamic>,
  ),
  hasMore: json['has_more'] as bool? ?? false,
  clockSkewDetected: json['clock_skew_detected'] as bool? ?? false,
  replayed: json['replayed'] as bool? ?? false,
);

Map<String, dynamic> _$SyncStateResponseDtoToJson(
  _SyncStateResponseDto instance,
) => <String, dynamic>{
  'server_time': instance.serverTime.toIso8601String(),
  'next_sync_token': instance.nextSyncToken,
  'applied': instance.applied,
  'conflicts': instance.conflicts,
  'server_changes': instance.serverChanges,
  'has_more': instance.hasMore,
  'clock_skew_detected': instance.clockSkewDetected,
  'replayed': instance.replayed,
};

_SyncDeltaResponseDto _$SyncDeltaResponseDtoFromJson(
  Map<String, dynamic> json,
) => _SyncDeltaResponseDto(
  serverTime: DateTime.parse(json['server_time'] as String),
  nextSyncToken: (json['next_sync_token'] as num).toInt(),
  changes: SyncServerChangesDto.fromJson(
    json['changes'] as Map<String, dynamic>,
  ),
  hasMore: json['has_more'] as bool? ?? false,
);

Map<String, dynamic> _$SyncDeltaResponseDtoToJson(
  _SyncDeltaResponseDto instance,
) => <String, dynamic>{
  'server_time': instance.serverTime.toIso8601String(),
  'next_sync_token': instance.nextSyncToken,
  'changes': instance.changes,
  'has_more': instance.hasMore,
};
