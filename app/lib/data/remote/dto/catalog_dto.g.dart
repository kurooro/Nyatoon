// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnimeCardDto _$AnimeCardDtoFromJson(Map<String, dynamic> json) =>
    _AnimeCardDto(
      id: json['id'] as String,
      canonicalTitle: json['canonical_title'] as String,
      titleRomaji: json['title_romaji'] as String?,
      titleFr: json['title_fr'] as String?,
      coverImageUrl: json['cover_image_url'] as String?,
      bannerImageUrl: json['banner_image_url'] as String?,
      logoImageUrl: json['logo_image_url'] as String?,
      colorHex: json['color_hex'] as String?,
      kind: json['kind'] as String,
      status: json['status'] as String,
      seasonYear: (json['season_year'] as num?)?.toInt(),
      averageScore: (json['average_score'] as num?)?.toDouble(),
      bannerUhd: json['banner_uhd'] as bool?,
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      numberOfEpisodes: (json['number_of_episodes'] as num?)?.toInt(),
      synopsis: json['synopsis'] as String?,
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((e) => GenreDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AnimeCardDtoToJson(_AnimeCardDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'canonical_title': instance.canonicalTitle,
      'title_romaji': instance.titleRomaji,
      'title_fr': instance.titleFr,
      'cover_image_url': instance.coverImageUrl,
      'banner_image_url': instance.bannerImageUrl,
      'logo_image_url': instance.logoImageUrl,
      'color_hex': instance.colorHex,
      'kind': instance.kind,
      'status': instance.status,
      'season_year': instance.seasonYear,
      'average_score': instance.averageScore,
      'banner_uhd': instance.bannerUhd,
      'duration_minutes': instance.durationMinutes,
      'number_of_episodes': instance.numberOfEpisodes,
      'synopsis': instance.synopsis,
      'genres': instance.genres,
    };

_GenreDto _$GenreDtoFromJson(Map<String, dynamic> json) =>
    _GenreDto(slug: json['slug'] as String, nameFr: json['name_fr'] as String);

Map<String, dynamic> _$GenreDtoToJson(_GenreDto instance) => <String, dynamic>{
  'slug': instance.slug,
  'name_fr': instance.nameFr,
};

_VoiceActorDto _$VoiceActorDtoFromJson(Map<String, dynamic> json) =>
    _VoiceActorDto(
      name: json['name'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      language: json['language'] as String?,
    );

Map<String, dynamic> _$VoiceActorDtoToJson(_VoiceActorDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'image_url': instance.imageUrl,
      'language': instance.language,
    };

_CharacterDto _$CharacterDtoFromJson(Map<String, dynamic> json) =>
    _CharacterDto(
      name: json['name'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      role: json['role'] as String?,
      voiceActors:
          (json['voice_actors'] as List<dynamic>?)
              ?.map((e) => VoiceActorDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <VoiceActorDto>[],
    );

Map<String, dynamic> _$CharacterDtoToJson(_CharacterDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'image_url': instance.imageUrl,
      'role': instance.role,
      'voice_actors': instance.voiceActors,
    };

_SeasonDto _$SeasonDtoFromJson(Map<String, dynamic> json) => _SeasonDto(
  seasonNumber: (json['season_number'] as num).toInt(),
  title: json['title'] as String?,
  episodeCount: (json['episode_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$SeasonDtoToJson(_SeasonDto instance) =>
    <String, dynamic>{
      'season_number': instance.seasonNumber,
      'title': instance.title,
      'episode_count': instance.episodeCount,
    };

_SourceDto _$SourceDtoFromJson(Map<String, dynamic> json) => _SourceDto(
  id: json['id'] as String,
  infoHash: json['info_hash'] as String,
  magnetUri: json['magnet_uri'] as String,
  resolution: json['resolution'] as String,
  videoCodec: json['video_codec'] as String,
  audioCodec: json['audio_codec'] as String,
  languageKind: json['language_kind'] as String,
  audioLangs:
      (json['audio_langs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  subLangs:
      (json['sub_langs'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  sourcePlatform: json['source_platform'] as String,
  sizeBytes: (json['size_bytes'] as num).toInt(),
  seeders: (json['seeders'] as num).toInt(),
  leechers: (json['leechers'] as num).toInt(),
  flags:
      (json['flags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  releaseGroup: json['release_group'] as String?,
  publishedAt: json['published_at'] == null
      ? null
      : DateTime.parse(json['published_at'] as String),
  score: (json['score'] as num?)?.toDouble() ?? 0.0,
  isDefault: json['is_default'] as bool? ?? false,
  swarmHealth: json['swarm_health'] as String? ?? 'poor',
  reason: json['reason'] as String? ?? '',
  supportsInlineLanguageSwitch:
      json['supports_inline_language_switch'] as bool? ?? false,
);

Map<String, dynamic> _$SourceDtoToJson(_SourceDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'info_hash': instance.infoHash,
      'magnet_uri': instance.magnetUri,
      'resolution': instance.resolution,
      'video_codec': instance.videoCodec,
      'audio_codec': instance.audioCodec,
      'language_kind': instance.languageKind,
      'audio_langs': instance.audioLangs,
      'sub_langs': instance.subLangs,
      'source_platform': instance.sourcePlatform,
      'size_bytes': instance.sizeBytes,
      'seeders': instance.seeders,
      'leechers': instance.leechers,
      'flags': instance.flags,
      'release_group': instance.releaseGroup,
      'published_at': instance.publishedAt?.toIso8601String(),
      'score': instance.score,
      'is_default': instance.isDefault,
      'swarm_health': instance.swarmHealth,
      'reason': instance.reason,
      'supports_inline_language_switch': instance.supportsInlineLanguageSwitch,
    };

_EpisodeDto _$EpisodeDtoFromJson(Map<String, dynamic> json) => _EpisodeDto(
  id: json['id'] as String,
  seasonNumber: (json['season_number'] as num).toInt(),
  episodeNumber: (json['episode_number'] as num).toInt(),
  absoluteNumber: (json['absolute_number'] as num?)?.toInt(),
  title: json['title'] as String?,
  titleFr: json['title_fr'] as String?,
  thumbnailUrl: json['thumbnail_url'] as String?,
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
  airDate: json['air_date'] == null
      ? null
      : DateTime.parse(json['air_date'] as String),
  publishedAt: json['published_at'] == null
      ? null
      : DateTime.parse(json['published_at'] as String),
  sourceCount: (json['source_count'] as num?)?.toInt() ?? 0,
  defaultSource: json['default_source'] == null
      ? null
      : SourceDto.fromJson(json['default_source'] as Map<String, dynamic>),
  progressSeconds: (json['progress_seconds'] as num?)?.toInt(),
  isCompleted: json['is_completed'] as bool? ?? false,
  synopsis: json['synopsis'] as String?,
  overview: json['overview'] as String?,
  overviewFr: json['overview_fr'] as String?,
  stillImageUrl: json['still_image_url'] as String?,
  tmdbVoteAverage: (json['tmdb_vote_average'] as num?)?.toDouble(),
  tmdbVoteCount: (json['tmdb_vote_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$EpisodeDtoToJson(_EpisodeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'season_number': instance.seasonNumber,
      'episode_number': instance.episodeNumber,
      'absolute_number': instance.absoluteNumber,
      'title': instance.title,
      'title_fr': instance.titleFr,
      'thumbnail_url': instance.thumbnailUrl,
      'duration_seconds': instance.durationSeconds,
      'air_date': instance.airDate?.toIso8601String(),
      'published_at': instance.publishedAt?.toIso8601String(),
      'source_count': instance.sourceCount,
      'default_source': instance.defaultSource,
      'progress_seconds': instance.progressSeconds,
      'is_completed': instance.isCompleted,
      'synopsis': instance.synopsis,
      'overview': instance.overview,
      'overview_fr': instance.overviewFr,
      'still_image_url': instance.stillImageUrl,
      'tmdb_vote_average': instance.tmdbVoteAverage,
      'tmdb_vote_count': instance.tmdbVoteCount,
    };

_AnimeDetailDto _$AnimeDetailDtoFromJson(
  Map<String, dynamic> json,
) => _AnimeDetailDto(
  id: json['id'] as String,
  canonicalTitle: json['canonical_title'] as String,
  titleRomaji: json['title_romaji'] as String?,
  titleEnglish: json['title_english'] as String?,
  titleNative: json['title_native'] as String?,
  titleFr: json['title_fr'] as String?,
  synopsis: json['synopsis'] as String?,
  coverImageUrl: json['cover_image_url'] as String?,
  bannerImageUrl: json['banner_image_url'] as String?,
  logoImageUrl: json['logo_image_url'] as String?,
  colorHex: json['color_hex'] as String?,
  kind: json['kind'] as String,
  status: json['status'] as String,
  seasonYear: (json['season_year'] as num?)?.toInt(),
  seasonName: json['season_name'] as String?,
  averageScore: (json['average_score'] as num?)?.toDouble(),
  externalPopularity: (json['external_popularity'] as num?)?.toInt(),
  voteCount: (json['vote_count'] as num?)?.toInt(),
  tagline: json['tagline'] as String?,
  homepage: json['homepage'] as String?,
  inProduction: json['in_production'] as bool?,
  originalLanguage: json['original_language'] as String?,
  originCountry:
      (json['origin_country'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  languages:
      (json['languages'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  numberOfEpisodes: (json['number_of_episodes'] as num?)?.toInt(),
  numberOfSeasons: (json['number_of_seasons'] as num?)?.toInt(),
  episodeRunTime:
      (json['episode_run_time'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  tmdbType: json['tmdb_type'] as String?,
  mediaType: json['media_type'] as String?,
  lastAirDate: json['last_air_date'] == null
      ? null
      : DateTime.parse(json['last_air_date'] as String),
  nextAiringAt: json['next_airing_at'] == null
      ? null
      : DateTime.parse(json['next_airing_at'] as String),
  networks:
      (json['networks'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  createdBy:
      (json['created_by'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  tmdbId: (json['tmdb_id'] as num?)?.toInt(),
  studios:
      (json['studios'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  genres:
      (json['genres'] as List<dynamic>?)
          ?.map((e) => GenreDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  characters:
      (json['characters'] as List<dynamic>?)
          ?.map((e) => CharacterDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  seasons:
      (json['seasons'] as List<dynamic>?)
          ?.map((e) => SeasonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  episodes:
      (json['episodes'] as List<dynamic>?)
          ?.map((e) => EpisodeDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  availableLanguages:
      (json['available_languages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  availableResolutions:
      (json['available_resolutions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$AnimeDetailDtoToJson(_AnimeDetailDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'canonical_title': instance.canonicalTitle,
      'title_romaji': instance.titleRomaji,
      'title_english': instance.titleEnglish,
      'title_native': instance.titleNative,
      'title_fr': instance.titleFr,
      'synopsis': instance.synopsis,
      'cover_image_url': instance.coverImageUrl,
      'banner_image_url': instance.bannerImageUrl,
      'logo_image_url': instance.logoImageUrl,
      'color_hex': instance.colorHex,
      'kind': instance.kind,
      'status': instance.status,
      'season_year': instance.seasonYear,
      'season_name': instance.seasonName,
      'average_score': instance.averageScore,
      'external_popularity': instance.externalPopularity,
      'vote_count': instance.voteCount,
      'tagline': instance.tagline,
      'homepage': instance.homepage,
      'in_production': instance.inProduction,
      'original_language': instance.originalLanguage,
      'origin_country': instance.originCountry,
      'languages': instance.languages,
      'number_of_episodes': instance.numberOfEpisodes,
      'number_of_seasons': instance.numberOfSeasons,
      'episode_run_time': instance.episodeRunTime,
      'tmdb_type': instance.tmdbType,
      'media_type': instance.mediaType,
      'last_air_date': instance.lastAirDate?.toIso8601String(),
      'next_airing_at': instance.nextAiringAt?.toIso8601String(),
      'networks': instance.networks,
      'created_by': instance.createdBy,
      'tmdb_id': instance.tmdbId,
      'studios': instance.studios,
      'genres': instance.genres,
      'characters': instance.characters,
      'seasons': instance.seasons,
      'episodes': instance.episodes,
      'available_languages': instance.availableLanguages,
      'available_resolutions': instance.availableResolutions,
    };

_TasteSelectionDto _$TasteSelectionDtoFromJson(Map<String, dynamic> json) =>
    _TasteSelectionDto(
      loved:
          (json['loved'] as List<dynamic>?)
              ?.map((e) => AnimeCardDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AnimeCardDto>[],
      disliked:
          (json['disliked'] as List<dynamic>?)
              ?.map((e) => AnimeCardDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AnimeCardDto>[],
    );

Map<String, dynamic> _$TasteSelectionDtoToJson(_TasteSelectionDto instance) =>
    <String, dynamic>{'loved': instance.loved, 'disliked': instance.disliked};

_SimulcastEntryDto _$SimulcastEntryDtoFromJson(Map<String, dynamic> json) =>
    _SimulcastEntryDto(
      anime: AnimeCardDto.fromJson(json['anime'] as Map<String, dynamic>),
      airsAt: json['airs_at'] == null
          ? null
          : DateTime.parse(json['airs_at'] as String),
      episodeNumber: (json['episode_number'] as num?)?.toInt(),
      timeIsEstimated: json['time_is_estimated'] as bool? ?? false,
    );

Map<String, dynamic> _$SimulcastEntryDtoToJson(_SimulcastEntryDto instance) =>
    <String, dynamic>{
      'anime': instance.anime,
      'airs_at': instance.airsAt?.toIso8601String(),
      'episode_number': instance.episodeNumber,
      'time_is_estimated': instance.timeIsEstimated,
    };

_TasteSuggestionDto _$TasteSuggestionDtoFromJson(Map<String, dynamic> json) =>
    _TasteSuggestionDto(
      tmdbId: (json['tmdb_id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      year: (json['year'] as num?)?.toInt(),
      coverImageUrl: json['cover_image_url'] as String?,
      animeId: json['anime_id'] as String?,
    );

Map<String, dynamic> _$TasteSuggestionDtoToJson(_TasteSuggestionDto instance) =>
    <String, dynamic>{
      'tmdb_id': instance.tmdbId,
      'title': instance.title,
      'year': instance.year,
      'cover_image_url': instance.coverImageUrl,
      'anime_id': instance.animeId,
    };

_SearchHitDto _$SearchHitDtoFromJson(Map<String, dynamic> json) =>
    _SearchHitDto(
      animeId: json['anime_id'] as String?,
      tmdbId: (json['tmdb_id'] as num?)?.toInt(),
      mediaType: json['media_type'] as String? ?? 'tv',
      title: json['title'] as String? ?? '',
      matchedTitle: json['matched_title'] as String?,
      titleRomaji: json['title_romaji'] as String?,
      year: (json['year'] as num?)?.toInt(),
      coverImageUrl: json['cover_image_url'] as String?,
      bannerImageUrl: json['banner_image_url'] as String?,
      logoImageUrl: json['logo_image_url'] as String?,
      colorHex: json['color_hex'] as String?,
      kind: json['kind'] as String? ?? 'tv',
      status: json['status'] as String?,
      averageScore: (json['average_score'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SearchHitDtoToJson(_SearchHitDto instance) =>
    <String, dynamic>{
      'anime_id': instance.animeId,
      'tmdb_id': instance.tmdbId,
      'media_type': instance.mediaType,
      'title': instance.title,
      'matched_title': instance.matchedTitle,
      'title_romaji': instance.titleRomaji,
      'year': instance.year,
      'cover_image_url': instance.coverImageUrl,
      'banner_image_url': instance.bannerImageUrl,
      'logo_image_url': instance.logoImageUrl,
      'color_hex': instance.colorHex,
      'kind': instance.kind,
      'status': instance.status,
      'average_score': instance.averageScore,
    };

_EpisodeStreamDto _$EpisodeStreamDtoFromJson(Map<String, dynamic> json) =>
    _EpisodeStreamDto(
      url: json['url'] as String,
      infoHash: json['info_hash'] as String? ?? '',
      fileName: json['file_name'] as String?,
      sizeBytes: (json['size_bytes'] as num?)?.toInt(),
      expiresAt: (json['expires_at'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EpisodeStreamDtoToJson(_EpisodeStreamDto instance) =>
    <String, dynamic>{
      'url': instance.url,
      'info_hash': instance.infoHash,
      'file_name': instance.fileName,
      'size_bytes': instance.sizeBytes,
      'expires_at': instance.expiresAt,
    };

_EpisodeSourcesResponseDto _$EpisodeSourcesResponseDtoFromJson(
  Map<String, dynamic> json,
) => _EpisodeSourcesResponseDto(
  episodeId: json['episode_id'] as String,
  seasonNumber: (json['season_number'] as num?)?.toInt(),
  episodeNumber: (json['episode_number'] as num?)?.toInt(),
  absoluteNumber: (json['absolute_number'] as num?)?.toInt(),
  defaultSource: json['default_source'] == null
      ? null
      : SourceDto.fromJson(json['default_source'] as Map<String, dynamic>),
  sourcesByResolution:
      (json['sources_by_resolution'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map((e) => SourceDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      ) ??
      const {},
  inlineAudioTracks:
      (json['inline_audio_tracks'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  languagesRequiringSwitch:
      (json['languages_requiring_switch'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  totalSources: (json['total_sources'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$EpisodeSourcesResponseDtoToJson(
  _EpisodeSourcesResponseDto instance,
) => <String, dynamic>{
  'episode_id': instance.episodeId,
  'season_number': instance.seasonNumber,
  'episode_number': instance.episodeNumber,
  'absolute_number': instance.absoluteNumber,
  'default_source': instance.defaultSource,
  'sources_by_resolution': instance.sourcesByResolution,
  'inline_audio_tracks': instance.inlineAudioTracks,
  'languages_requiring_switch': instance.languagesRequiringSwitch,
  'total_sources': instance.totalSources,
};

_AnimeImageDto _$AnimeImageDtoFromJson(Map<String, dynamic> json) =>
    _AnimeImageDto(
      kind: json['kind'] as String,
      path: json['path'] as String,
      thumbUrl: json['thumb_url'] as String,
      fullUrl: json['full_url'] as String,
      lang: json['lang'] as String?,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      voteCount: (json['vote_count'] as num?)?.toInt(),
      selected: json['selected'] as bool? ?? false,
    );

Map<String, dynamic> _$AnimeImageDtoToJson(_AnimeImageDto instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'path': instance.path,
      'thumb_url': instance.thumbUrl,
      'full_url': instance.fullUrl,
      'lang': instance.lang,
      'width': instance.width,
      'height': instance.height,
      'vote_average': instance.voteAverage,
      'vote_count': instance.voteCount,
      'selected': instance.selected,
    };

_AnimeImagesDto _$AnimeImagesDtoFromJson(Map<String, dynamic> json) =>
    _AnimeImagesDto(
      animeId: json['anime_id'] as String,
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => AnimeImageDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AnimeImageDto>[],
      coverImageUrl: json['cover_image_url'] as String?,
      bannerImageUrl: json['banner_image_url'] as String?,
      logoImageUrl: json['logo_image_url'] as String?,
      defaultCoverImageUrl: json['default_cover_image_url'] as String?,
      defaultBannerImageUrl: json['default_banner_image_url'] as String?,
      defaultLogoImageUrl: json['default_logo_image_url'] as String?,
    );

Map<String, dynamic> _$AnimeImagesDtoToJson(_AnimeImagesDto instance) =>
    <String, dynamic>{
      'anime_id': instance.animeId,
      'images': instance.images,
      'cover_image_url': instance.coverImageUrl,
      'banner_image_url': instance.bannerImageUrl,
      'logo_image_url': instance.logoImageUrl,
      'default_cover_image_url': instance.defaultCoverImageUrl,
      'default_banner_image_url': instance.defaultBannerImageUrl,
      'default_logo_image_url': instance.defaultLogoImageUrl,
    };

_AnimeOverrideDto _$AnimeOverrideDtoFromJson(Map<String, dynamic> json) =>
    _AnimeOverrideDto(
      animeId: json['anime_id'] as String,
      title: json['title'] as String?,
      synopsis: json['synopsis'] as String?,
      tagline: json['tagline'] as String?,
      kind: json['kind'] as String?,
      status: json['status'] as String?,
      seasonYear: (json['season_year'] as num?)?.toInt(),
      seasonName: json['season_name'] as String?,
      startDate: json['start_date'] == null
          ? null
          : DateTime.parse(json['start_date'] as String),
      endDate: json['end_date'] == null
          ? null
          : DateTime.parse(json['end_date'] as String),
      numberOfEpisodes: (json['number_of_episodes'] as num?)?.toInt(),
      episodeRunTime: (json['episode_run_time'] as num?)?.toInt(),
      averageScore: (json['average_score'] as num?)?.toDouble(),
      studios: (json['studios'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      genres: (json['genres'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      colorHex: json['color_hex'] as String?,
      coverImageUrl: json['cover_image_url'] as String?,
      bannerImageUrl: json['banner_image_url'] as String?,
      logoImageUrl: json['logo_image_url'] as String?,
    );

Map<String, dynamic> _$AnimeOverrideDtoToJson(_AnimeOverrideDto instance) =>
    <String, dynamic>{
      'anime_id': instance.animeId,
      'title': instance.title,
      'synopsis': instance.synopsis,
      'tagline': instance.tagline,
      'kind': instance.kind,
      'status': instance.status,
      'season_year': instance.seasonYear,
      'season_name': instance.seasonName,
      'start_date': instance.startDate?.toIso8601String(),
      'end_date': instance.endDate?.toIso8601String(),
      'number_of_episodes': instance.numberOfEpisodes,
      'episode_run_time': instance.episodeRunTime,
      'average_score': instance.averageScore,
      'studios': instance.studios,
      'genres': instance.genres,
      'color_hex': instance.colorHex,
      'cover_image_url': instance.coverImageUrl,
      'banner_image_url': instance.bannerImageUrl,
      'logo_image_url': instance.logoImageUrl,
    };

_EpisodeImagesDto _$EpisodeImagesDtoFromJson(Map<String, dynamic> json) =>
    _EpisodeImagesDto(
      episodeId: json['episode_id'] as String,
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => AnimeImageDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AnimeImageDto>[],
      stillImageUrl: json['still_image_url'] as String?,
      defaultStillImageUrl: json['default_still_image_url'] as String?,
    );

Map<String, dynamic> _$EpisodeImagesDtoToJson(_EpisodeImagesDto instance) =>
    <String, dynamic>{
      'episode_id': instance.episodeId,
      'images': instance.images,
      'still_image_url': instance.stillImageUrl,
      'default_still_image_url': instance.defaultStillImageUrl,
    };

_EpisodeOverrideDto _$EpisodeOverrideDtoFromJson(Map<String, dynamic> json) =>
    _EpisodeOverrideDto(
      episodeId: json['episode_id'] as String,
      title: json['title'] as String?,
      synopsis: json['synopsis'] as String?,
      airDate: json['air_date'] == null
          ? null
          : DateTime.parse(json['air_date'] as String),
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      stillImageUrl: json['still_image_url'] as String?,
    );

Map<String, dynamic> _$EpisodeOverrideDtoToJson(_EpisodeOverrideDto instance) =>
    <String, dynamic>{
      'episode_id': instance.episodeId,
      'title': instance.title,
      'synopsis': instance.synopsis,
      'air_date': instance.airDate?.toIso8601String(),
      'duration_minutes': instance.durationMinutes,
      'still_image_url': instance.stillImageUrl,
    };

_AnimeWatchedDto _$AnimeWatchedDtoFromJson(Map<String, dynamic> json) =>
    _AnimeWatchedDto(
      episodesChanged: (json['episodes_changed'] as num).toInt(),
      episodesTotal: (json['episodes_total'] as num).toInt(),
    );

Map<String, dynamic> _$AnimeWatchedDtoToJson(_AnimeWatchedDto instance) =>
    <String, dynamic>{
      'episodes_changed': instance.episodesChanged,
      'episodes_total': instance.episodesTotal,
    };
