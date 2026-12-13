// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OnboardingRequestDto _$OnboardingRequestDtoFromJson(
  Map<String, dynamic> json,
) => _OnboardingRequestDto(
  preferredLangs:
      (json['preferred_langs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const ['vostfr', 'vf'],
  preferredResolutions:
      (json['preferred_resolutions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const ['1080p', '720p'],
  dataSaver: json['data_saver'] as bool? ?? false,
);

Map<String, dynamic> _$OnboardingRequestDtoToJson(
  _OnboardingRequestDto instance,
) => <String, dynamic>{
  'preferred_langs': instance.preferredLangs,
  'preferred_resolutions': instance.preferredResolutions,
  'data_saver': instance.dataSaver,
};

_PreferencesDto _$PreferencesDtoFromJson(Map<String, dynamic> json) =>
    _PreferencesDto(
      preferredLangs:
          (json['preferred_langs'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      preferredResolutions:
          (json['preferred_resolutions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      preferredCodecs:
          (json['preferred_codecs'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      maxFileSizeMb: (json['max_file_size_mb'] as num?)?.toInt(),
      minSeeders: (json['min_seeders'] as num?)?.toInt() ?? 0,
      dataSaver: json['data_saver'] as bool? ?? false,
      preferMultiAudio: json['prefer_multi_audio'] as bool? ?? false,
      onboardingCompleted: json['onboarding_completed'] as bool? ?? false,
    );

Map<String, dynamic> _$PreferencesDtoToJson(_PreferencesDto instance) =>
    <String, dynamic>{
      'preferred_langs': instance.preferredLangs,
      'preferred_resolutions': instance.preferredResolutions,
      'preferred_codecs': instance.preferredCodecs,
      'max_file_size_mb': instance.maxFileSizeMb,
      'min_seeders': instance.minSeeders,
      'data_saver': instance.dataSaver,
      'prefer_multi_audio': instance.preferMultiAudio,
      'onboarding_completed': instance.onboardingCompleted,
    };

_FeedPreviewRequestDto _$FeedPreviewRequestDtoFromJson(
  Map<String, dynamic> json,
) => _FeedPreviewRequestDto(
  url: json['url'] as String,
  limit: (json['limit'] as num?)?.toInt() ?? 10,
);

Map<String, dynamic> _$FeedPreviewRequestDtoToJson(
  _FeedPreviewRequestDto instance,
) => <String, dynamic>{'url': instance.url, 'limit': instance.limit};

_FeedPreviewRowDto _$FeedPreviewRowDtoFromJson(Map<String, dynamic> json) =>
    _FeedPreviewRowDto(
      rawTitle: json['raw_title'] as String,
      workTitle: json['work_title'] as String,
      season: (json['season'] as num).toInt(),
      episode: (json['episode'] as num).toInt(),
      language: json['language'] as String,
      resolution: json['resolution'] as String,
      codec: json['codec'] as String,
      recognized: json['recognized'] as bool,
      note: json['note'] as String? ?? '',
    );

Map<String, dynamic> _$FeedPreviewRowDtoToJson(_FeedPreviewRowDto instance) =>
    <String, dynamic>{
      'raw_title': instance.rawTitle,
      'work_title': instance.workTitle,
      'season': instance.season,
      'episode': instance.episode,
      'language': instance.language,
      'resolution': instance.resolution,
      'codec': instance.codec,
      'recognized': instance.recognized,
      'note': instance.note,
    };

_FeedPreviewResponseDto _$FeedPreviewResponseDtoFromJson(
  Map<String, dynamic> json,
) => _FeedPreviewResponseDto(
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => FeedPreviewRowDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  itemsSeen: (json['items_seen'] as num?)?.toInt() ?? 0,
  worksDetected: (json['works_detected'] as num?)?.toInt() ?? 0,
  needsReview: (json['needs_review'] as num?)?.toInt() ?? 0,
  summary: json['summary'] as String? ?? '',
);

Map<String, dynamic> _$FeedPreviewResponseDtoToJson(
  _FeedPreviewResponseDto instance,
) => <String, dynamic>{
  'rows': instance.rows,
  'items_seen': instance.itemsSeen,
  'works_detected': instance.worksDetected,
  'needs_review': instance.needsReview,
  'summary': instance.summary,
};
