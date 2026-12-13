// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeSectionDto _$HomeSectionDtoFromJson(Map<String, dynamic> json) =>
    _HomeSectionDto(
      key: json['key'] as String,
      title: json['title'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => AnimeCardDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$HomeSectionDtoToJson(_HomeSectionDto instance) =>
    <String, dynamic>{
      'key': instance.key,
      'title': instance.title,
      'items': instance.items,
    };

_HomeResponseDto _$HomeResponseDtoFromJson(Map<String, dynamic> json) =>
    _HomeResponseDto(
      generatedAt: DateTime.parse(json['generated_at'] as String),
      seasonYear: (json['season_year'] as num).toInt(),
      seasonName: json['season_name'] as String,
      sections:
          (json['sections'] as List<dynamic>?)
              ?.map((e) => HomeSectionDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$HomeResponseDtoToJson(_HomeResponseDto instance) =>
    <String, dynamic>{
      'generated_at': instance.generatedAt.toIso8601String(),
      'season_year': instance.seasonYear,
      'season_name': instance.seasonName,
      'sections': instance.sections,
    };
