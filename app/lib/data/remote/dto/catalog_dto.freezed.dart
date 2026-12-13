// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnimeCardDto {

 String get id;@JsonKey(name: 'canonical_title') String get canonicalTitle;@JsonKey(name: 'title_romaji') String? get titleRomaji;@JsonKey(name: 'title_fr') String? get titleFr;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'banner_image_url') String? get bannerImageUrl;@JsonKey(name: 'logo_image_url') String? get logoImageUrl;@JsonKey(name: 'color_hex') String? get colorHex; String get kind; String get status;@JsonKey(name: 'season_year') int? get seasonYear;@JsonKey(name: 'average_score') double? get averageScore;@JsonKey(name: 'banner_uhd') bool? get bannerUhd;@JsonKey(name: 'duration_minutes') int? get durationMinutes;@JsonKey(name: 'number_of_episodes') int? get numberOfEpisodes; String? get synopsis; List<GenreDto> get genres;
/// Create a copy of AnimeCardDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeCardDtoCopyWith<AnimeCardDto> get copyWith => _$AnimeCardDtoCopyWithImpl<AnimeCardDto>(this as AnimeCardDto, _$identity);

  /// Serializes this AnimeCardDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeCardDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeCardDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.canonicalTitle, _this.canonicalTitle) || other.canonicalTitle == _this.canonicalTitle)&&(identical(other.titleRomaji, _this.titleRomaji) || other.titleRomaji == _this.titleRomaji)&&(identical(other.titleFr, _this.titleFr) || other.titleFr == _this.titleFr)&&(identical(other.coverImageUrl, _this.coverImageUrl) || other.coverImageUrl == _this.coverImageUrl)&&(identical(other.bannerImageUrl, _this.bannerImageUrl) || other.bannerImageUrl == _this.bannerImageUrl)&&(identical(other.logoImageUrl, _this.logoImageUrl) || other.logoImageUrl == _this.logoImageUrl)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.seasonYear, _this.seasonYear) || other.seasonYear == _this.seasonYear)&&(identical(other.averageScore, _this.averageScore) || other.averageScore == _this.averageScore)&&(identical(other.bannerUhd, _this.bannerUhd) || other.bannerUhd == _this.bannerUhd)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.numberOfEpisodes, _this.numberOfEpisodes) || other.numberOfEpisodes == _this.numberOfEpisodes)&&(identical(other.synopsis, _this.synopsis) || other.synopsis == _this.synopsis)&&const DeepCollectionEquality().equals(other.genres, _this.genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeCardDto;
  return Object.hash(runtimeType,_this.id,_this.canonicalTitle,_this.titleRomaji,_this.titleFr,_this.coverImageUrl,_this.bannerImageUrl,_this.logoImageUrl,_this.colorHex,_this.kind,_this.status,_this.seasonYear,_this.averageScore,_this.bannerUhd,_this.durationMinutes,_this.numberOfEpisodes,_this.synopsis,const DeepCollectionEquality().hash(_this.genres));
}

@override
String toString() {
  final _this = this as AnimeCardDto;
  return 'AnimeCardDto(id: ${_this.id}, canonicalTitle: ${_this.canonicalTitle}, titleRomaji: ${_this.titleRomaji}, titleFr: ${_this.titleFr}, coverImageUrl: ${_this.coverImageUrl}, bannerImageUrl: ${_this.bannerImageUrl}, logoImageUrl: ${_this.logoImageUrl}, colorHex: ${_this.colorHex}, kind: ${_this.kind}, status: ${_this.status}, seasonYear: ${_this.seasonYear}, averageScore: ${_this.averageScore}, bannerUhd: ${_this.bannerUhd}, durationMinutes: ${_this.durationMinutes}, numberOfEpisodes: ${_this.numberOfEpisodes}, synopsis: ${_this.synopsis}, genres: ${_this.genres})';
}


}

/// @nodoc
abstract mixin class $AnimeCardDtoCopyWith<$Res>  {
  factory $AnimeCardDtoCopyWith(AnimeCardDto value, $Res Function(AnimeCardDto) _then) = _$AnimeCardDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'canonical_title') String canonicalTitle,@JsonKey(name: 'title_romaji') String? titleRomaji,@JsonKey(name: 'title_fr') String? titleFr,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'color_hex') String? colorHex, String kind, String status,@JsonKey(name: 'season_year') int? seasonYear,@JsonKey(name: 'average_score') double? averageScore,@JsonKey(name: 'banner_uhd') bool? bannerUhd,@JsonKey(name: 'duration_minutes') int? durationMinutes,@JsonKey(name: 'number_of_episodes') int? numberOfEpisodes, String? synopsis, List<GenreDto> genres
});




}
/// @nodoc
class _$AnimeCardDtoCopyWithImpl<$Res>
    implements $AnimeCardDtoCopyWith<$Res> {
  _$AnimeCardDtoCopyWithImpl(this._self, this._then);

  final AnimeCardDto _self;
  final $Res Function(AnimeCardDto) _then;

/// Create a copy of AnimeCardDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? canonicalTitle = null,Object? titleRomaji = freezed,Object? titleFr = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? colorHex = freezed,Object? kind = null,Object? status = null,Object? seasonYear = freezed,Object? averageScore = freezed,Object? bannerUhd = freezed,Object? durationMinutes = freezed,Object? numberOfEpisodes = freezed,Object? synopsis = freezed,Object? genres = null,}) {
  return _then(AnimeCardDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,canonicalTitle: null == canonicalTitle ? _self.canonicalTitle : canonicalTitle // ignore: cast_nullable_to_non_nullable
as String,titleRomaji: freezed == titleRomaji ? _self.titleRomaji : titleRomaji // ignore: cast_nullable_to_non_nullable
as String?,titleFr: freezed == titleFr ? _self.titleFr : titleFr // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,seasonYear: freezed == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,bannerUhd: freezed == bannerUhd ? _self.bannerUhd : bannerUhd // ignore: cast_nullable_to_non_nullable
as bool?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,numberOfEpisodes: freezed == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<GenreDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeCardDto].
extension AnimeCardDtoPatterns on AnimeCardDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeCardDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeCardDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeCardDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeCardDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeCardDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeCardDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'canonical_title')  String canonicalTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji, @JsonKey(name: 'title_fr')  String? titleFr, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'average_score')  double? averageScore, @JsonKey(name: 'banner_uhd')  bool? bannerUhd, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes,  String? synopsis,  List<GenreDto> genres)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeCardDto() when $default != null:
return $default(_that.id,_that.canonicalTitle,_that.titleRomaji,_that.titleFr,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.seasonYear,_that.averageScore,_that.bannerUhd,_that.durationMinutes,_that.numberOfEpisodes,_that.synopsis,_that.genres);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'canonical_title')  String canonicalTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji, @JsonKey(name: 'title_fr')  String? titleFr, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'average_score')  double? averageScore, @JsonKey(name: 'banner_uhd')  bool? bannerUhd, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes,  String? synopsis,  List<GenreDto> genres)  $default,) {final _that = this;
switch (_that) {
case _AnimeCardDto():
return $default(_that.id,_that.canonicalTitle,_that.titleRomaji,_that.titleFr,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.seasonYear,_that.averageScore,_that.bannerUhd,_that.durationMinutes,_that.numberOfEpisodes,_that.synopsis,_that.genres);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'canonical_title')  String canonicalTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji, @JsonKey(name: 'title_fr')  String? titleFr, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'average_score')  double? averageScore, @JsonKey(name: 'banner_uhd')  bool? bannerUhd, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes,  String? synopsis,  List<GenreDto> genres)?  $default,) {final _that = this;
switch (_that) {
case _AnimeCardDto() when $default != null:
return $default(_that.id,_that.canonicalTitle,_that.titleRomaji,_that.titleFr,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.seasonYear,_that.averageScore,_that.bannerUhd,_that.durationMinutes,_that.numberOfEpisodes,_that.synopsis,_that.genres);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeCardDto implements AnimeCardDto {
  const _AnimeCardDto({required this.id, @JsonKey(name: 'canonical_title') required this.canonicalTitle, @JsonKey(name: 'title_romaji') this.titleRomaji, @JsonKey(name: 'title_fr') this.titleFr, @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'banner_image_url') this.bannerImageUrl, @JsonKey(name: 'logo_image_url') this.logoImageUrl, @JsonKey(name: 'color_hex') this.colorHex, required this.kind, required this.status, @JsonKey(name: 'season_year') this.seasonYear, @JsonKey(name: 'average_score') this.averageScore, @JsonKey(name: 'banner_uhd') this.bannerUhd, @JsonKey(name: 'duration_minutes') this.durationMinutes, @JsonKey(name: 'number_of_episodes') this.numberOfEpisodes, this.synopsis,  List<GenreDto> genres = const []}): _genres = genres;
  factory _AnimeCardDto.fromJson(Map<String, dynamic> json) => _$AnimeCardDtoFromJson(json);

@override final  String id;
@override@JsonKey(name: 'canonical_title') final  String canonicalTitle;
@override@JsonKey(name: 'title_romaji') final  String? titleRomaji;
@override@JsonKey(name: 'title_fr') final  String? titleFr;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'banner_image_url') final  String? bannerImageUrl;
@override@JsonKey(name: 'logo_image_url') final  String? logoImageUrl;
@override@JsonKey(name: 'color_hex') final  String? colorHex;
@override final  String kind;
@override final  String status;
@override@JsonKey(name: 'season_year') final  int? seasonYear;
@override@JsonKey(name: 'average_score') final  double? averageScore;
@override@JsonKey(name: 'banner_uhd') final  bool? bannerUhd;
@override@JsonKey(name: 'duration_minutes') final  int? durationMinutes;
@override@JsonKey(name: 'number_of_episodes') final  int? numberOfEpisodes;
@override final  String? synopsis;
 final  List<GenreDto> _genres;
@override@JsonKey() List<GenreDto> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}


/// Create a copy of AnimeCardDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeCardDtoCopyWith<_AnimeCardDto> get copyWith => __$AnimeCardDtoCopyWithImpl<_AnimeCardDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeCardDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeCardDto&&(identical(other.id, id) || other.id == id)&&(identical(other.canonicalTitle, canonicalTitle) || other.canonicalTitle == canonicalTitle)&&(identical(other.titleRomaji, titleRomaji) || other.titleRomaji == titleRomaji)&&(identical(other.titleFr, titleFr) || other.titleFr == titleFr)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.bannerImageUrl, bannerImageUrl) || other.bannerImageUrl == bannerImageUrl)&&(identical(other.logoImageUrl, logoImageUrl) || other.logoImageUrl == logoImageUrl)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.seasonYear, seasonYear) || other.seasonYear == seasonYear)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore)&&(identical(other.bannerUhd, bannerUhd) || other.bannerUhd == bannerUhd)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.numberOfEpisodes, numberOfEpisodes) || other.numberOfEpisodes == numberOfEpisodes)&&(identical(other.synopsis, synopsis) || other.synopsis == synopsis)&&const DeepCollectionEquality().equals(other.genres, _genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,canonicalTitle,titleRomaji,titleFr,coverImageUrl,bannerImageUrl,logoImageUrl,colorHex,kind,status,seasonYear,averageScore,bannerUhd,durationMinutes,numberOfEpisodes,synopsis,const DeepCollectionEquality().hash(_genres));
}

@override
String toString() {
    return 'AnimeCardDto(id: $id, canonicalTitle: $canonicalTitle, titleRomaji: $titleRomaji, titleFr: $titleFr, coverImageUrl: $coverImageUrl, bannerImageUrl: $bannerImageUrl, logoImageUrl: $logoImageUrl, colorHex: $colorHex, kind: $kind, status: $status, seasonYear: $seasonYear, averageScore: $averageScore, bannerUhd: $bannerUhd, durationMinutes: $durationMinutes, numberOfEpisodes: $numberOfEpisodes, synopsis: $synopsis, genres: $genres)';
}


}

/// @nodoc
abstract mixin class _$AnimeCardDtoCopyWith<$Res> implements $AnimeCardDtoCopyWith<$Res> {
  factory _$AnimeCardDtoCopyWith(_AnimeCardDto value, $Res Function(_AnimeCardDto) _then) = __$AnimeCardDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'canonical_title') String canonicalTitle,@JsonKey(name: 'title_romaji') String? titleRomaji,@JsonKey(name: 'title_fr') String? titleFr,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'color_hex') String? colorHex, String kind, String status,@JsonKey(name: 'season_year') int? seasonYear,@JsonKey(name: 'average_score') double? averageScore,@JsonKey(name: 'banner_uhd') bool? bannerUhd,@JsonKey(name: 'duration_minutes') int? durationMinutes,@JsonKey(name: 'number_of_episodes') int? numberOfEpisodes, String? synopsis, List<GenreDto> genres
});




}
/// @nodoc
class __$AnimeCardDtoCopyWithImpl<$Res>
    implements _$AnimeCardDtoCopyWith<$Res> {
  __$AnimeCardDtoCopyWithImpl(this._self, this._then);

  final _AnimeCardDto _self;
  final $Res Function(_AnimeCardDto) _then;

/// Create a copy of AnimeCardDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? canonicalTitle = null,Object? titleRomaji = freezed,Object? titleFr = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? colorHex = freezed,Object? kind = null,Object? status = null,Object? seasonYear = freezed,Object? averageScore = freezed,Object? bannerUhd = freezed,Object? durationMinutes = freezed,Object? numberOfEpisodes = freezed,Object? synopsis = freezed,Object? genres = null,}) {
  return _then(_AnimeCardDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,canonicalTitle: null == canonicalTitle ? _self.canonicalTitle : canonicalTitle // ignore: cast_nullable_to_non_nullable
as String,titleRomaji: freezed == titleRomaji ? _self.titleRomaji : titleRomaji // ignore: cast_nullable_to_non_nullable
as String?,titleFr: freezed == titleFr ? _self.titleFr : titleFr // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,seasonYear: freezed == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,bannerUhd: freezed == bannerUhd ? _self.bannerUhd : bannerUhd // ignore: cast_nullable_to_non_nullable
as bool?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,numberOfEpisodes: freezed == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<GenreDto>,
  ));
}


}


/// @nodoc
mixin _$GenreDto {

 String get slug;@JsonKey(name: 'name_fr') String get nameFr;
/// Create a copy of GenreDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenreDtoCopyWith<GenreDto> get copyWith => _$GenreDtoCopyWithImpl<GenreDto>(this as GenreDto, _$identity);

  /// Serializes this GenreDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GenreDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenreDto&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.nameFr, _this.nameFr) || other.nameFr == _this.nameFr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GenreDto;
  return Object.hash(runtimeType,_this.slug,_this.nameFr);
}

@override
String toString() {
  final _this = this as GenreDto;
  return 'GenreDto(slug: ${_this.slug}, nameFr: ${_this.nameFr})';
}


}

/// @nodoc
abstract mixin class $GenreDtoCopyWith<$Res>  {
  factory $GenreDtoCopyWith(GenreDto value, $Res Function(GenreDto) _then) = _$GenreDtoCopyWithImpl;
@useResult
$Res call({
 String slug,@JsonKey(name: 'name_fr') String nameFr
});




}
/// @nodoc
class _$GenreDtoCopyWithImpl<$Res>
    implements $GenreDtoCopyWith<$Res> {
  _$GenreDtoCopyWithImpl(this._self, this._then);

  final GenreDto _self;
  final $Res Function(GenreDto) _then;

/// Create a copy of GenreDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? nameFr = null,}) {
  return _then(GenreDto(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,nameFr: null == nameFr ? _self.nameFr : nameFr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GenreDto].
extension GenreDtoPatterns on GenreDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenreDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenreDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenreDto value)  $default,){
final _that = this;
switch (_that) {
case _GenreDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenreDto value)?  $default,){
final _that = this;
switch (_that) {
case _GenreDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug, @JsonKey(name: 'name_fr')  String nameFr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenreDto() when $default != null:
return $default(_that.slug,_that.nameFr);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug, @JsonKey(name: 'name_fr')  String nameFr)  $default,) {final _that = this;
switch (_that) {
case _GenreDto():
return $default(_that.slug,_that.nameFr);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug, @JsonKey(name: 'name_fr')  String nameFr)?  $default,) {final _that = this;
switch (_that) {
case _GenreDto() when $default != null:
return $default(_that.slug,_that.nameFr);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GenreDto implements GenreDto {
  const _GenreDto({required this.slug, @JsonKey(name: 'name_fr') required this.nameFr});
  factory _GenreDto.fromJson(Map<String, dynamic> json) => _$GenreDtoFromJson(json);

@override final  String slug;
@override@JsonKey(name: 'name_fr') final  String nameFr;

/// Create a copy of GenreDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenreDtoCopyWith<_GenreDto> get copyWith => __$GenreDtoCopyWithImpl<_GenreDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenreDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenreDto&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.nameFr, nameFr) || other.nameFr == nameFr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slug,nameFr);
}

@override
String toString() {
    return 'GenreDto(slug: $slug, nameFr: $nameFr)';
}


}

/// @nodoc
abstract mixin class _$GenreDtoCopyWith<$Res> implements $GenreDtoCopyWith<$Res> {
  factory _$GenreDtoCopyWith(_GenreDto value, $Res Function(_GenreDto) _then) = __$GenreDtoCopyWithImpl;
@override @useResult
$Res call({
 String slug,@JsonKey(name: 'name_fr') String nameFr
});




}
/// @nodoc
class __$GenreDtoCopyWithImpl<$Res>
    implements _$GenreDtoCopyWith<$Res> {
  __$GenreDtoCopyWithImpl(this._self, this._then);

  final _GenreDto _self;
  final $Res Function(_GenreDto) _then;

/// Create a copy of GenreDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? nameFr = null,}) {
  return _then(_GenreDto(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,nameFr: null == nameFr ? _self.nameFr : nameFr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$VoiceActorDto {

 String get name;@JsonKey(name: 'image_url') String? get imageUrl; String? get language;
/// Create a copy of VoiceActorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceActorDtoCopyWith<VoiceActorDto> get copyWith => _$VoiceActorDtoCopyWithImpl<VoiceActorDto>(this as VoiceActorDto, _$identity);

  /// Serializes this VoiceActorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VoiceActorDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceActorDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.language, _this.language) || other.language == _this.language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VoiceActorDto;
  return Object.hash(runtimeType,_this.name,_this.imageUrl,_this.language);
}

@override
String toString() {
  final _this = this as VoiceActorDto;
  return 'VoiceActorDto(name: ${_this.name}, imageUrl: ${_this.imageUrl}, language: ${_this.language})';
}


}

/// @nodoc
abstract mixin class $VoiceActorDtoCopyWith<$Res>  {
  factory $VoiceActorDtoCopyWith(VoiceActorDto value, $Res Function(VoiceActorDto) _then) = _$VoiceActorDtoCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'image_url') String? imageUrl, String? language
});




}
/// @nodoc
class _$VoiceActorDtoCopyWithImpl<$Res>
    implements $VoiceActorDtoCopyWith<$Res> {
  _$VoiceActorDtoCopyWithImpl(this._self, this._then);

  final VoiceActorDto _self;
  final $Res Function(VoiceActorDto) _then;

/// Create a copy of VoiceActorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? imageUrl = freezed,Object? language = freezed,}) {
  return _then(VoiceActorDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceActorDto].
extension VoiceActorDtoPatterns on VoiceActorDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceActorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceActorDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceActorDto value)  $default,){
final _that = this;
switch (_that) {
case _VoiceActorDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceActorDto value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceActorDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'image_url')  String? imageUrl,  String? language)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceActorDto() when $default != null:
return $default(_that.name,_that.imageUrl,_that.language);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'image_url')  String? imageUrl,  String? language)  $default,) {final _that = this;
switch (_that) {
case _VoiceActorDto():
return $default(_that.name,_that.imageUrl,_that.language);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'image_url')  String? imageUrl,  String? language)?  $default,) {final _that = this;
switch (_that) {
case _VoiceActorDto() when $default != null:
return $default(_that.name,_that.imageUrl,_that.language);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VoiceActorDto implements VoiceActorDto {
  const _VoiceActorDto({this.name = '', @JsonKey(name: 'image_url') this.imageUrl, this.language});
  factory _VoiceActorDto.fromJson(Map<String, dynamic> json) => _$VoiceActorDtoFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override final  String? language;

/// Create a copy of VoiceActorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceActorDtoCopyWith<_VoiceActorDto> get copyWith => __$VoiceActorDtoCopyWithImpl<_VoiceActorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VoiceActorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceActorDto&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,imageUrl,language);
}

@override
String toString() {
    return 'VoiceActorDto(name: $name, imageUrl: $imageUrl, language: $language)';
}


}

/// @nodoc
abstract mixin class _$VoiceActorDtoCopyWith<$Res> implements $VoiceActorDtoCopyWith<$Res> {
  factory _$VoiceActorDtoCopyWith(_VoiceActorDto value, $Res Function(_VoiceActorDto) _then) = __$VoiceActorDtoCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'image_url') String? imageUrl, String? language
});




}
/// @nodoc
class __$VoiceActorDtoCopyWithImpl<$Res>
    implements _$VoiceActorDtoCopyWith<$Res> {
  __$VoiceActorDtoCopyWithImpl(this._self, this._then);

  final _VoiceActorDto _self;
  final $Res Function(_VoiceActorDto) _then;

/// Create a copy of VoiceActorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? imageUrl = freezed,Object? language = freezed,}) {
  return _then(_VoiceActorDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CharacterDto {

 String get name;@JsonKey(name: 'image_url') String? get imageUrl; String? get role;@JsonKey(name: 'voice_actors') List<VoiceActorDto> get voiceActors;
/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterDtoCopyWith<CharacterDto> get copyWith => _$CharacterDtoCopyWithImpl<CharacterDto>(this as CharacterDto, _$identity);

  /// Serializes this CharacterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CharacterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.role, _this.role) || other.role == _this.role)&&const DeepCollectionEquality().equals(other.voiceActors, _this.voiceActors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CharacterDto;
  return Object.hash(runtimeType,_this.name,_this.imageUrl,_this.role,const DeepCollectionEquality().hash(_this.voiceActors));
}

@override
String toString() {
  final _this = this as CharacterDto;
  return 'CharacterDto(name: ${_this.name}, imageUrl: ${_this.imageUrl}, role: ${_this.role}, voiceActors: ${_this.voiceActors})';
}


}

/// @nodoc
abstract mixin class $CharacterDtoCopyWith<$Res>  {
  factory $CharacterDtoCopyWith(CharacterDto value, $Res Function(CharacterDto) _then) = _$CharacterDtoCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'image_url') String? imageUrl, String? role,@JsonKey(name: 'voice_actors') List<VoiceActorDto> voiceActors
});




}
/// @nodoc
class _$CharacterDtoCopyWithImpl<$Res>
    implements $CharacterDtoCopyWith<$Res> {
  _$CharacterDtoCopyWithImpl(this._self, this._then);

  final CharacterDto _self;
  final $Res Function(CharacterDto) _then;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? imageUrl = freezed,Object? role = freezed,Object? voiceActors = null,}) {
  return _then(CharacterDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,voiceActors: null == voiceActors ? _self.voiceActors : voiceActors // ignore: cast_nullable_to_non_nullable
as List<VoiceActorDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterDto].
extension CharacterDtoPatterns on CharacterDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterDto value)  $default,){
final _that = this;
switch (_that) {
case _CharacterDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterDto value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'image_url')  String? imageUrl,  String? role, @JsonKey(name: 'voice_actors')  List<VoiceActorDto> voiceActors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that.name,_that.imageUrl,_that.role,_that.voiceActors);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'image_url')  String? imageUrl,  String? role, @JsonKey(name: 'voice_actors')  List<VoiceActorDto> voiceActors)  $default,) {final _that = this;
switch (_that) {
case _CharacterDto():
return $default(_that.name,_that.imageUrl,_that.role,_that.voiceActors);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'image_url')  String? imageUrl,  String? role, @JsonKey(name: 'voice_actors')  List<VoiceActorDto> voiceActors)?  $default,) {final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that.name,_that.imageUrl,_that.role,_that.voiceActors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CharacterDto implements CharacterDto {
  const _CharacterDto({this.name = '', @JsonKey(name: 'image_url') this.imageUrl, this.role, @JsonKey(name: 'voice_actors')  List<VoiceActorDto> voiceActors = const <VoiceActorDto>[]}): _voiceActors = voiceActors;
  factory _CharacterDto.fromJson(Map<String, dynamic> json) => _$CharacterDtoFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override final  String? role;
 final  List<VoiceActorDto> _voiceActors;
@override@JsonKey(name: 'voice_actors') List<VoiceActorDto> get voiceActors {
  if (_voiceActors is EqualUnmodifiableListView) return _voiceActors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_voiceActors);
}


/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterDtoCopyWith<_CharacterDto> get copyWith => __$CharacterDtoCopyWithImpl<_CharacterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterDto&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.role, role) || other.role == role)&&const DeepCollectionEquality().equals(other.voiceActors, _voiceActors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,imageUrl,role,const DeepCollectionEquality().hash(_voiceActors));
}

@override
String toString() {
    return 'CharacterDto(name: $name, imageUrl: $imageUrl, role: $role, voiceActors: $voiceActors)';
}


}

/// @nodoc
abstract mixin class _$CharacterDtoCopyWith<$Res> implements $CharacterDtoCopyWith<$Res> {
  factory _$CharacterDtoCopyWith(_CharacterDto value, $Res Function(_CharacterDto) _then) = __$CharacterDtoCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'image_url') String? imageUrl, String? role,@JsonKey(name: 'voice_actors') List<VoiceActorDto> voiceActors
});




}
/// @nodoc
class __$CharacterDtoCopyWithImpl<$Res>
    implements _$CharacterDtoCopyWith<$Res> {
  __$CharacterDtoCopyWithImpl(this._self, this._then);

  final _CharacterDto _self;
  final $Res Function(_CharacterDto) _then;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? imageUrl = freezed,Object? role = freezed,Object? voiceActors = null,}) {
  return _then(_CharacterDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,voiceActors: null == voiceActors ? _self._voiceActors : voiceActors // ignore: cast_nullable_to_non_nullable
as List<VoiceActorDto>,
  ));
}


}


/// @nodoc
mixin _$SeasonDto {

@JsonKey(name: 'season_number') int get seasonNumber; String? get title;@JsonKey(name: 'episode_count') int? get episodeCount;
/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeasonDtoCopyWith<SeasonDto> get copyWith => _$SeasonDtoCopyWithImpl<SeasonDto>(this as SeasonDto, _$identity);

  /// Serializes this SeasonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeasonDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonDto&&(identical(other.seasonNumber, _this.seasonNumber) || other.seasonNumber == _this.seasonNumber)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.episodeCount, _this.episodeCount) || other.episodeCount == _this.episodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeasonDto;
  return Object.hash(runtimeType,_this.seasonNumber,_this.title,_this.episodeCount);
}

@override
String toString() {
  final _this = this as SeasonDto;
  return 'SeasonDto(seasonNumber: ${_this.seasonNumber}, title: ${_this.title}, episodeCount: ${_this.episodeCount})';
}


}

/// @nodoc
abstract mixin class $SeasonDtoCopyWith<$Res>  {
  factory $SeasonDtoCopyWith(SeasonDto value, $Res Function(SeasonDto) _then) = _$SeasonDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'season_number') int seasonNumber, String? title,@JsonKey(name: 'episode_count') int? episodeCount
});




}
/// @nodoc
class _$SeasonDtoCopyWithImpl<$Res>
    implements $SeasonDtoCopyWith<$Res> {
  _$SeasonDtoCopyWithImpl(this._self, this._then);

  final SeasonDto _self;
  final $Res Function(SeasonDto) _then;

/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seasonNumber = null,Object? title = freezed,Object? episodeCount = freezed,}) {
  return _then(SeasonDto(
seasonNumber: null == seasonNumber ? _self.seasonNumber : seasonNumber // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SeasonDto].
extension SeasonDtoPatterns on SeasonDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeasonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeasonDto value)  $default,){
final _that = this;
switch (_that) {
case _SeasonDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeasonDto value)?  $default,){
final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'season_number')  int seasonNumber,  String? title, @JsonKey(name: 'episode_count')  int? episodeCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that.seasonNumber,_that.title,_that.episodeCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'season_number')  int seasonNumber,  String? title, @JsonKey(name: 'episode_count')  int? episodeCount)  $default,) {final _that = this;
switch (_that) {
case _SeasonDto():
return $default(_that.seasonNumber,_that.title,_that.episodeCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'season_number')  int seasonNumber,  String? title, @JsonKey(name: 'episode_count')  int? episodeCount)?  $default,) {final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that.seasonNumber,_that.title,_that.episodeCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeasonDto implements SeasonDto {
  const _SeasonDto({@JsonKey(name: 'season_number') required this.seasonNumber, this.title, @JsonKey(name: 'episode_count') this.episodeCount});
  factory _SeasonDto.fromJson(Map<String, dynamic> json) => _$SeasonDtoFromJson(json);

@override@JsonKey(name: 'season_number') final  int seasonNumber;
@override final  String? title;
@override@JsonKey(name: 'episode_count') final  int? episodeCount;

/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeasonDtoCopyWith<_SeasonDto> get copyWith => __$SeasonDtoCopyWithImpl<_SeasonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeasonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeasonDto&&(identical(other.seasonNumber, seasonNumber) || other.seasonNumber == seasonNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.episodeCount, episodeCount) || other.episodeCount == episodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,seasonNumber,title,episodeCount);
}

@override
String toString() {
    return 'SeasonDto(seasonNumber: $seasonNumber, title: $title, episodeCount: $episodeCount)';
}


}

/// @nodoc
abstract mixin class _$SeasonDtoCopyWith<$Res> implements $SeasonDtoCopyWith<$Res> {
  factory _$SeasonDtoCopyWith(_SeasonDto value, $Res Function(_SeasonDto) _then) = __$SeasonDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'season_number') int seasonNumber, String? title,@JsonKey(name: 'episode_count') int? episodeCount
});




}
/// @nodoc
class __$SeasonDtoCopyWithImpl<$Res>
    implements _$SeasonDtoCopyWith<$Res> {
  __$SeasonDtoCopyWithImpl(this._self, this._then);

  final _SeasonDto _self;
  final $Res Function(_SeasonDto) _then;

/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seasonNumber = null,Object? title = freezed,Object? episodeCount = freezed,}) {
  return _then(_SeasonDto(
seasonNumber: null == seasonNumber ? _self.seasonNumber : seasonNumber // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$SourceDto {

 String get id;@JsonKey(name: 'info_hash') String get infoHash;@JsonKey(name: 'magnet_uri') String get magnetUri; String get resolution;@JsonKey(name: 'video_codec') String get videoCodec;@JsonKey(name: 'audio_codec') String get audioCodec;@JsonKey(name: 'language_kind') String get languageKind;@JsonKey(name: 'audio_langs') List<String> get audioLangs;@JsonKey(name: 'sub_langs') List<String> get subLangs;@JsonKey(name: 'source_platform') String get sourcePlatform;@JsonKey(name: 'size_bytes') int get sizeBytes; int get seeders; int get leechers; List<String> get flags;@JsonKey(name: 'release_group') String? get releaseGroup;@JsonKey(name: 'published_at') DateTime? get publishedAt; double get score;@JsonKey(name: 'is_default') bool get isDefault;@JsonKey(name: 'swarm_health') String get swarmHealth; String get reason;@JsonKey(name: 'supports_inline_language_switch') bool get supportsInlineLanguageSwitch;
/// Create a copy of SourceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceDtoCopyWith<SourceDto> get copyWith => _$SourceDtoCopyWithImpl<SourceDto>(this as SourceDto, _$identity);

  /// Serializes this SourceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.infoHash, _this.infoHash) || other.infoHash == _this.infoHash)&&(identical(other.magnetUri, _this.magnetUri) || other.magnetUri == _this.magnetUri)&&(identical(other.resolution, _this.resolution) || other.resolution == _this.resolution)&&(identical(other.videoCodec, _this.videoCodec) || other.videoCodec == _this.videoCodec)&&(identical(other.audioCodec, _this.audioCodec) || other.audioCodec == _this.audioCodec)&&(identical(other.languageKind, _this.languageKind) || other.languageKind == _this.languageKind)&&const DeepCollectionEquality().equals(other.audioLangs, _this.audioLangs)&&const DeepCollectionEquality().equals(other.subLangs, _this.subLangs)&&(identical(other.sourcePlatform, _this.sourcePlatform) || other.sourcePlatform == _this.sourcePlatform)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.seeders, _this.seeders) || other.seeders == _this.seeders)&&(identical(other.leechers, _this.leechers) || other.leechers == _this.leechers)&&const DeepCollectionEquality().equals(other.flags, _this.flags)&&(identical(other.releaseGroup, _this.releaseGroup) || other.releaseGroup == _this.releaseGroup)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault)&&(identical(other.swarmHealth, _this.swarmHealth) || other.swarmHealth == _this.swarmHealth)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.supportsInlineLanguageSwitch, _this.supportsInlineLanguageSwitch) || other.supportsInlineLanguageSwitch == _this.supportsInlineLanguageSwitch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceDto;
  return Object.hashAll([runtimeType,_this.id,_this.infoHash,_this.magnetUri,_this.resolution,_this.videoCodec,_this.audioCodec,_this.languageKind,const DeepCollectionEquality().hash(_this.audioLangs),const DeepCollectionEquality().hash(_this.subLangs),_this.sourcePlatform,_this.sizeBytes,_this.seeders,_this.leechers,const DeepCollectionEquality().hash(_this.flags),_this.releaseGroup,_this.publishedAt,_this.score,_this.isDefault,_this.swarmHealth,_this.reason,_this.supportsInlineLanguageSwitch]);
}

@override
String toString() {
  final _this = this as SourceDto;
  return 'SourceDto(id: ${_this.id}, infoHash: ${_this.infoHash}, magnetUri: ${_this.magnetUri}, resolution: ${_this.resolution}, videoCodec: ${_this.videoCodec}, audioCodec: ${_this.audioCodec}, languageKind: ${_this.languageKind}, audioLangs: ${_this.audioLangs}, subLangs: ${_this.subLangs}, sourcePlatform: ${_this.sourcePlatform}, sizeBytes: ${_this.sizeBytes}, seeders: ${_this.seeders}, leechers: ${_this.leechers}, flags: ${_this.flags}, releaseGroup: ${_this.releaseGroup}, publishedAt: ${_this.publishedAt}, score: ${_this.score}, isDefault: ${_this.isDefault}, swarmHealth: ${_this.swarmHealth}, reason: ${_this.reason}, supportsInlineLanguageSwitch: ${_this.supportsInlineLanguageSwitch})';
}


}

/// @nodoc
abstract mixin class $SourceDtoCopyWith<$Res>  {
  factory $SourceDtoCopyWith(SourceDto value, $Res Function(SourceDto) _then) = _$SourceDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'info_hash') String infoHash,@JsonKey(name: 'magnet_uri') String magnetUri, String resolution,@JsonKey(name: 'video_codec') String videoCodec,@JsonKey(name: 'audio_codec') String audioCodec,@JsonKey(name: 'language_kind') String languageKind,@JsonKey(name: 'audio_langs') List<String> audioLangs,@JsonKey(name: 'sub_langs') List<String> subLangs,@JsonKey(name: 'source_platform') String sourcePlatform,@JsonKey(name: 'size_bytes') int sizeBytes, int seeders, int leechers, List<String> flags,@JsonKey(name: 'release_group') String? releaseGroup,@JsonKey(name: 'published_at') DateTime? publishedAt, double score,@JsonKey(name: 'is_default') bool isDefault,@JsonKey(name: 'swarm_health') String swarmHealth, String reason,@JsonKey(name: 'supports_inline_language_switch') bool supportsInlineLanguageSwitch
});




}
/// @nodoc
class _$SourceDtoCopyWithImpl<$Res>
    implements $SourceDtoCopyWith<$Res> {
  _$SourceDtoCopyWithImpl(this._self, this._then);

  final SourceDto _self;
  final $Res Function(SourceDto) _then;

/// Create a copy of SourceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? infoHash = null,Object? magnetUri = null,Object? resolution = null,Object? videoCodec = null,Object? audioCodec = null,Object? languageKind = null,Object? audioLangs = null,Object? subLangs = null,Object? sourcePlatform = null,Object? sizeBytes = null,Object? seeders = null,Object? leechers = null,Object? flags = null,Object? releaseGroup = freezed,Object? publishedAt = freezed,Object? score = null,Object? isDefault = null,Object? swarmHealth = null,Object? reason = null,Object? supportsInlineLanguageSwitch = null,}) {
  return _then(SourceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,infoHash: null == infoHash ? _self.infoHash : infoHash // ignore: cast_nullable_to_non_nullable
as String,magnetUri: null == magnetUri ? _self.magnetUri : magnetUri // ignore: cast_nullable_to_non_nullable
as String,resolution: null == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String,videoCodec: null == videoCodec ? _self.videoCodec : videoCodec // ignore: cast_nullable_to_non_nullable
as String,audioCodec: null == audioCodec ? _self.audioCodec : audioCodec // ignore: cast_nullable_to_non_nullable
as String,languageKind: null == languageKind ? _self.languageKind : languageKind // ignore: cast_nullable_to_non_nullable
as String,audioLangs: null == audioLangs ? _self.audioLangs : audioLangs // ignore: cast_nullable_to_non_nullable
as List<String>,subLangs: null == subLangs ? _self.subLangs : subLangs // ignore: cast_nullable_to_non_nullable
as List<String>,sourcePlatform: null == sourcePlatform ? _self.sourcePlatform : sourcePlatform // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,seeders: null == seeders ? _self.seeders : seeders // ignore: cast_nullable_to_non_nullable
as int,leechers: null == leechers ? _self.leechers : leechers // ignore: cast_nullable_to_non_nullable
as int,flags: null == flags ? _self.flags : flags // ignore: cast_nullable_to_non_nullable
as List<String>,releaseGroup: freezed == releaseGroup ? _self.releaseGroup : releaseGroup // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,swarmHealth: null == swarmHealth ? _self.swarmHealth : swarmHealth // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,supportsInlineLanguageSwitch: null == supportsInlineLanguageSwitch ? _self.supportsInlineLanguageSwitch : supportsInlineLanguageSwitch // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceDto].
extension SourceDtoPatterns on SourceDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceDto value)  $default,){
final _that = this;
switch (_that) {
case _SourceDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceDto value)?  $default,){
final _that = this;
switch (_that) {
case _SourceDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'info_hash')  String infoHash, @JsonKey(name: 'magnet_uri')  String magnetUri,  String resolution, @JsonKey(name: 'video_codec')  String videoCodec, @JsonKey(name: 'audio_codec')  String audioCodec, @JsonKey(name: 'language_kind')  String languageKind, @JsonKey(name: 'audio_langs')  List<String> audioLangs, @JsonKey(name: 'sub_langs')  List<String> subLangs, @JsonKey(name: 'source_platform')  String sourcePlatform, @JsonKey(name: 'size_bytes')  int sizeBytes,  int seeders,  int leechers,  List<String> flags, @JsonKey(name: 'release_group')  String? releaseGroup, @JsonKey(name: 'published_at')  DateTime? publishedAt,  double score, @JsonKey(name: 'is_default')  bool isDefault, @JsonKey(name: 'swarm_health')  String swarmHealth,  String reason, @JsonKey(name: 'supports_inline_language_switch')  bool supportsInlineLanguageSwitch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceDto() when $default != null:
return $default(_that.id,_that.infoHash,_that.magnetUri,_that.resolution,_that.videoCodec,_that.audioCodec,_that.languageKind,_that.audioLangs,_that.subLangs,_that.sourcePlatform,_that.sizeBytes,_that.seeders,_that.leechers,_that.flags,_that.releaseGroup,_that.publishedAt,_that.score,_that.isDefault,_that.swarmHealth,_that.reason,_that.supportsInlineLanguageSwitch);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'info_hash')  String infoHash, @JsonKey(name: 'magnet_uri')  String magnetUri,  String resolution, @JsonKey(name: 'video_codec')  String videoCodec, @JsonKey(name: 'audio_codec')  String audioCodec, @JsonKey(name: 'language_kind')  String languageKind, @JsonKey(name: 'audio_langs')  List<String> audioLangs, @JsonKey(name: 'sub_langs')  List<String> subLangs, @JsonKey(name: 'source_platform')  String sourcePlatform, @JsonKey(name: 'size_bytes')  int sizeBytes,  int seeders,  int leechers,  List<String> flags, @JsonKey(name: 'release_group')  String? releaseGroup, @JsonKey(name: 'published_at')  DateTime? publishedAt,  double score, @JsonKey(name: 'is_default')  bool isDefault, @JsonKey(name: 'swarm_health')  String swarmHealth,  String reason, @JsonKey(name: 'supports_inline_language_switch')  bool supportsInlineLanguageSwitch)  $default,) {final _that = this;
switch (_that) {
case _SourceDto():
return $default(_that.id,_that.infoHash,_that.magnetUri,_that.resolution,_that.videoCodec,_that.audioCodec,_that.languageKind,_that.audioLangs,_that.subLangs,_that.sourcePlatform,_that.sizeBytes,_that.seeders,_that.leechers,_that.flags,_that.releaseGroup,_that.publishedAt,_that.score,_that.isDefault,_that.swarmHealth,_that.reason,_that.supportsInlineLanguageSwitch);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'info_hash')  String infoHash, @JsonKey(name: 'magnet_uri')  String magnetUri,  String resolution, @JsonKey(name: 'video_codec')  String videoCodec, @JsonKey(name: 'audio_codec')  String audioCodec, @JsonKey(name: 'language_kind')  String languageKind, @JsonKey(name: 'audio_langs')  List<String> audioLangs, @JsonKey(name: 'sub_langs')  List<String> subLangs, @JsonKey(name: 'source_platform')  String sourcePlatform, @JsonKey(name: 'size_bytes')  int sizeBytes,  int seeders,  int leechers,  List<String> flags, @JsonKey(name: 'release_group')  String? releaseGroup, @JsonKey(name: 'published_at')  DateTime? publishedAt,  double score, @JsonKey(name: 'is_default')  bool isDefault, @JsonKey(name: 'swarm_health')  String swarmHealth,  String reason, @JsonKey(name: 'supports_inline_language_switch')  bool supportsInlineLanguageSwitch)?  $default,) {final _that = this;
switch (_that) {
case _SourceDto() when $default != null:
return $default(_that.id,_that.infoHash,_that.magnetUri,_that.resolution,_that.videoCodec,_that.audioCodec,_that.languageKind,_that.audioLangs,_that.subLangs,_that.sourcePlatform,_that.sizeBytes,_that.seeders,_that.leechers,_that.flags,_that.releaseGroup,_that.publishedAt,_that.score,_that.isDefault,_that.swarmHealth,_that.reason,_that.supportsInlineLanguageSwitch);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SourceDto implements SourceDto {
  const _SourceDto({required this.id, @JsonKey(name: 'info_hash') required this.infoHash, @JsonKey(name: 'magnet_uri') required this.magnetUri, required this.resolution, @JsonKey(name: 'video_codec') required this.videoCodec, @JsonKey(name: 'audio_codec') required this.audioCodec, @JsonKey(name: 'language_kind') required this.languageKind, @JsonKey(name: 'audio_langs')  List<String> audioLangs = const [], @JsonKey(name: 'sub_langs')  List<String> subLangs = const [], @JsonKey(name: 'source_platform') required this.sourcePlatform, @JsonKey(name: 'size_bytes') required this.sizeBytes, required this.seeders, required this.leechers,  List<String> flags = const [], @JsonKey(name: 'release_group') this.releaseGroup, @JsonKey(name: 'published_at') this.publishedAt, this.score = 0.0, @JsonKey(name: 'is_default') this.isDefault = false, @JsonKey(name: 'swarm_health') this.swarmHealth = 'poor', this.reason = '', @JsonKey(name: 'supports_inline_language_switch') this.supportsInlineLanguageSwitch = false}): _audioLangs = audioLangs,_subLangs = subLangs,_flags = flags;
  factory _SourceDto.fromJson(Map<String, dynamic> json) => _$SourceDtoFromJson(json);

@override final  String id;
@override@JsonKey(name: 'info_hash') final  String infoHash;
@override@JsonKey(name: 'magnet_uri') final  String magnetUri;
@override final  String resolution;
@override@JsonKey(name: 'video_codec') final  String videoCodec;
@override@JsonKey(name: 'audio_codec') final  String audioCodec;
@override@JsonKey(name: 'language_kind') final  String languageKind;
 final  List<String> _audioLangs;
@override@JsonKey(name: 'audio_langs') List<String> get audioLangs {
  if (_audioLangs is EqualUnmodifiableListView) return _audioLangs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audioLangs);
}

 final  List<String> _subLangs;
@override@JsonKey(name: 'sub_langs') List<String> get subLangs {
  if (_subLangs is EqualUnmodifiableListView) return _subLangs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subLangs);
}

@override@JsonKey(name: 'source_platform') final  String sourcePlatform;
@override@JsonKey(name: 'size_bytes') final  int sizeBytes;
@override final  int seeders;
@override final  int leechers;
 final  List<String> _flags;
@override@JsonKey() List<String> get flags {
  if (_flags is EqualUnmodifiableListView) return _flags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flags);
}

@override@JsonKey(name: 'release_group') final  String? releaseGroup;
@override@JsonKey(name: 'published_at') final  DateTime? publishedAt;
@override@JsonKey() final  double score;
@override@JsonKey(name: 'is_default') final  bool isDefault;
@override@JsonKey(name: 'swarm_health') final  String swarmHealth;
@override@JsonKey() final  String reason;
@override@JsonKey(name: 'supports_inline_language_switch') final  bool supportsInlineLanguageSwitch;

/// Create a copy of SourceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceDtoCopyWith<_SourceDto> get copyWith => __$SourceDtoCopyWithImpl<_SourceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.infoHash, infoHash) || other.infoHash == infoHash)&&(identical(other.magnetUri, magnetUri) || other.magnetUri == magnetUri)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.videoCodec, videoCodec) || other.videoCodec == videoCodec)&&(identical(other.audioCodec, audioCodec) || other.audioCodec == audioCodec)&&(identical(other.languageKind, languageKind) || other.languageKind == languageKind)&&const DeepCollectionEquality().equals(other.audioLangs, _audioLangs)&&const DeepCollectionEquality().equals(other.subLangs, _subLangs)&&(identical(other.sourcePlatform, sourcePlatform) || other.sourcePlatform == sourcePlatform)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.seeders, seeders) || other.seeders == seeders)&&(identical(other.leechers, leechers) || other.leechers == leechers)&&const DeepCollectionEquality().equals(other.flags, _flags)&&(identical(other.releaseGroup, releaseGroup) || other.releaseGroup == releaseGroup)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.score, score) || other.score == score)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.swarmHealth, swarmHealth) || other.swarmHealth == swarmHealth)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.supportsInlineLanguageSwitch, supportsInlineLanguageSwitch) || other.supportsInlineLanguageSwitch == supportsInlineLanguageSwitch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,infoHash,magnetUri,resolution,videoCodec,audioCodec,languageKind,const DeepCollectionEquality().hash(_audioLangs),const DeepCollectionEquality().hash(_subLangs),sourcePlatform,sizeBytes,seeders,leechers,const DeepCollectionEquality().hash(_flags),releaseGroup,publishedAt,score,isDefault,swarmHealth,reason,supportsInlineLanguageSwitch]);
}

@override
String toString() {
    return 'SourceDto(id: $id, infoHash: $infoHash, magnetUri: $magnetUri, resolution: $resolution, videoCodec: $videoCodec, audioCodec: $audioCodec, languageKind: $languageKind, audioLangs: $audioLangs, subLangs: $subLangs, sourcePlatform: $sourcePlatform, sizeBytes: $sizeBytes, seeders: $seeders, leechers: $leechers, flags: $flags, releaseGroup: $releaseGroup, publishedAt: $publishedAt, score: $score, isDefault: $isDefault, swarmHealth: $swarmHealth, reason: $reason, supportsInlineLanguageSwitch: $supportsInlineLanguageSwitch)';
}


}

/// @nodoc
abstract mixin class _$SourceDtoCopyWith<$Res> implements $SourceDtoCopyWith<$Res> {
  factory _$SourceDtoCopyWith(_SourceDto value, $Res Function(_SourceDto) _then) = __$SourceDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'info_hash') String infoHash,@JsonKey(name: 'magnet_uri') String magnetUri, String resolution,@JsonKey(name: 'video_codec') String videoCodec,@JsonKey(name: 'audio_codec') String audioCodec,@JsonKey(name: 'language_kind') String languageKind,@JsonKey(name: 'audio_langs') List<String> audioLangs,@JsonKey(name: 'sub_langs') List<String> subLangs,@JsonKey(name: 'source_platform') String sourcePlatform,@JsonKey(name: 'size_bytes') int sizeBytes, int seeders, int leechers, List<String> flags,@JsonKey(name: 'release_group') String? releaseGroup,@JsonKey(name: 'published_at') DateTime? publishedAt, double score,@JsonKey(name: 'is_default') bool isDefault,@JsonKey(name: 'swarm_health') String swarmHealth, String reason,@JsonKey(name: 'supports_inline_language_switch') bool supportsInlineLanguageSwitch
});




}
/// @nodoc
class __$SourceDtoCopyWithImpl<$Res>
    implements _$SourceDtoCopyWith<$Res> {
  __$SourceDtoCopyWithImpl(this._self, this._then);

  final _SourceDto _self;
  final $Res Function(_SourceDto) _then;

/// Create a copy of SourceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? infoHash = null,Object? magnetUri = null,Object? resolution = null,Object? videoCodec = null,Object? audioCodec = null,Object? languageKind = null,Object? audioLangs = null,Object? subLangs = null,Object? sourcePlatform = null,Object? sizeBytes = null,Object? seeders = null,Object? leechers = null,Object? flags = null,Object? releaseGroup = freezed,Object? publishedAt = freezed,Object? score = null,Object? isDefault = null,Object? swarmHealth = null,Object? reason = null,Object? supportsInlineLanguageSwitch = null,}) {
  return _then(_SourceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,infoHash: null == infoHash ? _self.infoHash : infoHash // ignore: cast_nullable_to_non_nullable
as String,magnetUri: null == magnetUri ? _self.magnetUri : magnetUri // ignore: cast_nullable_to_non_nullable
as String,resolution: null == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String,videoCodec: null == videoCodec ? _self.videoCodec : videoCodec // ignore: cast_nullable_to_non_nullable
as String,audioCodec: null == audioCodec ? _self.audioCodec : audioCodec // ignore: cast_nullable_to_non_nullable
as String,languageKind: null == languageKind ? _self.languageKind : languageKind // ignore: cast_nullable_to_non_nullable
as String,audioLangs: null == audioLangs ? _self._audioLangs : audioLangs // ignore: cast_nullable_to_non_nullable
as List<String>,subLangs: null == subLangs ? _self._subLangs : subLangs // ignore: cast_nullable_to_non_nullable
as List<String>,sourcePlatform: null == sourcePlatform ? _self.sourcePlatform : sourcePlatform // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,seeders: null == seeders ? _self.seeders : seeders // ignore: cast_nullable_to_non_nullable
as int,leechers: null == leechers ? _self.leechers : leechers // ignore: cast_nullable_to_non_nullable
as int,flags: null == flags ? _self._flags : flags // ignore: cast_nullable_to_non_nullable
as List<String>,releaseGroup: freezed == releaseGroup ? _self.releaseGroup : releaseGroup // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,swarmHealth: null == swarmHealth ? _self.swarmHealth : swarmHealth // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,supportsInlineLanguageSwitch: null == supportsInlineLanguageSwitch ? _self.supportsInlineLanguageSwitch : supportsInlineLanguageSwitch // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$EpisodeDto {

 String get id;@JsonKey(name: 'season_number') int get seasonNumber;@JsonKey(name: 'episode_number') int get episodeNumber;@JsonKey(name: 'absolute_number') int? get absoluteNumber; String? get title;@JsonKey(name: 'title_fr') String? get titleFr;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;@JsonKey(name: 'duration_seconds') int? get durationSeconds;@JsonKey(name: 'air_date') DateTime? get airDate;@JsonKey(name: 'published_at') DateTime? get publishedAt;@JsonKey(name: 'source_count') int get sourceCount;@JsonKey(name: 'default_source') SourceDto? get defaultSource;@JsonKey(name: 'progress_seconds') int? get progressSeconds;@JsonKey(name: 'is_completed') bool get isCompleted; String? get synopsis; String? get overview;@JsonKey(name: 'overview_fr') String? get overviewFr;@JsonKey(name: 'still_image_url') String? get stillImageUrl;@JsonKey(name: 'tmdb_vote_average') double? get tmdbVoteAverage;@JsonKey(name: 'tmdb_vote_count') int? get tmdbVoteCount;
/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeDtoCopyWith<EpisodeDto> get copyWith => _$EpisodeDtoCopyWithImpl<EpisodeDto>(this as EpisodeDto, _$identity);

  /// Serializes this EpisodeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.seasonNumber, _this.seasonNumber) || other.seasonNumber == _this.seasonNumber)&&(identical(other.episodeNumber, _this.episodeNumber) || other.episodeNumber == _this.episodeNumber)&&(identical(other.absoluteNumber, _this.absoluteNumber) || other.absoluteNumber == _this.absoluteNumber)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.titleFr, _this.titleFr) || other.titleFr == _this.titleFr)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.airDate, _this.airDate) || other.airDate == _this.airDate)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.sourceCount, _this.sourceCount) || other.sourceCount == _this.sourceCount)&&(identical(other.defaultSource, _this.defaultSource) || other.defaultSource == _this.defaultSource)&&(identical(other.progressSeconds, _this.progressSeconds) || other.progressSeconds == _this.progressSeconds)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.synopsis, _this.synopsis) || other.synopsis == _this.synopsis)&&(identical(other.overview, _this.overview) || other.overview == _this.overview)&&(identical(other.overviewFr, _this.overviewFr) || other.overviewFr == _this.overviewFr)&&(identical(other.stillImageUrl, _this.stillImageUrl) || other.stillImageUrl == _this.stillImageUrl)&&(identical(other.tmdbVoteAverage, _this.tmdbVoteAverage) || other.tmdbVoteAverage == _this.tmdbVoteAverage)&&(identical(other.tmdbVoteCount, _this.tmdbVoteCount) || other.tmdbVoteCount == _this.tmdbVoteCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeDto;
  return Object.hashAll([runtimeType,_this.id,_this.seasonNumber,_this.episodeNumber,_this.absoluteNumber,_this.title,_this.titleFr,_this.thumbnailUrl,_this.durationSeconds,_this.airDate,_this.publishedAt,_this.sourceCount,_this.defaultSource,_this.progressSeconds,_this.isCompleted,_this.synopsis,_this.overview,_this.overviewFr,_this.stillImageUrl,_this.tmdbVoteAverage,_this.tmdbVoteCount]);
}

@override
String toString() {
  final _this = this as EpisodeDto;
  return 'EpisodeDto(id: ${_this.id}, seasonNumber: ${_this.seasonNumber}, episodeNumber: ${_this.episodeNumber}, absoluteNumber: ${_this.absoluteNumber}, title: ${_this.title}, titleFr: ${_this.titleFr}, thumbnailUrl: ${_this.thumbnailUrl}, durationSeconds: ${_this.durationSeconds}, airDate: ${_this.airDate}, publishedAt: ${_this.publishedAt}, sourceCount: ${_this.sourceCount}, defaultSource: ${_this.defaultSource}, progressSeconds: ${_this.progressSeconds}, isCompleted: ${_this.isCompleted}, synopsis: ${_this.synopsis}, overview: ${_this.overview}, overviewFr: ${_this.overviewFr}, stillImageUrl: ${_this.stillImageUrl}, tmdbVoteAverage: ${_this.tmdbVoteAverage}, tmdbVoteCount: ${_this.tmdbVoteCount})';
}


}

/// @nodoc
abstract mixin class $EpisodeDtoCopyWith<$Res>  {
  factory $EpisodeDtoCopyWith(EpisodeDto value, $Res Function(EpisodeDto) _then) = _$EpisodeDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'season_number') int seasonNumber,@JsonKey(name: 'episode_number') int episodeNumber,@JsonKey(name: 'absolute_number') int? absoluteNumber, String? title,@JsonKey(name: 'title_fr') String? titleFr,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'air_date') DateTime? airDate,@JsonKey(name: 'published_at') DateTime? publishedAt,@JsonKey(name: 'source_count') int sourceCount,@JsonKey(name: 'default_source') SourceDto? defaultSource,@JsonKey(name: 'progress_seconds') int? progressSeconds,@JsonKey(name: 'is_completed') bool isCompleted, String? synopsis, String? overview,@JsonKey(name: 'overview_fr') String? overviewFr,@JsonKey(name: 'still_image_url') String? stillImageUrl,@JsonKey(name: 'tmdb_vote_average') double? tmdbVoteAverage,@JsonKey(name: 'tmdb_vote_count') int? tmdbVoteCount
});


$SourceDtoCopyWith<$Res>? get defaultSource;

}
/// @nodoc
class _$EpisodeDtoCopyWithImpl<$Res>
    implements $EpisodeDtoCopyWith<$Res> {
  _$EpisodeDtoCopyWithImpl(this._self, this._then);

  final EpisodeDto _self;
  final $Res Function(EpisodeDto) _then;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? seasonNumber = null,Object? episodeNumber = null,Object? absoluteNumber = freezed,Object? title = freezed,Object? titleFr = freezed,Object? thumbnailUrl = freezed,Object? durationSeconds = freezed,Object? airDate = freezed,Object? publishedAt = freezed,Object? sourceCount = null,Object? defaultSource = freezed,Object? progressSeconds = freezed,Object? isCompleted = null,Object? synopsis = freezed,Object? overview = freezed,Object? overviewFr = freezed,Object? stillImageUrl = freezed,Object? tmdbVoteAverage = freezed,Object? tmdbVoteCount = freezed,}) {
  return _then(EpisodeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,seasonNumber: null == seasonNumber ? _self.seasonNumber : seasonNumber // ignore: cast_nullable_to_non_nullable
as int,episodeNumber: null == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int,absoluteNumber: freezed == absoluteNumber ? _self.absoluteNumber : absoluteNumber // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,titleFr: freezed == titleFr ? _self.titleFr : titleFr // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as DateTime?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceCount: null == sourceCount ? _self.sourceCount : sourceCount // ignore: cast_nullable_to_non_nullable
as int,defaultSource: freezed == defaultSource ? _self.defaultSource : defaultSource // ignore: cast_nullable_to_non_nullable
as SourceDto?,progressSeconds: freezed == progressSeconds ? _self.progressSeconds : progressSeconds // ignore: cast_nullable_to_non_nullable
as int?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,overviewFr: freezed == overviewFr ? _self.overviewFr : overviewFr // ignore: cast_nullable_to_non_nullable
as String?,stillImageUrl: freezed == stillImageUrl ? _self.stillImageUrl : stillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,tmdbVoteAverage: freezed == tmdbVoteAverage ? _self.tmdbVoteAverage : tmdbVoteAverage // ignore: cast_nullable_to_non_nullable
as double?,tmdbVoteCount: freezed == tmdbVoteCount ? _self.tmdbVoteCount : tmdbVoteCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceDtoCopyWith<$Res>? get defaultSource {
    if (_self.defaultSource == null) {
    return null;
  }

  return $SourceDtoCopyWith<$Res>(_self.defaultSource!, (value) {
    return _then(_self.copyWith(defaultSource: value));
  });
}
}


/// Adds pattern-matching-related methods to [EpisodeDto].
extension EpisodeDtoPatterns on EpisodeDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'season_number')  int seasonNumber, @JsonKey(name: 'episode_number')  int episodeNumber, @JsonKey(name: 'absolute_number')  int? absoluteNumber,  String? title, @JsonKey(name: 'title_fr')  String? titleFr, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'air_date')  DateTime? airDate, @JsonKey(name: 'published_at')  DateTime? publishedAt, @JsonKey(name: 'source_count')  int sourceCount, @JsonKey(name: 'default_source')  SourceDto? defaultSource, @JsonKey(name: 'progress_seconds')  int? progressSeconds, @JsonKey(name: 'is_completed')  bool isCompleted,  String? synopsis,  String? overview, @JsonKey(name: 'overview_fr')  String? overviewFr, @JsonKey(name: 'still_image_url')  String? stillImageUrl, @JsonKey(name: 'tmdb_vote_average')  double? tmdbVoteAverage, @JsonKey(name: 'tmdb_vote_count')  int? tmdbVoteCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that.id,_that.seasonNumber,_that.episodeNumber,_that.absoluteNumber,_that.title,_that.titleFr,_that.thumbnailUrl,_that.durationSeconds,_that.airDate,_that.publishedAt,_that.sourceCount,_that.defaultSource,_that.progressSeconds,_that.isCompleted,_that.synopsis,_that.overview,_that.overviewFr,_that.stillImageUrl,_that.tmdbVoteAverage,_that.tmdbVoteCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'season_number')  int seasonNumber, @JsonKey(name: 'episode_number')  int episodeNumber, @JsonKey(name: 'absolute_number')  int? absoluteNumber,  String? title, @JsonKey(name: 'title_fr')  String? titleFr, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'air_date')  DateTime? airDate, @JsonKey(name: 'published_at')  DateTime? publishedAt, @JsonKey(name: 'source_count')  int sourceCount, @JsonKey(name: 'default_source')  SourceDto? defaultSource, @JsonKey(name: 'progress_seconds')  int? progressSeconds, @JsonKey(name: 'is_completed')  bool isCompleted,  String? synopsis,  String? overview, @JsonKey(name: 'overview_fr')  String? overviewFr, @JsonKey(name: 'still_image_url')  String? stillImageUrl, @JsonKey(name: 'tmdb_vote_average')  double? tmdbVoteAverage, @JsonKey(name: 'tmdb_vote_count')  int? tmdbVoteCount)  $default,) {final _that = this;
switch (_that) {
case _EpisodeDto():
return $default(_that.id,_that.seasonNumber,_that.episodeNumber,_that.absoluteNumber,_that.title,_that.titleFr,_that.thumbnailUrl,_that.durationSeconds,_that.airDate,_that.publishedAt,_that.sourceCount,_that.defaultSource,_that.progressSeconds,_that.isCompleted,_that.synopsis,_that.overview,_that.overviewFr,_that.stillImageUrl,_that.tmdbVoteAverage,_that.tmdbVoteCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'season_number')  int seasonNumber, @JsonKey(name: 'episode_number')  int episodeNumber, @JsonKey(name: 'absolute_number')  int? absoluteNumber,  String? title, @JsonKey(name: 'title_fr')  String? titleFr, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'air_date')  DateTime? airDate, @JsonKey(name: 'published_at')  DateTime? publishedAt, @JsonKey(name: 'source_count')  int sourceCount, @JsonKey(name: 'default_source')  SourceDto? defaultSource, @JsonKey(name: 'progress_seconds')  int? progressSeconds, @JsonKey(name: 'is_completed')  bool isCompleted,  String? synopsis,  String? overview, @JsonKey(name: 'overview_fr')  String? overviewFr, @JsonKey(name: 'still_image_url')  String? stillImageUrl, @JsonKey(name: 'tmdb_vote_average')  double? tmdbVoteAverage, @JsonKey(name: 'tmdb_vote_count')  int? tmdbVoteCount)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that.id,_that.seasonNumber,_that.episodeNumber,_that.absoluteNumber,_that.title,_that.titleFr,_that.thumbnailUrl,_that.durationSeconds,_that.airDate,_that.publishedAt,_that.sourceCount,_that.defaultSource,_that.progressSeconds,_that.isCompleted,_that.synopsis,_that.overview,_that.overviewFr,_that.stillImageUrl,_that.tmdbVoteAverage,_that.tmdbVoteCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeDto implements EpisodeDto {
  const _EpisodeDto({required this.id, @JsonKey(name: 'season_number') required this.seasonNumber, @JsonKey(name: 'episode_number') required this.episodeNumber, @JsonKey(name: 'absolute_number') this.absoluteNumber, this.title, @JsonKey(name: 'title_fr') this.titleFr, @JsonKey(name: 'thumbnail_url') this.thumbnailUrl, @JsonKey(name: 'duration_seconds') this.durationSeconds, @JsonKey(name: 'air_date') this.airDate, @JsonKey(name: 'published_at') this.publishedAt, @JsonKey(name: 'source_count') this.sourceCount = 0, @JsonKey(name: 'default_source') this.defaultSource, @JsonKey(name: 'progress_seconds') this.progressSeconds, @JsonKey(name: 'is_completed') this.isCompleted = false, this.synopsis, this.overview, @JsonKey(name: 'overview_fr') this.overviewFr, @JsonKey(name: 'still_image_url') this.stillImageUrl, @JsonKey(name: 'tmdb_vote_average') this.tmdbVoteAverage, @JsonKey(name: 'tmdb_vote_count') this.tmdbVoteCount});
  factory _EpisodeDto.fromJson(Map<String, dynamic> json) => _$EpisodeDtoFromJson(json);

@override final  String id;
@override@JsonKey(name: 'season_number') final  int seasonNumber;
@override@JsonKey(name: 'episode_number') final  int episodeNumber;
@override@JsonKey(name: 'absolute_number') final  int? absoluteNumber;
@override final  String? title;
@override@JsonKey(name: 'title_fr') final  String? titleFr;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;
@override@JsonKey(name: 'duration_seconds') final  int? durationSeconds;
@override@JsonKey(name: 'air_date') final  DateTime? airDate;
@override@JsonKey(name: 'published_at') final  DateTime? publishedAt;
@override@JsonKey(name: 'source_count') final  int sourceCount;
@override@JsonKey(name: 'default_source') final  SourceDto? defaultSource;
@override@JsonKey(name: 'progress_seconds') final  int? progressSeconds;
@override@JsonKey(name: 'is_completed') final  bool isCompleted;
@override final  String? synopsis;
@override final  String? overview;
@override@JsonKey(name: 'overview_fr') final  String? overviewFr;
@override@JsonKey(name: 'still_image_url') final  String? stillImageUrl;
@override@JsonKey(name: 'tmdb_vote_average') final  double? tmdbVoteAverage;
@override@JsonKey(name: 'tmdb_vote_count') final  int? tmdbVoteCount;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeDtoCopyWith<_EpisodeDto> get copyWith => __$EpisodeDtoCopyWithImpl<_EpisodeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.seasonNumber, seasonNumber) || other.seasonNumber == seasonNumber)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber)&&(identical(other.absoluteNumber, absoluteNumber) || other.absoluteNumber == absoluteNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.titleFr, titleFr) || other.titleFr == titleFr)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.airDate, airDate) || other.airDate == airDate)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.sourceCount, sourceCount) || other.sourceCount == sourceCount)&&(identical(other.defaultSource, defaultSource) || other.defaultSource == defaultSource)&&(identical(other.progressSeconds, progressSeconds) || other.progressSeconds == progressSeconds)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.synopsis, synopsis) || other.synopsis == synopsis)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.overviewFr, overviewFr) || other.overviewFr == overviewFr)&&(identical(other.stillImageUrl, stillImageUrl) || other.stillImageUrl == stillImageUrl)&&(identical(other.tmdbVoteAverage, tmdbVoteAverage) || other.tmdbVoteAverage == tmdbVoteAverage)&&(identical(other.tmdbVoteCount, tmdbVoteCount) || other.tmdbVoteCount == tmdbVoteCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,seasonNumber,episodeNumber,absoluteNumber,title,titleFr,thumbnailUrl,durationSeconds,airDate,publishedAt,sourceCount,defaultSource,progressSeconds,isCompleted,synopsis,overview,overviewFr,stillImageUrl,tmdbVoteAverage,tmdbVoteCount]);
}

@override
String toString() {
    return 'EpisodeDto(id: $id, seasonNumber: $seasonNumber, episodeNumber: $episodeNumber, absoluteNumber: $absoluteNumber, title: $title, titleFr: $titleFr, thumbnailUrl: $thumbnailUrl, durationSeconds: $durationSeconds, airDate: $airDate, publishedAt: $publishedAt, sourceCount: $sourceCount, defaultSource: $defaultSource, progressSeconds: $progressSeconds, isCompleted: $isCompleted, synopsis: $synopsis, overview: $overview, overviewFr: $overviewFr, stillImageUrl: $stillImageUrl, tmdbVoteAverage: $tmdbVoteAverage, tmdbVoteCount: $tmdbVoteCount)';
}


}

/// @nodoc
abstract mixin class _$EpisodeDtoCopyWith<$Res> implements $EpisodeDtoCopyWith<$Res> {
  factory _$EpisodeDtoCopyWith(_EpisodeDto value, $Res Function(_EpisodeDto) _then) = __$EpisodeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'season_number') int seasonNumber,@JsonKey(name: 'episode_number') int episodeNumber,@JsonKey(name: 'absolute_number') int? absoluteNumber, String? title,@JsonKey(name: 'title_fr') String? titleFr,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'air_date') DateTime? airDate,@JsonKey(name: 'published_at') DateTime? publishedAt,@JsonKey(name: 'source_count') int sourceCount,@JsonKey(name: 'default_source') SourceDto? defaultSource,@JsonKey(name: 'progress_seconds') int? progressSeconds,@JsonKey(name: 'is_completed') bool isCompleted, String? synopsis, String? overview,@JsonKey(name: 'overview_fr') String? overviewFr,@JsonKey(name: 'still_image_url') String? stillImageUrl,@JsonKey(name: 'tmdb_vote_average') double? tmdbVoteAverage,@JsonKey(name: 'tmdb_vote_count') int? tmdbVoteCount
});


@override $SourceDtoCopyWith<$Res>? get defaultSource;

}
/// @nodoc
class __$EpisodeDtoCopyWithImpl<$Res>
    implements _$EpisodeDtoCopyWith<$Res> {
  __$EpisodeDtoCopyWithImpl(this._self, this._then);

  final _EpisodeDto _self;
  final $Res Function(_EpisodeDto) _then;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? seasonNumber = null,Object? episodeNumber = null,Object? absoluteNumber = freezed,Object? title = freezed,Object? titleFr = freezed,Object? thumbnailUrl = freezed,Object? durationSeconds = freezed,Object? airDate = freezed,Object? publishedAt = freezed,Object? sourceCount = null,Object? defaultSource = freezed,Object? progressSeconds = freezed,Object? isCompleted = null,Object? synopsis = freezed,Object? overview = freezed,Object? overviewFr = freezed,Object? stillImageUrl = freezed,Object? tmdbVoteAverage = freezed,Object? tmdbVoteCount = freezed,}) {
  return _then(_EpisodeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,seasonNumber: null == seasonNumber ? _self.seasonNumber : seasonNumber // ignore: cast_nullable_to_non_nullable
as int,episodeNumber: null == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int,absoluteNumber: freezed == absoluteNumber ? _self.absoluteNumber : absoluteNumber // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,titleFr: freezed == titleFr ? _self.titleFr : titleFr // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as DateTime?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceCount: null == sourceCount ? _self.sourceCount : sourceCount // ignore: cast_nullable_to_non_nullable
as int,defaultSource: freezed == defaultSource ? _self.defaultSource : defaultSource // ignore: cast_nullable_to_non_nullable
as SourceDto?,progressSeconds: freezed == progressSeconds ? _self.progressSeconds : progressSeconds // ignore: cast_nullable_to_non_nullable
as int?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,overviewFr: freezed == overviewFr ? _self.overviewFr : overviewFr // ignore: cast_nullable_to_non_nullable
as String?,stillImageUrl: freezed == stillImageUrl ? _self.stillImageUrl : stillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,tmdbVoteAverage: freezed == tmdbVoteAverage ? _self.tmdbVoteAverage : tmdbVoteAverage // ignore: cast_nullable_to_non_nullable
as double?,tmdbVoteCount: freezed == tmdbVoteCount ? _self.tmdbVoteCount : tmdbVoteCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceDtoCopyWith<$Res>? get defaultSource {
    if (_self.defaultSource == null) {
    return null;
  }

  return $SourceDtoCopyWith<$Res>(_self.defaultSource!, (value) {
    return _then(_self.copyWith(defaultSource: value));
  });
}
}


/// @nodoc
mixin _$AnimeDetailDto {

 String get id;@JsonKey(name: 'canonical_title') String get canonicalTitle;@JsonKey(name: 'title_romaji') String? get titleRomaji;@JsonKey(name: 'title_english') String? get titleEnglish;@JsonKey(name: 'title_native') String? get titleNative;@JsonKey(name: 'title_fr') String? get titleFr; String? get synopsis;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'banner_image_url') String? get bannerImageUrl;@JsonKey(name: 'logo_image_url') String? get logoImageUrl;@JsonKey(name: 'color_hex') String? get colorHex; String get kind; String get status;@JsonKey(name: 'season_year') int? get seasonYear;@JsonKey(name: 'season_name') String? get seasonName;@JsonKey(name: 'average_score') double? get averageScore;@JsonKey(name: 'external_popularity') int? get externalPopularity;@JsonKey(name: 'vote_count') int? get voteCount; String? get tagline; String? get homepage;@JsonKey(name: 'in_production') bool? get inProduction;@JsonKey(name: 'original_language') String? get originalLanguage;@JsonKey(name: 'origin_country') List<String> get originCountry; List<String> get languages;@JsonKey(name: 'number_of_episodes') int? get numberOfEpisodes;@JsonKey(name: 'number_of_seasons') int? get numberOfSeasons;@JsonKey(name: 'episode_run_time') List<int> get episodeRunTime;@JsonKey(name: 'tmdb_type') String? get tmdbType;@JsonKey(name: 'media_type') String? get mediaType;@JsonKey(name: 'last_air_date') DateTime? get lastAirDate;@JsonKey(name: 'next_airing_at') DateTime? get nextAiringAt; List<String> get networks;@JsonKey(name: 'created_by') List<String> get createdBy;@JsonKey(name: 'tmdb_id') int? get tmdbId; List<String> get studios; List<GenreDto> get genres; List<CharacterDto> get characters; List<SeasonDto> get seasons; List<EpisodeDto> get episodes;@JsonKey(name: 'available_languages') List<String> get availableLanguages;@JsonKey(name: 'available_resolutions') List<String> get availableResolutions;
/// Create a copy of AnimeDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeDetailDtoCopyWith<AnimeDetailDto> get copyWith => _$AnimeDetailDtoCopyWithImpl<AnimeDetailDto>(this as AnimeDetailDto, _$identity);

  /// Serializes this AnimeDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeDetailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeDetailDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.canonicalTitle, _this.canonicalTitle) || other.canonicalTitle == _this.canonicalTitle)&&(identical(other.titleRomaji, _this.titleRomaji) || other.titleRomaji == _this.titleRomaji)&&(identical(other.titleEnglish, _this.titleEnglish) || other.titleEnglish == _this.titleEnglish)&&(identical(other.titleNative, _this.titleNative) || other.titleNative == _this.titleNative)&&(identical(other.titleFr, _this.titleFr) || other.titleFr == _this.titleFr)&&(identical(other.synopsis, _this.synopsis) || other.synopsis == _this.synopsis)&&(identical(other.coverImageUrl, _this.coverImageUrl) || other.coverImageUrl == _this.coverImageUrl)&&(identical(other.bannerImageUrl, _this.bannerImageUrl) || other.bannerImageUrl == _this.bannerImageUrl)&&(identical(other.logoImageUrl, _this.logoImageUrl) || other.logoImageUrl == _this.logoImageUrl)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.seasonYear, _this.seasonYear) || other.seasonYear == _this.seasonYear)&&(identical(other.seasonName, _this.seasonName) || other.seasonName == _this.seasonName)&&(identical(other.averageScore, _this.averageScore) || other.averageScore == _this.averageScore)&&(identical(other.externalPopularity, _this.externalPopularity) || other.externalPopularity == _this.externalPopularity)&&(identical(other.voteCount, _this.voteCount) || other.voteCount == _this.voteCount)&&(identical(other.tagline, _this.tagline) || other.tagline == _this.tagline)&&(identical(other.homepage, _this.homepage) || other.homepage == _this.homepage)&&(identical(other.inProduction, _this.inProduction) || other.inProduction == _this.inProduction)&&(identical(other.originalLanguage, _this.originalLanguage) || other.originalLanguage == _this.originalLanguage)&&const DeepCollectionEquality().equals(other.originCountry, _this.originCountry)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&(identical(other.numberOfEpisodes, _this.numberOfEpisodes) || other.numberOfEpisodes == _this.numberOfEpisodes)&&(identical(other.numberOfSeasons, _this.numberOfSeasons) || other.numberOfSeasons == _this.numberOfSeasons)&&const DeepCollectionEquality().equals(other.episodeRunTime, _this.episodeRunTime)&&(identical(other.tmdbType, _this.tmdbType) || other.tmdbType == _this.tmdbType)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.lastAirDate, _this.lastAirDate) || other.lastAirDate == _this.lastAirDate)&&(identical(other.nextAiringAt, _this.nextAiringAt) || other.nextAiringAt == _this.nextAiringAt)&&const DeepCollectionEquality().equals(other.networks, _this.networks)&&const DeepCollectionEquality().equals(other.createdBy, _this.createdBy)&&(identical(other.tmdbId, _this.tmdbId) || other.tmdbId == _this.tmdbId)&&const DeepCollectionEquality().equals(other.studios, _this.studios)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.characters, _this.characters)&&const DeepCollectionEquality().equals(other.seasons, _this.seasons)&&const DeepCollectionEquality().equals(other.episodes, _this.episodes)&&const DeepCollectionEquality().equals(other.availableLanguages, _this.availableLanguages)&&const DeepCollectionEquality().equals(other.availableResolutions, _this.availableResolutions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeDetailDto;
  return Object.hashAll([runtimeType,_this.id,_this.canonicalTitle,_this.titleRomaji,_this.titleEnglish,_this.titleNative,_this.titleFr,_this.synopsis,_this.coverImageUrl,_this.bannerImageUrl,_this.logoImageUrl,_this.colorHex,_this.kind,_this.status,_this.seasonYear,_this.seasonName,_this.averageScore,_this.externalPopularity,_this.voteCount,_this.tagline,_this.homepage,_this.inProduction,_this.originalLanguage,const DeepCollectionEquality().hash(_this.originCountry),const DeepCollectionEquality().hash(_this.languages),_this.numberOfEpisodes,_this.numberOfSeasons,const DeepCollectionEquality().hash(_this.episodeRunTime),_this.tmdbType,_this.mediaType,_this.lastAirDate,_this.nextAiringAt,const DeepCollectionEquality().hash(_this.networks),const DeepCollectionEquality().hash(_this.createdBy),_this.tmdbId,const DeepCollectionEquality().hash(_this.studios),const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.characters),const DeepCollectionEquality().hash(_this.seasons),const DeepCollectionEquality().hash(_this.episodes),const DeepCollectionEquality().hash(_this.availableLanguages),const DeepCollectionEquality().hash(_this.availableResolutions)]);
}

@override
String toString() {
  final _this = this as AnimeDetailDto;
  return 'AnimeDetailDto(id: ${_this.id}, canonicalTitle: ${_this.canonicalTitle}, titleRomaji: ${_this.titleRomaji}, titleEnglish: ${_this.titleEnglish}, titleNative: ${_this.titleNative}, titleFr: ${_this.titleFr}, synopsis: ${_this.synopsis}, coverImageUrl: ${_this.coverImageUrl}, bannerImageUrl: ${_this.bannerImageUrl}, logoImageUrl: ${_this.logoImageUrl}, colorHex: ${_this.colorHex}, kind: ${_this.kind}, status: ${_this.status}, seasonYear: ${_this.seasonYear}, seasonName: ${_this.seasonName}, averageScore: ${_this.averageScore}, externalPopularity: ${_this.externalPopularity}, voteCount: ${_this.voteCount}, tagline: ${_this.tagline}, homepage: ${_this.homepage}, inProduction: ${_this.inProduction}, originalLanguage: ${_this.originalLanguage}, originCountry: ${_this.originCountry}, languages: ${_this.languages}, numberOfEpisodes: ${_this.numberOfEpisodes}, numberOfSeasons: ${_this.numberOfSeasons}, episodeRunTime: ${_this.episodeRunTime}, tmdbType: ${_this.tmdbType}, mediaType: ${_this.mediaType}, lastAirDate: ${_this.lastAirDate}, nextAiringAt: ${_this.nextAiringAt}, networks: ${_this.networks}, createdBy: ${_this.createdBy}, tmdbId: ${_this.tmdbId}, studios: ${_this.studios}, genres: ${_this.genres}, characters: ${_this.characters}, seasons: ${_this.seasons}, episodes: ${_this.episodes}, availableLanguages: ${_this.availableLanguages}, availableResolutions: ${_this.availableResolutions})';
}


}

/// @nodoc
abstract mixin class $AnimeDetailDtoCopyWith<$Res>  {
  factory $AnimeDetailDtoCopyWith(AnimeDetailDto value, $Res Function(AnimeDetailDto) _then) = _$AnimeDetailDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'canonical_title') String canonicalTitle,@JsonKey(name: 'title_romaji') String? titleRomaji,@JsonKey(name: 'title_english') String? titleEnglish,@JsonKey(name: 'title_native') String? titleNative,@JsonKey(name: 'title_fr') String? titleFr, String? synopsis,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'color_hex') String? colorHex, String kind, String status,@JsonKey(name: 'season_year') int? seasonYear,@JsonKey(name: 'season_name') String? seasonName,@JsonKey(name: 'average_score') double? averageScore,@JsonKey(name: 'external_popularity') int? externalPopularity,@JsonKey(name: 'vote_count') int? voteCount, String? tagline, String? homepage,@JsonKey(name: 'in_production') bool? inProduction,@JsonKey(name: 'original_language') String? originalLanguage,@JsonKey(name: 'origin_country') List<String> originCountry, List<String> languages,@JsonKey(name: 'number_of_episodes') int? numberOfEpisodes,@JsonKey(name: 'number_of_seasons') int? numberOfSeasons,@JsonKey(name: 'episode_run_time') List<int> episodeRunTime,@JsonKey(name: 'tmdb_type') String? tmdbType,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'last_air_date') DateTime? lastAirDate,@JsonKey(name: 'next_airing_at') DateTime? nextAiringAt, List<String> networks,@JsonKey(name: 'created_by') List<String> createdBy,@JsonKey(name: 'tmdb_id') int? tmdbId, List<String> studios, List<GenreDto> genres, List<CharacterDto> characters, List<SeasonDto> seasons, List<EpisodeDto> episodes,@JsonKey(name: 'available_languages') List<String> availableLanguages,@JsonKey(name: 'available_resolutions') List<String> availableResolutions
});




}
/// @nodoc
class _$AnimeDetailDtoCopyWithImpl<$Res>
    implements $AnimeDetailDtoCopyWith<$Res> {
  _$AnimeDetailDtoCopyWithImpl(this._self, this._then);

  final AnimeDetailDto _self;
  final $Res Function(AnimeDetailDto) _then;

/// Create a copy of AnimeDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? canonicalTitle = null,Object? titleRomaji = freezed,Object? titleEnglish = freezed,Object? titleNative = freezed,Object? titleFr = freezed,Object? synopsis = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? colorHex = freezed,Object? kind = null,Object? status = null,Object? seasonYear = freezed,Object? seasonName = freezed,Object? averageScore = freezed,Object? externalPopularity = freezed,Object? voteCount = freezed,Object? tagline = freezed,Object? homepage = freezed,Object? inProduction = freezed,Object? originalLanguage = freezed,Object? originCountry = null,Object? languages = null,Object? numberOfEpisodes = freezed,Object? numberOfSeasons = freezed,Object? episodeRunTime = null,Object? tmdbType = freezed,Object? mediaType = freezed,Object? lastAirDate = freezed,Object? nextAiringAt = freezed,Object? networks = null,Object? createdBy = null,Object? tmdbId = freezed,Object? studios = null,Object? genres = null,Object? characters = null,Object? seasons = null,Object? episodes = null,Object? availableLanguages = null,Object? availableResolutions = null,}) {
  return _then(AnimeDetailDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,canonicalTitle: null == canonicalTitle ? _self.canonicalTitle : canonicalTitle // ignore: cast_nullable_to_non_nullable
as String,titleRomaji: freezed == titleRomaji ? _self.titleRomaji : titleRomaji // ignore: cast_nullable_to_non_nullable
as String?,titleEnglish: freezed == titleEnglish ? _self.titleEnglish : titleEnglish // ignore: cast_nullable_to_non_nullable
as String?,titleNative: freezed == titleNative ? _self.titleNative : titleNative // ignore: cast_nullable_to_non_nullable
as String?,titleFr: freezed == titleFr ? _self.titleFr : titleFr // ignore: cast_nullable_to_non_nullable
as String?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,seasonYear: freezed == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int?,seasonName: freezed == seasonName ? _self.seasonName : seasonName // ignore: cast_nullable_to_non_nullable
as String?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,externalPopularity: freezed == externalPopularity ? _self.externalPopularity : externalPopularity // ignore: cast_nullable_to_non_nullable
as int?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,tagline: freezed == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String?,homepage: freezed == homepage ? _self.homepage : homepage // ignore: cast_nullable_to_non_nullable
as String?,inProduction: freezed == inProduction ? _self.inProduction : inProduction // ignore: cast_nullable_to_non_nullable
as bool?,originalLanguage: freezed == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String?,originCountry: null == originCountry ? _self.originCountry : originCountry // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,numberOfEpisodes: freezed == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int?,numberOfSeasons: freezed == numberOfSeasons ? _self.numberOfSeasons : numberOfSeasons // ignore: cast_nullable_to_non_nullable
as int?,episodeRunTime: null == episodeRunTime ? _self.episodeRunTime : episodeRunTime // ignore: cast_nullable_to_non_nullable
as List<int>,tmdbType: freezed == tmdbType ? _self.tmdbType : tmdbType // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,lastAirDate: freezed == lastAirDate ? _self.lastAirDate : lastAirDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextAiringAt: freezed == nextAiringAt ? _self.nextAiringAt : nextAiringAt // ignore: cast_nullable_to_non_nullable
as DateTime?,networks: null == networks ? _self.networks : networks // ignore: cast_nullable_to_non_nullable
as List<String>,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as List<String>,tmdbId: freezed == tmdbId ? _self.tmdbId : tmdbId // ignore: cast_nullable_to_non_nullable
as int?,studios: null == studios ? _self.studios : studios // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<GenreDto>,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<CharacterDto>,seasons: null == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<SeasonDto>,episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<EpisodeDto>,availableLanguages: null == availableLanguages ? _self.availableLanguages : availableLanguages // ignore: cast_nullable_to_non_nullable
as List<String>,availableResolutions: null == availableResolutions ? _self.availableResolutions : availableResolutions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeDetailDto].
extension AnimeDetailDtoPatterns on AnimeDetailDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeDetailDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeDetailDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeDetailDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'canonical_title')  String canonicalTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji, @JsonKey(name: 'title_english')  String? titleEnglish, @JsonKey(name: 'title_native')  String? titleNative, @JsonKey(name: 'title_fr')  String? titleFr,  String? synopsis, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'season_name')  String? seasonName, @JsonKey(name: 'average_score')  double? averageScore, @JsonKey(name: 'external_popularity')  int? externalPopularity, @JsonKey(name: 'vote_count')  int? voteCount,  String? tagline,  String? homepage, @JsonKey(name: 'in_production')  bool? inProduction, @JsonKey(name: 'original_language')  String? originalLanguage, @JsonKey(name: 'origin_country')  List<String> originCountry,  List<String> languages, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes, @JsonKey(name: 'number_of_seasons')  int? numberOfSeasons, @JsonKey(name: 'episode_run_time')  List<int> episodeRunTime, @JsonKey(name: 'tmdb_type')  String? tmdbType, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'last_air_date')  DateTime? lastAirDate, @JsonKey(name: 'next_airing_at')  DateTime? nextAiringAt,  List<String> networks, @JsonKey(name: 'created_by')  List<String> createdBy, @JsonKey(name: 'tmdb_id')  int? tmdbId,  List<String> studios,  List<GenreDto> genres,  List<CharacterDto> characters,  List<SeasonDto> seasons,  List<EpisodeDto> episodes, @JsonKey(name: 'available_languages')  List<String> availableLanguages, @JsonKey(name: 'available_resolutions')  List<String> availableResolutions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeDetailDto() when $default != null:
return $default(_that.id,_that.canonicalTitle,_that.titleRomaji,_that.titleEnglish,_that.titleNative,_that.titleFr,_that.synopsis,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.seasonYear,_that.seasonName,_that.averageScore,_that.externalPopularity,_that.voteCount,_that.tagline,_that.homepage,_that.inProduction,_that.originalLanguage,_that.originCountry,_that.languages,_that.numberOfEpisodes,_that.numberOfSeasons,_that.episodeRunTime,_that.tmdbType,_that.mediaType,_that.lastAirDate,_that.nextAiringAt,_that.networks,_that.createdBy,_that.tmdbId,_that.studios,_that.genres,_that.characters,_that.seasons,_that.episodes,_that.availableLanguages,_that.availableResolutions);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'canonical_title')  String canonicalTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji, @JsonKey(name: 'title_english')  String? titleEnglish, @JsonKey(name: 'title_native')  String? titleNative, @JsonKey(name: 'title_fr')  String? titleFr,  String? synopsis, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'season_name')  String? seasonName, @JsonKey(name: 'average_score')  double? averageScore, @JsonKey(name: 'external_popularity')  int? externalPopularity, @JsonKey(name: 'vote_count')  int? voteCount,  String? tagline,  String? homepage, @JsonKey(name: 'in_production')  bool? inProduction, @JsonKey(name: 'original_language')  String? originalLanguage, @JsonKey(name: 'origin_country')  List<String> originCountry,  List<String> languages, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes, @JsonKey(name: 'number_of_seasons')  int? numberOfSeasons, @JsonKey(name: 'episode_run_time')  List<int> episodeRunTime, @JsonKey(name: 'tmdb_type')  String? tmdbType, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'last_air_date')  DateTime? lastAirDate, @JsonKey(name: 'next_airing_at')  DateTime? nextAiringAt,  List<String> networks, @JsonKey(name: 'created_by')  List<String> createdBy, @JsonKey(name: 'tmdb_id')  int? tmdbId,  List<String> studios,  List<GenreDto> genres,  List<CharacterDto> characters,  List<SeasonDto> seasons,  List<EpisodeDto> episodes, @JsonKey(name: 'available_languages')  List<String> availableLanguages, @JsonKey(name: 'available_resolutions')  List<String> availableResolutions)  $default,) {final _that = this;
switch (_that) {
case _AnimeDetailDto():
return $default(_that.id,_that.canonicalTitle,_that.titleRomaji,_that.titleEnglish,_that.titleNative,_that.titleFr,_that.synopsis,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.seasonYear,_that.seasonName,_that.averageScore,_that.externalPopularity,_that.voteCount,_that.tagline,_that.homepage,_that.inProduction,_that.originalLanguage,_that.originCountry,_that.languages,_that.numberOfEpisodes,_that.numberOfSeasons,_that.episodeRunTime,_that.tmdbType,_that.mediaType,_that.lastAirDate,_that.nextAiringAt,_that.networks,_that.createdBy,_that.tmdbId,_that.studios,_that.genres,_that.characters,_that.seasons,_that.episodes,_that.availableLanguages,_that.availableResolutions);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'canonical_title')  String canonicalTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji, @JsonKey(name: 'title_english')  String? titleEnglish, @JsonKey(name: 'title_native')  String? titleNative, @JsonKey(name: 'title_fr')  String? titleFr,  String? synopsis, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'season_name')  String? seasonName, @JsonKey(name: 'average_score')  double? averageScore, @JsonKey(name: 'external_popularity')  int? externalPopularity, @JsonKey(name: 'vote_count')  int? voteCount,  String? tagline,  String? homepage, @JsonKey(name: 'in_production')  bool? inProduction, @JsonKey(name: 'original_language')  String? originalLanguage, @JsonKey(name: 'origin_country')  List<String> originCountry,  List<String> languages, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes, @JsonKey(name: 'number_of_seasons')  int? numberOfSeasons, @JsonKey(name: 'episode_run_time')  List<int> episodeRunTime, @JsonKey(name: 'tmdb_type')  String? tmdbType, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'last_air_date')  DateTime? lastAirDate, @JsonKey(name: 'next_airing_at')  DateTime? nextAiringAt,  List<String> networks, @JsonKey(name: 'created_by')  List<String> createdBy, @JsonKey(name: 'tmdb_id')  int? tmdbId,  List<String> studios,  List<GenreDto> genres,  List<CharacterDto> characters,  List<SeasonDto> seasons,  List<EpisodeDto> episodes, @JsonKey(name: 'available_languages')  List<String> availableLanguages, @JsonKey(name: 'available_resolutions')  List<String> availableResolutions)?  $default,) {final _that = this;
switch (_that) {
case _AnimeDetailDto() when $default != null:
return $default(_that.id,_that.canonicalTitle,_that.titleRomaji,_that.titleEnglish,_that.titleNative,_that.titleFr,_that.synopsis,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.seasonYear,_that.seasonName,_that.averageScore,_that.externalPopularity,_that.voteCount,_that.tagline,_that.homepage,_that.inProduction,_that.originalLanguage,_that.originCountry,_that.languages,_that.numberOfEpisodes,_that.numberOfSeasons,_that.episodeRunTime,_that.tmdbType,_that.mediaType,_that.lastAirDate,_that.nextAiringAt,_that.networks,_that.createdBy,_that.tmdbId,_that.studios,_that.genres,_that.characters,_that.seasons,_that.episodes,_that.availableLanguages,_that.availableResolutions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeDetailDto implements AnimeDetailDto {
  const _AnimeDetailDto({required this.id, @JsonKey(name: 'canonical_title') required this.canonicalTitle, @JsonKey(name: 'title_romaji') this.titleRomaji, @JsonKey(name: 'title_english') this.titleEnglish, @JsonKey(name: 'title_native') this.titleNative, @JsonKey(name: 'title_fr') this.titleFr, this.synopsis, @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'banner_image_url') this.bannerImageUrl, @JsonKey(name: 'logo_image_url') this.logoImageUrl, @JsonKey(name: 'color_hex') this.colorHex, required this.kind, required this.status, @JsonKey(name: 'season_year') this.seasonYear, @JsonKey(name: 'season_name') this.seasonName, @JsonKey(name: 'average_score') this.averageScore, @JsonKey(name: 'external_popularity') this.externalPopularity, @JsonKey(name: 'vote_count') this.voteCount, this.tagline, this.homepage, @JsonKey(name: 'in_production') this.inProduction, @JsonKey(name: 'original_language') this.originalLanguage, @JsonKey(name: 'origin_country')  List<String> originCountry = const [],  List<String> languages = const [], @JsonKey(name: 'number_of_episodes') this.numberOfEpisodes, @JsonKey(name: 'number_of_seasons') this.numberOfSeasons, @JsonKey(name: 'episode_run_time')  List<int> episodeRunTime = const [], @JsonKey(name: 'tmdb_type') this.tmdbType, @JsonKey(name: 'media_type') this.mediaType, @JsonKey(name: 'last_air_date') this.lastAirDate, @JsonKey(name: 'next_airing_at') this.nextAiringAt,  List<String> networks = const [], @JsonKey(name: 'created_by')  List<String> createdBy = const [], @JsonKey(name: 'tmdb_id') this.tmdbId,  List<String> studios = const [],  List<GenreDto> genres = const [],  List<CharacterDto> characters = const [],  List<SeasonDto> seasons = const [],  List<EpisodeDto> episodes = const [], @JsonKey(name: 'available_languages')  List<String> availableLanguages = const [], @JsonKey(name: 'available_resolutions')  List<String> availableResolutions = const []}): _originCountry = originCountry,_languages = languages,_episodeRunTime = episodeRunTime,_networks = networks,_createdBy = createdBy,_studios = studios,_genres = genres,_characters = characters,_seasons = seasons,_episodes = episodes,_availableLanguages = availableLanguages,_availableResolutions = availableResolutions;
  factory _AnimeDetailDto.fromJson(Map<String, dynamic> json) => _$AnimeDetailDtoFromJson(json);

@override final  String id;
@override@JsonKey(name: 'canonical_title') final  String canonicalTitle;
@override@JsonKey(name: 'title_romaji') final  String? titleRomaji;
@override@JsonKey(name: 'title_english') final  String? titleEnglish;
@override@JsonKey(name: 'title_native') final  String? titleNative;
@override@JsonKey(name: 'title_fr') final  String? titleFr;
@override final  String? synopsis;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'banner_image_url') final  String? bannerImageUrl;
@override@JsonKey(name: 'logo_image_url') final  String? logoImageUrl;
@override@JsonKey(name: 'color_hex') final  String? colorHex;
@override final  String kind;
@override final  String status;
@override@JsonKey(name: 'season_year') final  int? seasonYear;
@override@JsonKey(name: 'season_name') final  String? seasonName;
@override@JsonKey(name: 'average_score') final  double? averageScore;
@override@JsonKey(name: 'external_popularity') final  int? externalPopularity;
@override@JsonKey(name: 'vote_count') final  int? voteCount;
@override final  String? tagline;
@override final  String? homepage;
@override@JsonKey(name: 'in_production') final  bool? inProduction;
@override@JsonKey(name: 'original_language') final  String? originalLanguage;
 final  List<String> _originCountry;
@override@JsonKey(name: 'origin_country') List<String> get originCountry {
  if (_originCountry is EqualUnmodifiableListView) return _originCountry;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_originCountry);
}

 final  List<String> _languages;
@override@JsonKey() List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

@override@JsonKey(name: 'number_of_episodes') final  int? numberOfEpisodes;
@override@JsonKey(name: 'number_of_seasons') final  int? numberOfSeasons;
 final  List<int> _episodeRunTime;
@override@JsonKey(name: 'episode_run_time') List<int> get episodeRunTime {
  if (_episodeRunTime is EqualUnmodifiableListView) return _episodeRunTime;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodeRunTime);
}

@override@JsonKey(name: 'tmdb_type') final  String? tmdbType;
@override@JsonKey(name: 'media_type') final  String? mediaType;
@override@JsonKey(name: 'last_air_date') final  DateTime? lastAirDate;
@override@JsonKey(name: 'next_airing_at') final  DateTime? nextAiringAt;
 final  List<String> _networks;
@override@JsonKey() List<String> get networks {
  if (_networks is EqualUnmodifiableListView) return _networks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_networks);
}

 final  List<String> _createdBy;
@override@JsonKey(name: 'created_by') List<String> get createdBy {
  if (_createdBy is EqualUnmodifiableListView) return _createdBy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_createdBy);
}

@override@JsonKey(name: 'tmdb_id') final  int? tmdbId;
 final  List<String> _studios;
@override@JsonKey() List<String> get studios {
  if (_studios is EqualUnmodifiableListView) return _studios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_studios);
}

 final  List<GenreDto> _genres;
@override@JsonKey() List<GenreDto> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<CharacterDto> _characters;
@override@JsonKey() List<CharacterDto> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

 final  List<SeasonDto> _seasons;
@override@JsonKey() List<SeasonDto> get seasons {
  if (_seasons is EqualUnmodifiableListView) return _seasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seasons);
}

 final  List<EpisodeDto> _episodes;
@override@JsonKey() List<EpisodeDto> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}

 final  List<String> _availableLanguages;
@override@JsonKey(name: 'available_languages') List<String> get availableLanguages {
  if (_availableLanguages is EqualUnmodifiableListView) return _availableLanguages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableLanguages);
}

 final  List<String> _availableResolutions;
@override@JsonKey(name: 'available_resolutions') List<String> get availableResolutions {
  if (_availableResolutions is EqualUnmodifiableListView) return _availableResolutions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableResolutions);
}


/// Create a copy of AnimeDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeDetailDtoCopyWith<_AnimeDetailDto> get copyWith => __$AnimeDetailDtoCopyWithImpl<_AnimeDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeDetailDto&&(identical(other.id, id) || other.id == id)&&(identical(other.canonicalTitle, canonicalTitle) || other.canonicalTitle == canonicalTitle)&&(identical(other.titleRomaji, titleRomaji) || other.titleRomaji == titleRomaji)&&(identical(other.titleEnglish, titleEnglish) || other.titleEnglish == titleEnglish)&&(identical(other.titleNative, titleNative) || other.titleNative == titleNative)&&(identical(other.titleFr, titleFr) || other.titleFr == titleFr)&&(identical(other.synopsis, synopsis) || other.synopsis == synopsis)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.bannerImageUrl, bannerImageUrl) || other.bannerImageUrl == bannerImageUrl)&&(identical(other.logoImageUrl, logoImageUrl) || other.logoImageUrl == logoImageUrl)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.seasonYear, seasonYear) || other.seasonYear == seasonYear)&&(identical(other.seasonName, seasonName) || other.seasonName == seasonName)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore)&&(identical(other.externalPopularity, externalPopularity) || other.externalPopularity == externalPopularity)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&(identical(other.homepage, homepage) || other.homepage == homepage)&&(identical(other.inProduction, inProduction) || other.inProduction == inProduction)&&(identical(other.originalLanguage, originalLanguage) || other.originalLanguage == originalLanguage)&&const DeepCollectionEquality().equals(other.originCountry, _originCountry)&&const DeepCollectionEquality().equals(other.languages, _languages)&&(identical(other.numberOfEpisodes, numberOfEpisodes) || other.numberOfEpisodes == numberOfEpisodes)&&(identical(other.numberOfSeasons, numberOfSeasons) || other.numberOfSeasons == numberOfSeasons)&&const DeepCollectionEquality().equals(other.episodeRunTime, _episodeRunTime)&&(identical(other.tmdbType, tmdbType) || other.tmdbType == tmdbType)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.lastAirDate, lastAirDate) || other.lastAirDate == lastAirDate)&&(identical(other.nextAiringAt, nextAiringAt) || other.nextAiringAt == nextAiringAt)&&const DeepCollectionEquality().equals(other.networks, _networks)&&const DeepCollectionEquality().equals(other.createdBy, _createdBy)&&(identical(other.tmdbId, tmdbId) || other.tmdbId == tmdbId)&&const DeepCollectionEquality().equals(other.studios, _studios)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.characters, _characters)&&const DeepCollectionEquality().equals(other.seasons, _seasons)&&const DeepCollectionEquality().equals(other.episodes, _episodes)&&const DeepCollectionEquality().equals(other.availableLanguages, _availableLanguages)&&const DeepCollectionEquality().equals(other.availableResolutions, _availableResolutions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,canonicalTitle,titleRomaji,titleEnglish,titleNative,titleFr,synopsis,coverImageUrl,bannerImageUrl,logoImageUrl,colorHex,kind,status,seasonYear,seasonName,averageScore,externalPopularity,voteCount,tagline,homepage,inProduction,originalLanguage,const DeepCollectionEquality().hash(_originCountry),const DeepCollectionEquality().hash(_languages),numberOfEpisodes,numberOfSeasons,const DeepCollectionEquality().hash(_episodeRunTime),tmdbType,mediaType,lastAirDate,nextAiringAt,const DeepCollectionEquality().hash(_networks),const DeepCollectionEquality().hash(_createdBy),tmdbId,const DeepCollectionEquality().hash(_studios),const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_characters),const DeepCollectionEquality().hash(_seasons),const DeepCollectionEquality().hash(_episodes),const DeepCollectionEquality().hash(_availableLanguages),const DeepCollectionEquality().hash(_availableResolutions)]);
}

@override
String toString() {
    return 'AnimeDetailDto(id: $id, canonicalTitle: $canonicalTitle, titleRomaji: $titleRomaji, titleEnglish: $titleEnglish, titleNative: $titleNative, titleFr: $titleFr, synopsis: $synopsis, coverImageUrl: $coverImageUrl, bannerImageUrl: $bannerImageUrl, logoImageUrl: $logoImageUrl, colorHex: $colorHex, kind: $kind, status: $status, seasonYear: $seasonYear, seasonName: $seasonName, averageScore: $averageScore, externalPopularity: $externalPopularity, voteCount: $voteCount, tagline: $tagline, homepage: $homepage, inProduction: $inProduction, originalLanguage: $originalLanguage, originCountry: $originCountry, languages: $languages, numberOfEpisodes: $numberOfEpisodes, numberOfSeasons: $numberOfSeasons, episodeRunTime: $episodeRunTime, tmdbType: $tmdbType, mediaType: $mediaType, lastAirDate: $lastAirDate, nextAiringAt: $nextAiringAt, networks: $networks, createdBy: $createdBy, tmdbId: $tmdbId, studios: $studios, genres: $genres, characters: $characters, seasons: $seasons, episodes: $episodes, availableLanguages: $availableLanguages, availableResolutions: $availableResolutions)';
}


}

/// @nodoc
abstract mixin class _$AnimeDetailDtoCopyWith<$Res> implements $AnimeDetailDtoCopyWith<$Res> {
  factory _$AnimeDetailDtoCopyWith(_AnimeDetailDto value, $Res Function(_AnimeDetailDto) _then) = __$AnimeDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'canonical_title') String canonicalTitle,@JsonKey(name: 'title_romaji') String? titleRomaji,@JsonKey(name: 'title_english') String? titleEnglish,@JsonKey(name: 'title_native') String? titleNative,@JsonKey(name: 'title_fr') String? titleFr, String? synopsis,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'color_hex') String? colorHex, String kind, String status,@JsonKey(name: 'season_year') int? seasonYear,@JsonKey(name: 'season_name') String? seasonName,@JsonKey(name: 'average_score') double? averageScore,@JsonKey(name: 'external_popularity') int? externalPopularity,@JsonKey(name: 'vote_count') int? voteCount, String? tagline, String? homepage,@JsonKey(name: 'in_production') bool? inProduction,@JsonKey(name: 'original_language') String? originalLanguage,@JsonKey(name: 'origin_country') List<String> originCountry, List<String> languages,@JsonKey(name: 'number_of_episodes') int? numberOfEpisodes,@JsonKey(name: 'number_of_seasons') int? numberOfSeasons,@JsonKey(name: 'episode_run_time') List<int> episodeRunTime,@JsonKey(name: 'tmdb_type') String? tmdbType,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'last_air_date') DateTime? lastAirDate,@JsonKey(name: 'next_airing_at') DateTime? nextAiringAt, List<String> networks,@JsonKey(name: 'created_by') List<String> createdBy,@JsonKey(name: 'tmdb_id') int? tmdbId, List<String> studios, List<GenreDto> genres, List<CharacterDto> characters, List<SeasonDto> seasons, List<EpisodeDto> episodes,@JsonKey(name: 'available_languages') List<String> availableLanguages,@JsonKey(name: 'available_resolutions') List<String> availableResolutions
});




}
/// @nodoc
class __$AnimeDetailDtoCopyWithImpl<$Res>
    implements _$AnimeDetailDtoCopyWith<$Res> {
  __$AnimeDetailDtoCopyWithImpl(this._self, this._then);

  final _AnimeDetailDto _self;
  final $Res Function(_AnimeDetailDto) _then;

/// Create a copy of AnimeDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? canonicalTitle = null,Object? titleRomaji = freezed,Object? titleEnglish = freezed,Object? titleNative = freezed,Object? titleFr = freezed,Object? synopsis = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? colorHex = freezed,Object? kind = null,Object? status = null,Object? seasonYear = freezed,Object? seasonName = freezed,Object? averageScore = freezed,Object? externalPopularity = freezed,Object? voteCount = freezed,Object? tagline = freezed,Object? homepage = freezed,Object? inProduction = freezed,Object? originalLanguage = freezed,Object? originCountry = null,Object? languages = null,Object? numberOfEpisodes = freezed,Object? numberOfSeasons = freezed,Object? episodeRunTime = null,Object? tmdbType = freezed,Object? mediaType = freezed,Object? lastAirDate = freezed,Object? nextAiringAt = freezed,Object? networks = null,Object? createdBy = null,Object? tmdbId = freezed,Object? studios = null,Object? genres = null,Object? characters = null,Object? seasons = null,Object? episodes = null,Object? availableLanguages = null,Object? availableResolutions = null,}) {
  return _then(_AnimeDetailDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,canonicalTitle: null == canonicalTitle ? _self.canonicalTitle : canonicalTitle // ignore: cast_nullable_to_non_nullable
as String,titleRomaji: freezed == titleRomaji ? _self.titleRomaji : titleRomaji // ignore: cast_nullable_to_non_nullable
as String?,titleEnglish: freezed == titleEnglish ? _self.titleEnglish : titleEnglish // ignore: cast_nullable_to_non_nullable
as String?,titleNative: freezed == titleNative ? _self.titleNative : titleNative // ignore: cast_nullable_to_non_nullable
as String?,titleFr: freezed == titleFr ? _self.titleFr : titleFr // ignore: cast_nullable_to_non_nullable
as String?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,seasonYear: freezed == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int?,seasonName: freezed == seasonName ? _self.seasonName : seasonName // ignore: cast_nullable_to_non_nullable
as String?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,externalPopularity: freezed == externalPopularity ? _self.externalPopularity : externalPopularity // ignore: cast_nullable_to_non_nullable
as int?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,tagline: freezed == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String?,homepage: freezed == homepage ? _self.homepage : homepage // ignore: cast_nullable_to_non_nullable
as String?,inProduction: freezed == inProduction ? _self.inProduction : inProduction // ignore: cast_nullable_to_non_nullable
as bool?,originalLanguage: freezed == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String?,originCountry: null == originCountry ? _self._originCountry : originCountry // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,numberOfEpisodes: freezed == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int?,numberOfSeasons: freezed == numberOfSeasons ? _self.numberOfSeasons : numberOfSeasons // ignore: cast_nullable_to_non_nullable
as int?,episodeRunTime: null == episodeRunTime ? _self._episodeRunTime : episodeRunTime // ignore: cast_nullable_to_non_nullable
as List<int>,tmdbType: freezed == tmdbType ? _self.tmdbType : tmdbType // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,lastAirDate: freezed == lastAirDate ? _self.lastAirDate : lastAirDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextAiringAt: freezed == nextAiringAt ? _self.nextAiringAt : nextAiringAt // ignore: cast_nullable_to_non_nullable
as DateTime?,networks: null == networks ? _self._networks : networks // ignore: cast_nullable_to_non_nullable
as List<String>,createdBy: null == createdBy ? _self._createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as List<String>,tmdbId: freezed == tmdbId ? _self.tmdbId : tmdbId // ignore: cast_nullable_to_non_nullable
as int?,studios: null == studios ? _self._studios : studios // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<GenreDto>,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<CharacterDto>,seasons: null == seasons ? _self._seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<SeasonDto>,episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<EpisodeDto>,availableLanguages: null == availableLanguages ? _self._availableLanguages : availableLanguages // ignore: cast_nullable_to_non_nullable
as List<String>,availableResolutions: null == availableResolutions ? _self._availableResolutions : availableResolutions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$TasteSelectionDto {

 List<AnimeCardDto> get loved; List<AnimeCardDto> get disliked;
/// Create a copy of TasteSelectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasteSelectionDtoCopyWith<TasteSelectionDto> get copyWith => _$TasteSelectionDtoCopyWithImpl<TasteSelectionDto>(this as TasteSelectionDto, _$identity);

  /// Serializes this TasteSelectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TasteSelectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasteSelectionDto&&const DeepCollectionEquality().equals(other.loved, _this.loved)&&const DeepCollectionEquality().equals(other.disliked, _this.disliked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TasteSelectionDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.loved),const DeepCollectionEquality().hash(_this.disliked));
}

@override
String toString() {
  final _this = this as TasteSelectionDto;
  return 'TasteSelectionDto(loved: ${_this.loved}, disliked: ${_this.disliked})';
}


}

/// @nodoc
abstract mixin class $TasteSelectionDtoCopyWith<$Res>  {
  factory $TasteSelectionDtoCopyWith(TasteSelectionDto value, $Res Function(TasteSelectionDto) _then) = _$TasteSelectionDtoCopyWithImpl;
@useResult
$Res call({
 List<AnimeCardDto> loved, List<AnimeCardDto> disliked
});




}
/// @nodoc
class _$TasteSelectionDtoCopyWithImpl<$Res>
    implements $TasteSelectionDtoCopyWith<$Res> {
  _$TasteSelectionDtoCopyWithImpl(this._self, this._then);

  final TasteSelectionDto _self;
  final $Res Function(TasteSelectionDto) _then;

/// Create a copy of TasteSelectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loved = null,Object? disliked = null,}) {
  return _then(TasteSelectionDto(
loved: null == loved ? _self.loved : loved // ignore: cast_nullable_to_non_nullable
as List<AnimeCardDto>,disliked: null == disliked ? _self.disliked : disliked // ignore: cast_nullable_to_non_nullable
as List<AnimeCardDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [TasteSelectionDto].
extension TasteSelectionDtoPatterns on TasteSelectionDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TasteSelectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TasteSelectionDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TasteSelectionDto value)  $default,){
final _that = this;
switch (_that) {
case _TasteSelectionDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TasteSelectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _TasteSelectionDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AnimeCardDto> loved,  List<AnimeCardDto> disliked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TasteSelectionDto() when $default != null:
return $default(_that.loved,_that.disliked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AnimeCardDto> loved,  List<AnimeCardDto> disliked)  $default,) {final _that = this;
switch (_that) {
case _TasteSelectionDto():
return $default(_that.loved,_that.disliked);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AnimeCardDto> loved,  List<AnimeCardDto> disliked)?  $default,) {final _that = this;
switch (_that) {
case _TasteSelectionDto() when $default != null:
return $default(_that.loved,_that.disliked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TasteSelectionDto implements TasteSelectionDto {
  const _TasteSelectionDto({ List<AnimeCardDto> loved = const <AnimeCardDto>[],  List<AnimeCardDto> disliked = const <AnimeCardDto>[]}): _loved = loved,_disliked = disliked;
  factory _TasteSelectionDto.fromJson(Map<String, dynamic> json) => _$TasteSelectionDtoFromJson(json);

 final  List<AnimeCardDto> _loved;
@override@JsonKey() List<AnimeCardDto> get loved {
  if (_loved is EqualUnmodifiableListView) return _loved;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_loved);
}

 final  List<AnimeCardDto> _disliked;
@override@JsonKey() List<AnimeCardDto> get disliked {
  if (_disliked is EqualUnmodifiableListView) return _disliked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_disliked);
}


/// Create a copy of TasteSelectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TasteSelectionDtoCopyWith<_TasteSelectionDto> get copyWith => __$TasteSelectionDtoCopyWithImpl<_TasteSelectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TasteSelectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TasteSelectionDto&&const DeepCollectionEquality().equals(other.loved, _loved)&&const DeepCollectionEquality().equals(other.disliked, _disliked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_loved),const DeepCollectionEquality().hash(_disliked));
}

@override
String toString() {
    return 'TasteSelectionDto(loved: $loved, disliked: $disliked)';
}


}

/// @nodoc
abstract mixin class _$TasteSelectionDtoCopyWith<$Res> implements $TasteSelectionDtoCopyWith<$Res> {
  factory _$TasteSelectionDtoCopyWith(_TasteSelectionDto value, $Res Function(_TasteSelectionDto) _then) = __$TasteSelectionDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AnimeCardDto> loved, List<AnimeCardDto> disliked
});




}
/// @nodoc
class __$TasteSelectionDtoCopyWithImpl<$Res>
    implements _$TasteSelectionDtoCopyWith<$Res> {
  __$TasteSelectionDtoCopyWithImpl(this._self, this._then);

  final _TasteSelectionDto _self;
  final $Res Function(_TasteSelectionDto) _then;

/// Create a copy of TasteSelectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loved = null,Object? disliked = null,}) {
  return _then(_TasteSelectionDto(
loved: null == loved ? _self._loved : loved // ignore: cast_nullable_to_non_nullable
as List<AnimeCardDto>,disliked: null == disliked ? _self._disliked : disliked // ignore: cast_nullable_to_non_nullable
as List<AnimeCardDto>,
  ));
}


}


/// @nodoc
mixin _$SimulcastEntryDto {

 AnimeCardDto get anime;@JsonKey(name: 'airs_at') DateTime? get airsAt;@JsonKey(name: 'episode_number') int? get episodeNumber;@JsonKey(name: 'time_is_estimated') bool get timeIsEstimated;
/// Create a copy of SimulcastEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimulcastEntryDtoCopyWith<SimulcastEntryDto> get copyWith => _$SimulcastEntryDtoCopyWithImpl<SimulcastEntryDto>(this as SimulcastEntryDto, _$identity);

  /// Serializes this SimulcastEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SimulcastEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimulcastEntryDto&&(identical(other.anime, _this.anime) || other.anime == _this.anime)&&(identical(other.airsAt, _this.airsAt) || other.airsAt == _this.airsAt)&&(identical(other.episodeNumber, _this.episodeNumber) || other.episodeNumber == _this.episodeNumber)&&(identical(other.timeIsEstimated, _this.timeIsEstimated) || other.timeIsEstimated == _this.timeIsEstimated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SimulcastEntryDto;
  return Object.hash(runtimeType,_this.anime,_this.airsAt,_this.episodeNumber,_this.timeIsEstimated);
}

@override
String toString() {
  final _this = this as SimulcastEntryDto;
  return 'SimulcastEntryDto(anime: ${_this.anime}, airsAt: ${_this.airsAt}, episodeNumber: ${_this.episodeNumber}, timeIsEstimated: ${_this.timeIsEstimated})';
}


}

/// @nodoc
abstract mixin class $SimulcastEntryDtoCopyWith<$Res>  {
  factory $SimulcastEntryDtoCopyWith(SimulcastEntryDto value, $Res Function(SimulcastEntryDto) _then) = _$SimulcastEntryDtoCopyWithImpl;
@useResult
$Res call({
 AnimeCardDto anime,@JsonKey(name: 'airs_at') DateTime? airsAt,@JsonKey(name: 'episode_number') int? episodeNumber,@JsonKey(name: 'time_is_estimated') bool timeIsEstimated
});


$AnimeCardDtoCopyWith<$Res> get anime;

}
/// @nodoc
class _$SimulcastEntryDtoCopyWithImpl<$Res>
    implements $SimulcastEntryDtoCopyWith<$Res> {
  _$SimulcastEntryDtoCopyWithImpl(this._self, this._then);

  final SimulcastEntryDto _self;
  final $Res Function(SimulcastEntryDto) _then;

/// Create a copy of SimulcastEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? anime = null,Object? airsAt = freezed,Object? episodeNumber = freezed,Object? timeIsEstimated = null,}) {
  return _then(SimulcastEntryDto(
anime: null == anime ? _self.anime : anime // ignore: cast_nullable_to_non_nullable
as AnimeCardDto,airsAt: freezed == airsAt ? _self.airsAt : airsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,timeIsEstimated: null == timeIsEstimated ? _self.timeIsEstimated : timeIsEstimated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SimulcastEntryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnimeCardDtoCopyWith<$Res> get anime {
  
  return $AnimeCardDtoCopyWith<$Res>(_self.anime, (value) {
    return _then(_self.copyWith(anime: value));
  });
}
}


/// Adds pattern-matching-related methods to [SimulcastEntryDto].
extension SimulcastEntryDtoPatterns on SimulcastEntryDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SimulcastEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SimulcastEntryDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SimulcastEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _SimulcastEntryDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SimulcastEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _SimulcastEntryDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AnimeCardDto anime, @JsonKey(name: 'airs_at')  DateTime? airsAt, @JsonKey(name: 'episode_number')  int? episodeNumber, @JsonKey(name: 'time_is_estimated')  bool timeIsEstimated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SimulcastEntryDto() when $default != null:
return $default(_that.anime,_that.airsAt,_that.episodeNumber,_that.timeIsEstimated);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AnimeCardDto anime, @JsonKey(name: 'airs_at')  DateTime? airsAt, @JsonKey(name: 'episode_number')  int? episodeNumber, @JsonKey(name: 'time_is_estimated')  bool timeIsEstimated)  $default,) {final _that = this;
switch (_that) {
case _SimulcastEntryDto():
return $default(_that.anime,_that.airsAt,_that.episodeNumber,_that.timeIsEstimated);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AnimeCardDto anime, @JsonKey(name: 'airs_at')  DateTime? airsAt, @JsonKey(name: 'episode_number')  int? episodeNumber, @JsonKey(name: 'time_is_estimated')  bool timeIsEstimated)?  $default,) {final _that = this;
switch (_that) {
case _SimulcastEntryDto() when $default != null:
return $default(_that.anime,_that.airsAt,_that.episodeNumber,_that.timeIsEstimated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SimulcastEntryDto implements SimulcastEntryDto {
  const _SimulcastEntryDto({required this.anime, @JsonKey(name: 'airs_at') this.airsAt, @JsonKey(name: 'episode_number') this.episodeNumber, @JsonKey(name: 'time_is_estimated') this.timeIsEstimated = false});
  factory _SimulcastEntryDto.fromJson(Map<String, dynamic> json) => _$SimulcastEntryDtoFromJson(json);

@override final  AnimeCardDto anime;
@override@JsonKey(name: 'airs_at') final  DateTime? airsAt;
@override@JsonKey(name: 'episode_number') final  int? episodeNumber;
@override@JsonKey(name: 'time_is_estimated') final  bool timeIsEstimated;

/// Create a copy of SimulcastEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimulcastEntryDtoCopyWith<_SimulcastEntryDto> get copyWith => __$SimulcastEntryDtoCopyWithImpl<_SimulcastEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SimulcastEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SimulcastEntryDto&&(identical(other.anime, anime) || other.anime == anime)&&(identical(other.airsAt, airsAt) || other.airsAt == airsAt)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber)&&(identical(other.timeIsEstimated, timeIsEstimated) || other.timeIsEstimated == timeIsEstimated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,anime,airsAt,episodeNumber,timeIsEstimated);
}

@override
String toString() {
    return 'SimulcastEntryDto(anime: $anime, airsAt: $airsAt, episodeNumber: $episodeNumber, timeIsEstimated: $timeIsEstimated)';
}


}

/// @nodoc
abstract mixin class _$SimulcastEntryDtoCopyWith<$Res> implements $SimulcastEntryDtoCopyWith<$Res> {
  factory _$SimulcastEntryDtoCopyWith(_SimulcastEntryDto value, $Res Function(_SimulcastEntryDto) _then) = __$SimulcastEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 AnimeCardDto anime,@JsonKey(name: 'airs_at') DateTime? airsAt,@JsonKey(name: 'episode_number') int? episodeNumber,@JsonKey(name: 'time_is_estimated') bool timeIsEstimated
});


@override $AnimeCardDtoCopyWith<$Res> get anime;

}
/// @nodoc
class __$SimulcastEntryDtoCopyWithImpl<$Res>
    implements _$SimulcastEntryDtoCopyWith<$Res> {
  __$SimulcastEntryDtoCopyWithImpl(this._self, this._then);

  final _SimulcastEntryDto _self;
  final $Res Function(_SimulcastEntryDto) _then;

/// Create a copy of SimulcastEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? anime = null,Object? airsAt = freezed,Object? episodeNumber = freezed,Object? timeIsEstimated = null,}) {
  return _then(_SimulcastEntryDto(
anime: null == anime ? _self.anime : anime // ignore: cast_nullable_to_non_nullable
as AnimeCardDto,airsAt: freezed == airsAt ? _self.airsAt : airsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,timeIsEstimated: null == timeIsEstimated ? _self.timeIsEstimated : timeIsEstimated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SimulcastEntryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnimeCardDtoCopyWith<$Res> get anime {
  
  return $AnimeCardDtoCopyWith<$Res>(_self.anime, (value) {
    return _then(_self.copyWith(anime: value));
  });
}
}


/// @nodoc
mixin _$TasteSuggestionDto {

@JsonKey(name: 'tmdb_id') int get tmdbId; String get title; int? get year;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'anime_id') String? get animeId;
/// Create a copy of TasteSuggestionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasteSuggestionDtoCopyWith<TasteSuggestionDto> get copyWith => _$TasteSuggestionDtoCopyWithImpl<TasteSuggestionDto>(this as TasteSuggestionDto, _$identity);

  /// Serializes this TasteSuggestionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TasteSuggestionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasteSuggestionDto&&(identical(other.tmdbId, _this.tmdbId) || other.tmdbId == _this.tmdbId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.coverImageUrl, _this.coverImageUrl) || other.coverImageUrl == _this.coverImageUrl)&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TasteSuggestionDto;
  return Object.hash(runtimeType,_this.tmdbId,_this.title,_this.year,_this.coverImageUrl,_this.animeId);
}

@override
String toString() {
  final _this = this as TasteSuggestionDto;
  return 'TasteSuggestionDto(tmdbId: ${_this.tmdbId}, title: ${_this.title}, year: ${_this.year}, coverImageUrl: ${_this.coverImageUrl}, animeId: ${_this.animeId})';
}


}

/// @nodoc
abstract mixin class $TasteSuggestionDtoCopyWith<$Res>  {
  factory $TasteSuggestionDtoCopyWith(TasteSuggestionDto value, $Res Function(TasteSuggestionDto) _then) = _$TasteSuggestionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'tmdb_id') int tmdbId, String title, int? year,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'anime_id') String? animeId
});




}
/// @nodoc
class _$TasteSuggestionDtoCopyWithImpl<$Res>
    implements $TasteSuggestionDtoCopyWith<$Res> {
  _$TasteSuggestionDtoCopyWithImpl(this._self, this._then);

  final TasteSuggestionDto _self;
  final $Res Function(TasteSuggestionDto) _then;

/// Create a copy of TasteSuggestionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tmdbId = null,Object? title = null,Object? year = freezed,Object? coverImageUrl = freezed,Object? animeId = freezed,}) {
  return _then(TasteSuggestionDto(
tmdbId: null == tmdbId ? _self.tmdbId : tmdbId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,animeId: freezed == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TasteSuggestionDto].
extension TasteSuggestionDtoPatterns on TasteSuggestionDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TasteSuggestionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TasteSuggestionDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TasteSuggestionDto value)  $default,){
final _that = this;
switch (_that) {
case _TasteSuggestionDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TasteSuggestionDto value)?  $default,){
final _that = this;
switch (_that) {
case _TasteSuggestionDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'tmdb_id')  int tmdbId,  String title,  int? year, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'anime_id')  String? animeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TasteSuggestionDto() when $default != null:
return $default(_that.tmdbId,_that.title,_that.year,_that.coverImageUrl,_that.animeId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'tmdb_id')  int tmdbId,  String title,  int? year, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'anime_id')  String? animeId)  $default,) {final _that = this;
switch (_that) {
case _TasteSuggestionDto():
return $default(_that.tmdbId,_that.title,_that.year,_that.coverImageUrl,_that.animeId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'tmdb_id')  int tmdbId,  String title,  int? year, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'anime_id')  String? animeId)?  $default,) {final _that = this;
switch (_that) {
case _TasteSuggestionDto() when $default != null:
return $default(_that.tmdbId,_that.title,_that.year,_that.coverImageUrl,_that.animeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TasteSuggestionDto implements TasteSuggestionDto {
  const _TasteSuggestionDto({@JsonKey(name: 'tmdb_id') this.tmdbId = 0, this.title = '', this.year, @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'anime_id') this.animeId});
  factory _TasteSuggestionDto.fromJson(Map<String, dynamic> json) => _$TasteSuggestionDtoFromJson(json);

@override@JsonKey(name: 'tmdb_id') final  int tmdbId;
@override@JsonKey() final  String title;
@override final  int? year;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'anime_id') final  String? animeId;

/// Create a copy of TasteSuggestionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TasteSuggestionDtoCopyWith<_TasteSuggestionDto> get copyWith => __$TasteSuggestionDtoCopyWithImpl<_TasteSuggestionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TasteSuggestionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TasteSuggestionDto&&(identical(other.tmdbId, tmdbId) || other.tmdbId == tmdbId)&&(identical(other.title, title) || other.title == title)&&(identical(other.year, year) || other.year == year)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.animeId, animeId) || other.animeId == animeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tmdbId,title,year,coverImageUrl,animeId);
}

@override
String toString() {
    return 'TasteSuggestionDto(tmdbId: $tmdbId, title: $title, year: $year, coverImageUrl: $coverImageUrl, animeId: $animeId)';
}


}

/// @nodoc
abstract mixin class _$TasteSuggestionDtoCopyWith<$Res> implements $TasteSuggestionDtoCopyWith<$Res> {
  factory _$TasteSuggestionDtoCopyWith(_TasteSuggestionDto value, $Res Function(_TasteSuggestionDto) _then) = __$TasteSuggestionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'tmdb_id') int tmdbId, String title, int? year,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'anime_id') String? animeId
});




}
/// @nodoc
class __$TasteSuggestionDtoCopyWithImpl<$Res>
    implements _$TasteSuggestionDtoCopyWith<$Res> {
  __$TasteSuggestionDtoCopyWithImpl(this._self, this._then);

  final _TasteSuggestionDto _self;
  final $Res Function(_TasteSuggestionDto) _then;

/// Create a copy of TasteSuggestionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tmdbId = null,Object? title = null,Object? year = freezed,Object? coverImageUrl = freezed,Object? animeId = freezed,}) {
  return _then(_TasteSuggestionDto(
tmdbId: null == tmdbId ? _self.tmdbId : tmdbId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,animeId: freezed == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SearchHitDto {

@JsonKey(name: 'anime_id') String? get animeId;@JsonKey(name: 'tmdb_id') int? get tmdbId;@JsonKey(name: 'media_type') String get mediaType; String get title;@JsonKey(name: 'matched_title') String? get matchedTitle;@JsonKey(name: 'title_romaji') String? get titleRomaji; int? get year;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'banner_image_url') String? get bannerImageUrl;@JsonKey(name: 'logo_image_url') String? get logoImageUrl;@JsonKey(name: 'color_hex') String? get colorHex; String get kind; String? get status;@JsonKey(name: 'average_score') double? get averageScore;
/// Create a copy of SearchHitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchHitDtoCopyWith<SearchHitDto> get copyWith => _$SearchHitDtoCopyWithImpl<SearchHitDto>(this as SearchHitDto, _$identity);

  /// Serializes this SearchHitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SearchHitDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchHitDto&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&(identical(other.tmdbId, _this.tmdbId) || other.tmdbId == _this.tmdbId)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.matchedTitle, _this.matchedTitle) || other.matchedTitle == _this.matchedTitle)&&(identical(other.titleRomaji, _this.titleRomaji) || other.titleRomaji == _this.titleRomaji)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.coverImageUrl, _this.coverImageUrl) || other.coverImageUrl == _this.coverImageUrl)&&(identical(other.bannerImageUrl, _this.bannerImageUrl) || other.bannerImageUrl == _this.bannerImageUrl)&&(identical(other.logoImageUrl, _this.logoImageUrl) || other.logoImageUrl == _this.logoImageUrl)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.averageScore, _this.averageScore) || other.averageScore == _this.averageScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SearchHitDto;
  return Object.hash(runtimeType,_this.animeId,_this.tmdbId,_this.mediaType,_this.title,_this.matchedTitle,_this.titleRomaji,_this.year,_this.coverImageUrl,_this.bannerImageUrl,_this.logoImageUrl,_this.colorHex,_this.kind,_this.status,_this.averageScore);
}

@override
String toString() {
  final _this = this as SearchHitDto;
  return 'SearchHitDto(animeId: ${_this.animeId}, tmdbId: ${_this.tmdbId}, mediaType: ${_this.mediaType}, title: ${_this.title}, matchedTitle: ${_this.matchedTitle}, titleRomaji: ${_this.titleRomaji}, year: ${_this.year}, coverImageUrl: ${_this.coverImageUrl}, bannerImageUrl: ${_this.bannerImageUrl}, logoImageUrl: ${_this.logoImageUrl}, colorHex: ${_this.colorHex}, kind: ${_this.kind}, status: ${_this.status}, averageScore: ${_this.averageScore})';
}


}

/// @nodoc
abstract mixin class $SearchHitDtoCopyWith<$Res>  {
  factory $SearchHitDtoCopyWith(SearchHitDto value, $Res Function(SearchHitDto) _then) = _$SearchHitDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'anime_id') String? animeId,@JsonKey(name: 'tmdb_id') int? tmdbId,@JsonKey(name: 'media_type') String mediaType, String title,@JsonKey(name: 'matched_title') String? matchedTitle,@JsonKey(name: 'title_romaji') String? titleRomaji, int? year,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'color_hex') String? colorHex, String kind, String? status,@JsonKey(name: 'average_score') double? averageScore
});




}
/// @nodoc
class _$SearchHitDtoCopyWithImpl<$Res>
    implements $SearchHitDtoCopyWith<$Res> {
  _$SearchHitDtoCopyWithImpl(this._self, this._then);

  final SearchHitDto _self;
  final $Res Function(SearchHitDto) _then;

/// Create a copy of SearchHitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animeId = freezed,Object? tmdbId = freezed,Object? mediaType = null,Object? title = null,Object? matchedTitle = freezed,Object? titleRomaji = freezed,Object? year = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? colorHex = freezed,Object? kind = null,Object? status = freezed,Object? averageScore = freezed,}) {
  return _then(SearchHitDto(
animeId: freezed == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String?,tmdbId: freezed == tmdbId ? _self.tmdbId : tmdbId // ignore: cast_nullable_to_non_nullable
as int?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,matchedTitle: freezed == matchedTitle ? _self.matchedTitle : matchedTitle // ignore: cast_nullable_to_non_nullable
as String?,titleRomaji: freezed == titleRomaji ? _self.titleRomaji : titleRomaji // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchHitDto].
extension SearchHitDtoPatterns on SearchHitDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchHitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchHitDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchHitDto value)  $default,){
final _that = this;
switch (_that) {
case _SearchHitDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchHitDto value)?  $default,){
final _that = this;
switch (_that) {
case _SearchHitDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String? animeId, @JsonKey(name: 'tmdb_id')  int? tmdbId, @JsonKey(name: 'media_type')  String mediaType,  String title, @JsonKey(name: 'matched_title')  String? matchedTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji,  int? year, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String? status, @JsonKey(name: 'average_score')  double? averageScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchHitDto() when $default != null:
return $default(_that.animeId,_that.tmdbId,_that.mediaType,_that.title,_that.matchedTitle,_that.titleRomaji,_that.year,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.averageScore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String? animeId, @JsonKey(name: 'tmdb_id')  int? tmdbId, @JsonKey(name: 'media_type')  String mediaType,  String title, @JsonKey(name: 'matched_title')  String? matchedTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji,  int? year, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String? status, @JsonKey(name: 'average_score')  double? averageScore)  $default,) {final _that = this;
switch (_that) {
case _SearchHitDto():
return $default(_that.animeId,_that.tmdbId,_that.mediaType,_that.title,_that.matchedTitle,_that.titleRomaji,_that.year,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.averageScore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'anime_id')  String? animeId, @JsonKey(name: 'tmdb_id')  int? tmdbId, @JsonKey(name: 'media_type')  String mediaType,  String title, @JsonKey(name: 'matched_title')  String? matchedTitle, @JsonKey(name: 'title_romaji')  String? titleRomaji,  int? year, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'color_hex')  String? colorHex,  String kind,  String? status, @JsonKey(name: 'average_score')  double? averageScore)?  $default,) {final _that = this;
switch (_that) {
case _SearchHitDto() when $default != null:
return $default(_that.animeId,_that.tmdbId,_that.mediaType,_that.title,_that.matchedTitle,_that.titleRomaji,_that.year,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.colorHex,_that.kind,_that.status,_that.averageScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchHitDto implements SearchHitDto {
  const _SearchHitDto({@JsonKey(name: 'anime_id') this.animeId, @JsonKey(name: 'tmdb_id') this.tmdbId, @JsonKey(name: 'media_type') this.mediaType = 'tv', this.title = '', @JsonKey(name: 'matched_title') this.matchedTitle, @JsonKey(name: 'title_romaji') this.titleRomaji, this.year, @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'banner_image_url') this.bannerImageUrl, @JsonKey(name: 'logo_image_url') this.logoImageUrl, @JsonKey(name: 'color_hex') this.colorHex, this.kind = 'tv', this.status, @JsonKey(name: 'average_score') this.averageScore});
  factory _SearchHitDto.fromJson(Map<String, dynamic> json) => _$SearchHitDtoFromJson(json);

@override@JsonKey(name: 'anime_id') final  String? animeId;
@override@JsonKey(name: 'tmdb_id') final  int? tmdbId;
@override@JsonKey(name: 'media_type') final  String mediaType;
@override@JsonKey() final  String title;
@override@JsonKey(name: 'matched_title') final  String? matchedTitle;
@override@JsonKey(name: 'title_romaji') final  String? titleRomaji;
@override final  int? year;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'banner_image_url') final  String? bannerImageUrl;
@override@JsonKey(name: 'logo_image_url') final  String? logoImageUrl;
@override@JsonKey(name: 'color_hex') final  String? colorHex;
@override@JsonKey() final  String kind;
@override final  String? status;
@override@JsonKey(name: 'average_score') final  double? averageScore;

/// Create a copy of SearchHitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchHitDtoCopyWith<_SearchHitDto> get copyWith => __$SearchHitDtoCopyWithImpl<_SearchHitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchHitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchHitDto&&(identical(other.animeId, animeId) || other.animeId == animeId)&&(identical(other.tmdbId, tmdbId) || other.tmdbId == tmdbId)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.title, title) || other.title == title)&&(identical(other.matchedTitle, matchedTitle) || other.matchedTitle == matchedTitle)&&(identical(other.titleRomaji, titleRomaji) || other.titleRomaji == titleRomaji)&&(identical(other.year, year) || other.year == year)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.bannerImageUrl, bannerImageUrl) || other.bannerImageUrl == bannerImageUrl)&&(identical(other.logoImageUrl, logoImageUrl) || other.logoImageUrl == logoImageUrl)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,animeId,tmdbId,mediaType,title,matchedTitle,titleRomaji,year,coverImageUrl,bannerImageUrl,logoImageUrl,colorHex,kind,status,averageScore);
}

@override
String toString() {
    return 'SearchHitDto(animeId: $animeId, tmdbId: $tmdbId, mediaType: $mediaType, title: $title, matchedTitle: $matchedTitle, titleRomaji: $titleRomaji, year: $year, coverImageUrl: $coverImageUrl, bannerImageUrl: $bannerImageUrl, logoImageUrl: $logoImageUrl, colorHex: $colorHex, kind: $kind, status: $status, averageScore: $averageScore)';
}


}

/// @nodoc
abstract mixin class _$SearchHitDtoCopyWith<$Res> implements $SearchHitDtoCopyWith<$Res> {
  factory _$SearchHitDtoCopyWith(_SearchHitDto value, $Res Function(_SearchHitDto) _then) = __$SearchHitDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'anime_id') String? animeId,@JsonKey(name: 'tmdb_id') int? tmdbId,@JsonKey(name: 'media_type') String mediaType, String title,@JsonKey(name: 'matched_title') String? matchedTitle,@JsonKey(name: 'title_romaji') String? titleRomaji, int? year,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'color_hex') String? colorHex, String kind, String? status,@JsonKey(name: 'average_score') double? averageScore
});




}
/// @nodoc
class __$SearchHitDtoCopyWithImpl<$Res>
    implements _$SearchHitDtoCopyWith<$Res> {
  __$SearchHitDtoCopyWithImpl(this._self, this._then);

  final _SearchHitDto _self;
  final $Res Function(_SearchHitDto) _then;

/// Create a copy of SearchHitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animeId = freezed,Object? tmdbId = freezed,Object? mediaType = null,Object? title = null,Object? matchedTitle = freezed,Object? titleRomaji = freezed,Object? year = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? colorHex = freezed,Object? kind = null,Object? status = freezed,Object? averageScore = freezed,}) {
  return _then(_SearchHitDto(
animeId: freezed == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String?,tmdbId: freezed == tmdbId ? _self.tmdbId : tmdbId // ignore: cast_nullable_to_non_nullable
as int?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,matchedTitle: freezed == matchedTitle ? _self.matchedTitle : matchedTitle // ignore: cast_nullable_to_non_nullable
as String?,titleRomaji: freezed == titleRomaji ? _self.titleRomaji : titleRomaji // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$EpisodeStreamDto {

 String get url;@JsonKey(name: 'info_hash') String get infoHash;@JsonKey(name: 'file_name') String? get fileName;@JsonKey(name: 'size_bytes') int? get sizeBytes;@JsonKey(name: 'expires_at') int? get expiresAt;
/// Create a copy of EpisodeStreamDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeStreamDtoCopyWith<EpisodeStreamDto> get copyWith => _$EpisodeStreamDtoCopyWithImpl<EpisodeStreamDto>(this as EpisodeStreamDto, _$identity);

  /// Serializes this EpisodeStreamDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeStreamDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeStreamDto&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.infoHash, _this.infoHash) || other.infoHash == _this.infoHash)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeStreamDto;
  return Object.hash(runtimeType,_this.url,_this.infoHash,_this.fileName,_this.sizeBytes,_this.expiresAt);
}

@override
String toString() {
  final _this = this as EpisodeStreamDto;
  return 'EpisodeStreamDto(url: ${_this.url}, infoHash: ${_this.infoHash}, fileName: ${_this.fileName}, sizeBytes: ${_this.sizeBytes}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $EpisodeStreamDtoCopyWith<$Res>  {
  factory $EpisodeStreamDtoCopyWith(EpisodeStreamDto value, $Res Function(EpisodeStreamDto) _then) = _$EpisodeStreamDtoCopyWithImpl;
@useResult
$Res call({
 String url,@JsonKey(name: 'info_hash') String infoHash,@JsonKey(name: 'file_name') String? fileName,@JsonKey(name: 'size_bytes') int? sizeBytes,@JsonKey(name: 'expires_at') int? expiresAt
});




}
/// @nodoc
class _$EpisodeStreamDtoCopyWithImpl<$Res>
    implements $EpisodeStreamDtoCopyWith<$Res> {
  _$EpisodeStreamDtoCopyWithImpl(this._self, this._then);

  final EpisodeStreamDto _self;
  final $Res Function(EpisodeStreamDto) _then;

/// Create a copy of EpisodeStreamDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? infoHash = null,Object? fileName = freezed,Object? sizeBytes = freezed,Object? expiresAt = freezed,}) {
  return _then(EpisodeStreamDto(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,infoHash: null == infoHash ? _self.infoHash : infoHash // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeStreamDto].
extension EpisodeStreamDtoPatterns on EpisodeStreamDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeStreamDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeStreamDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeStreamDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeStreamDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeStreamDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeStreamDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'info_hash')  String infoHash, @JsonKey(name: 'file_name')  String? fileName, @JsonKey(name: 'size_bytes')  int? sizeBytes, @JsonKey(name: 'expires_at')  int? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeStreamDto() when $default != null:
return $default(_that.url,_that.infoHash,_that.fileName,_that.sizeBytes,_that.expiresAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url, @JsonKey(name: 'info_hash')  String infoHash, @JsonKey(name: 'file_name')  String? fileName, @JsonKey(name: 'size_bytes')  int? sizeBytes, @JsonKey(name: 'expires_at')  int? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _EpisodeStreamDto():
return $default(_that.url,_that.infoHash,_that.fileName,_that.sizeBytes,_that.expiresAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url, @JsonKey(name: 'info_hash')  String infoHash, @JsonKey(name: 'file_name')  String? fileName, @JsonKey(name: 'size_bytes')  int? sizeBytes, @JsonKey(name: 'expires_at')  int? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeStreamDto() when $default != null:
return $default(_that.url,_that.infoHash,_that.fileName,_that.sizeBytes,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeStreamDto implements EpisodeStreamDto {
  const _EpisodeStreamDto({required this.url, @JsonKey(name: 'info_hash') this.infoHash = '', @JsonKey(name: 'file_name') this.fileName, @JsonKey(name: 'size_bytes') this.sizeBytes, @JsonKey(name: 'expires_at') this.expiresAt});
  factory _EpisodeStreamDto.fromJson(Map<String, dynamic> json) => _$EpisodeStreamDtoFromJson(json);

@override final  String url;
@override@JsonKey(name: 'info_hash') final  String infoHash;
@override@JsonKey(name: 'file_name') final  String? fileName;
@override@JsonKey(name: 'size_bytes') final  int? sizeBytes;
@override@JsonKey(name: 'expires_at') final  int? expiresAt;

/// Create a copy of EpisodeStreamDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeStreamDtoCopyWith<_EpisodeStreamDto> get copyWith => __$EpisodeStreamDtoCopyWithImpl<_EpisodeStreamDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeStreamDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeStreamDto&&(identical(other.url, url) || other.url == url)&&(identical(other.infoHash, infoHash) || other.infoHash == infoHash)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,infoHash,fileName,sizeBytes,expiresAt);
}

@override
String toString() {
    return 'EpisodeStreamDto(url: $url, infoHash: $infoHash, fileName: $fileName, sizeBytes: $sizeBytes, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$EpisodeStreamDtoCopyWith<$Res> implements $EpisodeStreamDtoCopyWith<$Res> {
  factory _$EpisodeStreamDtoCopyWith(_EpisodeStreamDto value, $Res Function(_EpisodeStreamDto) _then) = __$EpisodeStreamDtoCopyWithImpl;
@override @useResult
$Res call({
 String url,@JsonKey(name: 'info_hash') String infoHash,@JsonKey(name: 'file_name') String? fileName,@JsonKey(name: 'size_bytes') int? sizeBytes,@JsonKey(name: 'expires_at') int? expiresAt
});




}
/// @nodoc
class __$EpisodeStreamDtoCopyWithImpl<$Res>
    implements _$EpisodeStreamDtoCopyWith<$Res> {
  __$EpisodeStreamDtoCopyWithImpl(this._self, this._then);

  final _EpisodeStreamDto _self;
  final $Res Function(_EpisodeStreamDto) _then;

/// Create a copy of EpisodeStreamDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? infoHash = null,Object? fileName = freezed,Object? sizeBytes = freezed,Object? expiresAt = freezed,}) {
  return _then(_EpisodeStreamDto(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,infoHash: null == infoHash ? _self.infoHash : infoHash // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$EpisodeSourcesResponseDto {

@JsonKey(name: 'episode_id') String get episodeId;@JsonKey(name: 'season_number') int? get seasonNumber;@JsonKey(name: 'episode_number') int? get episodeNumber;@JsonKey(name: 'absolute_number') int? get absoluteNumber;@JsonKey(name: 'default_source') SourceDto? get defaultSource;@JsonKey(name: 'sources_by_resolution') Map<String, List<SourceDto>> get sourcesByResolution;@JsonKey(name: 'inline_audio_tracks') List<String> get inlineAudioTracks;@JsonKey(name: 'languages_requiring_switch') List<String> get languagesRequiringSwitch;@JsonKey(name: 'total_sources') int get totalSources;
/// Create a copy of EpisodeSourcesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeSourcesResponseDtoCopyWith<EpisodeSourcesResponseDto> get copyWith => _$EpisodeSourcesResponseDtoCopyWithImpl<EpisodeSourcesResponseDto>(this as EpisodeSourcesResponseDto, _$identity);

  /// Serializes this EpisodeSourcesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeSourcesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeSourcesResponseDto&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.seasonNumber, _this.seasonNumber) || other.seasonNumber == _this.seasonNumber)&&(identical(other.episodeNumber, _this.episodeNumber) || other.episodeNumber == _this.episodeNumber)&&(identical(other.absoluteNumber, _this.absoluteNumber) || other.absoluteNumber == _this.absoluteNumber)&&(identical(other.defaultSource, _this.defaultSource) || other.defaultSource == _this.defaultSource)&&const DeepCollectionEquality().equals(other.sourcesByResolution, _this.sourcesByResolution)&&const DeepCollectionEquality().equals(other.inlineAudioTracks, _this.inlineAudioTracks)&&const DeepCollectionEquality().equals(other.languagesRequiringSwitch, _this.languagesRequiringSwitch)&&(identical(other.totalSources, _this.totalSources) || other.totalSources == _this.totalSources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeSourcesResponseDto;
  return Object.hash(runtimeType,_this.episodeId,_this.seasonNumber,_this.episodeNumber,_this.absoluteNumber,_this.defaultSource,const DeepCollectionEquality().hash(_this.sourcesByResolution),const DeepCollectionEquality().hash(_this.inlineAudioTracks),const DeepCollectionEquality().hash(_this.languagesRequiringSwitch),_this.totalSources);
}

@override
String toString() {
  final _this = this as EpisodeSourcesResponseDto;
  return 'EpisodeSourcesResponseDto(episodeId: ${_this.episodeId}, seasonNumber: ${_this.seasonNumber}, episodeNumber: ${_this.episodeNumber}, absoluteNumber: ${_this.absoluteNumber}, defaultSource: ${_this.defaultSource}, sourcesByResolution: ${_this.sourcesByResolution}, inlineAudioTracks: ${_this.inlineAudioTracks}, languagesRequiringSwitch: ${_this.languagesRequiringSwitch}, totalSources: ${_this.totalSources})';
}


}

/// @nodoc
abstract mixin class $EpisodeSourcesResponseDtoCopyWith<$Res>  {
  factory $EpisodeSourcesResponseDtoCopyWith(EpisodeSourcesResponseDto value, $Res Function(EpisodeSourcesResponseDto) _then) = _$EpisodeSourcesResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId,@JsonKey(name: 'season_number') int? seasonNumber,@JsonKey(name: 'episode_number') int? episodeNumber,@JsonKey(name: 'absolute_number') int? absoluteNumber,@JsonKey(name: 'default_source') SourceDto? defaultSource,@JsonKey(name: 'sources_by_resolution') Map<String, List<SourceDto>> sourcesByResolution,@JsonKey(name: 'inline_audio_tracks') List<String> inlineAudioTracks,@JsonKey(name: 'languages_requiring_switch') List<String> languagesRequiringSwitch,@JsonKey(name: 'total_sources') int totalSources
});


$SourceDtoCopyWith<$Res>? get defaultSource;

}
/// @nodoc
class _$EpisodeSourcesResponseDtoCopyWithImpl<$Res>
    implements $EpisodeSourcesResponseDtoCopyWith<$Res> {
  _$EpisodeSourcesResponseDtoCopyWithImpl(this._self, this._then);

  final EpisodeSourcesResponseDto _self;
  final $Res Function(EpisodeSourcesResponseDto) _then;

/// Create a copy of EpisodeSourcesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeId = null,Object? seasonNumber = freezed,Object? episodeNumber = freezed,Object? absoluteNumber = freezed,Object? defaultSource = freezed,Object? sourcesByResolution = null,Object? inlineAudioTracks = null,Object? languagesRequiringSwitch = null,Object? totalSources = null,}) {
  return _then(EpisodeSourcesResponseDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,seasonNumber: freezed == seasonNumber ? _self.seasonNumber : seasonNumber // ignore: cast_nullable_to_non_nullable
as int?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,absoluteNumber: freezed == absoluteNumber ? _self.absoluteNumber : absoluteNumber // ignore: cast_nullable_to_non_nullable
as int?,defaultSource: freezed == defaultSource ? _self.defaultSource : defaultSource // ignore: cast_nullable_to_non_nullable
as SourceDto?,sourcesByResolution: null == sourcesByResolution ? _self.sourcesByResolution : sourcesByResolution // ignore: cast_nullable_to_non_nullable
as Map<String, List<SourceDto>>,inlineAudioTracks: null == inlineAudioTracks ? _self.inlineAudioTracks : inlineAudioTracks // ignore: cast_nullable_to_non_nullable
as List<String>,languagesRequiringSwitch: null == languagesRequiringSwitch ? _self.languagesRequiringSwitch : languagesRequiringSwitch // ignore: cast_nullable_to_non_nullable
as List<String>,totalSources: null == totalSources ? _self.totalSources : totalSources // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of EpisodeSourcesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceDtoCopyWith<$Res>? get defaultSource {
    if (_self.defaultSource == null) {
    return null;
  }

  return $SourceDtoCopyWith<$Res>(_self.defaultSource!, (value) {
    return _then(_self.copyWith(defaultSource: value));
  });
}
}


/// Adds pattern-matching-related methods to [EpisodeSourcesResponseDto].
extension EpisodeSourcesResponseDtoPatterns on EpisodeSourcesResponseDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeSourcesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeSourcesResponseDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeSourcesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeSourcesResponseDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeSourcesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeSourcesResponseDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'season_number')  int? seasonNumber, @JsonKey(name: 'episode_number')  int? episodeNumber, @JsonKey(name: 'absolute_number')  int? absoluteNumber, @JsonKey(name: 'default_source')  SourceDto? defaultSource, @JsonKey(name: 'sources_by_resolution')  Map<String, List<SourceDto>> sourcesByResolution, @JsonKey(name: 'inline_audio_tracks')  List<String> inlineAudioTracks, @JsonKey(name: 'languages_requiring_switch')  List<String> languagesRequiringSwitch, @JsonKey(name: 'total_sources')  int totalSources)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeSourcesResponseDto() when $default != null:
return $default(_that.episodeId,_that.seasonNumber,_that.episodeNumber,_that.absoluteNumber,_that.defaultSource,_that.sourcesByResolution,_that.inlineAudioTracks,_that.languagesRequiringSwitch,_that.totalSources);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'season_number')  int? seasonNumber, @JsonKey(name: 'episode_number')  int? episodeNumber, @JsonKey(name: 'absolute_number')  int? absoluteNumber, @JsonKey(name: 'default_source')  SourceDto? defaultSource, @JsonKey(name: 'sources_by_resolution')  Map<String, List<SourceDto>> sourcesByResolution, @JsonKey(name: 'inline_audio_tracks')  List<String> inlineAudioTracks, @JsonKey(name: 'languages_requiring_switch')  List<String> languagesRequiringSwitch, @JsonKey(name: 'total_sources')  int totalSources)  $default,) {final _that = this;
switch (_that) {
case _EpisodeSourcesResponseDto():
return $default(_that.episodeId,_that.seasonNumber,_that.episodeNumber,_that.absoluteNumber,_that.defaultSource,_that.sourcesByResolution,_that.inlineAudioTracks,_that.languagesRequiringSwitch,_that.totalSources);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'season_number')  int? seasonNumber, @JsonKey(name: 'episode_number')  int? episodeNumber, @JsonKey(name: 'absolute_number')  int? absoluteNumber, @JsonKey(name: 'default_source')  SourceDto? defaultSource, @JsonKey(name: 'sources_by_resolution')  Map<String, List<SourceDto>> sourcesByResolution, @JsonKey(name: 'inline_audio_tracks')  List<String> inlineAudioTracks, @JsonKey(name: 'languages_requiring_switch')  List<String> languagesRequiringSwitch, @JsonKey(name: 'total_sources')  int totalSources)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeSourcesResponseDto() when $default != null:
return $default(_that.episodeId,_that.seasonNumber,_that.episodeNumber,_that.absoluteNumber,_that.defaultSource,_that.sourcesByResolution,_that.inlineAudioTracks,_that.languagesRequiringSwitch,_that.totalSources);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeSourcesResponseDto implements EpisodeSourcesResponseDto {
  const _EpisodeSourcesResponseDto({@JsonKey(name: 'episode_id') required this.episodeId, @JsonKey(name: 'season_number') this.seasonNumber, @JsonKey(name: 'episode_number') this.episodeNumber, @JsonKey(name: 'absolute_number') this.absoluteNumber, @JsonKey(name: 'default_source') this.defaultSource, @JsonKey(name: 'sources_by_resolution')  Map<String, List<SourceDto>> sourcesByResolution = const {}, @JsonKey(name: 'inline_audio_tracks')  List<String> inlineAudioTracks = const [], @JsonKey(name: 'languages_requiring_switch')  List<String> languagesRequiringSwitch = const [], @JsonKey(name: 'total_sources') this.totalSources = 0}): _sourcesByResolution = sourcesByResolution,_inlineAudioTracks = inlineAudioTracks,_languagesRequiringSwitch = languagesRequiringSwitch;
  factory _EpisodeSourcesResponseDto.fromJson(Map<String, dynamic> json) => _$EpisodeSourcesResponseDtoFromJson(json);

@override@JsonKey(name: 'episode_id') final  String episodeId;
@override@JsonKey(name: 'season_number') final  int? seasonNumber;
@override@JsonKey(name: 'episode_number') final  int? episodeNumber;
@override@JsonKey(name: 'absolute_number') final  int? absoluteNumber;
@override@JsonKey(name: 'default_source') final  SourceDto? defaultSource;
 final  Map<String, List<SourceDto>> _sourcesByResolution;
@override@JsonKey(name: 'sources_by_resolution') Map<String, List<SourceDto>> get sourcesByResolution {
  if (_sourcesByResolution is EqualUnmodifiableMapView) return _sourcesByResolution;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sourcesByResolution);
}

 final  List<String> _inlineAudioTracks;
@override@JsonKey(name: 'inline_audio_tracks') List<String> get inlineAudioTracks {
  if (_inlineAudioTracks is EqualUnmodifiableListView) return _inlineAudioTracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inlineAudioTracks);
}

 final  List<String> _languagesRequiringSwitch;
@override@JsonKey(name: 'languages_requiring_switch') List<String> get languagesRequiringSwitch {
  if (_languagesRequiringSwitch is EqualUnmodifiableListView) return _languagesRequiringSwitch;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languagesRequiringSwitch);
}

@override@JsonKey(name: 'total_sources') final  int totalSources;

/// Create a copy of EpisodeSourcesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeSourcesResponseDtoCopyWith<_EpisodeSourcesResponseDto> get copyWith => __$EpisodeSourcesResponseDtoCopyWithImpl<_EpisodeSourcesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeSourcesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeSourcesResponseDto&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.seasonNumber, seasonNumber) || other.seasonNumber == seasonNumber)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber)&&(identical(other.absoluteNumber, absoluteNumber) || other.absoluteNumber == absoluteNumber)&&(identical(other.defaultSource, defaultSource) || other.defaultSource == defaultSource)&&const DeepCollectionEquality().equals(other.sourcesByResolution, _sourcesByResolution)&&const DeepCollectionEquality().equals(other.inlineAudioTracks, _inlineAudioTracks)&&const DeepCollectionEquality().equals(other.languagesRequiringSwitch, _languagesRequiringSwitch)&&(identical(other.totalSources, totalSources) || other.totalSources == totalSources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,episodeId,seasonNumber,episodeNumber,absoluteNumber,defaultSource,const DeepCollectionEquality().hash(_sourcesByResolution),const DeepCollectionEquality().hash(_inlineAudioTracks),const DeepCollectionEquality().hash(_languagesRequiringSwitch),totalSources);
}

@override
String toString() {
    return 'EpisodeSourcesResponseDto(episodeId: $episodeId, seasonNumber: $seasonNumber, episodeNumber: $episodeNumber, absoluteNumber: $absoluteNumber, defaultSource: $defaultSource, sourcesByResolution: $sourcesByResolution, inlineAudioTracks: $inlineAudioTracks, languagesRequiringSwitch: $languagesRequiringSwitch, totalSources: $totalSources)';
}


}

/// @nodoc
abstract mixin class _$EpisodeSourcesResponseDtoCopyWith<$Res> implements $EpisodeSourcesResponseDtoCopyWith<$Res> {
  factory _$EpisodeSourcesResponseDtoCopyWith(_EpisodeSourcesResponseDto value, $Res Function(_EpisodeSourcesResponseDto) _then) = __$EpisodeSourcesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId,@JsonKey(name: 'season_number') int? seasonNumber,@JsonKey(name: 'episode_number') int? episodeNumber,@JsonKey(name: 'absolute_number') int? absoluteNumber,@JsonKey(name: 'default_source') SourceDto? defaultSource,@JsonKey(name: 'sources_by_resolution') Map<String, List<SourceDto>> sourcesByResolution,@JsonKey(name: 'inline_audio_tracks') List<String> inlineAudioTracks,@JsonKey(name: 'languages_requiring_switch') List<String> languagesRequiringSwitch,@JsonKey(name: 'total_sources') int totalSources
});


@override $SourceDtoCopyWith<$Res>? get defaultSource;

}
/// @nodoc
class __$EpisodeSourcesResponseDtoCopyWithImpl<$Res>
    implements _$EpisodeSourcesResponseDtoCopyWith<$Res> {
  __$EpisodeSourcesResponseDtoCopyWithImpl(this._self, this._then);

  final _EpisodeSourcesResponseDto _self;
  final $Res Function(_EpisodeSourcesResponseDto) _then;

/// Create a copy of EpisodeSourcesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeId = null,Object? seasonNumber = freezed,Object? episodeNumber = freezed,Object? absoluteNumber = freezed,Object? defaultSource = freezed,Object? sourcesByResolution = null,Object? inlineAudioTracks = null,Object? languagesRequiringSwitch = null,Object? totalSources = null,}) {
  return _then(_EpisodeSourcesResponseDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,seasonNumber: freezed == seasonNumber ? _self.seasonNumber : seasonNumber // ignore: cast_nullable_to_non_nullable
as int?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,absoluteNumber: freezed == absoluteNumber ? _self.absoluteNumber : absoluteNumber // ignore: cast_nullable_to_non_nullable
as int?,defaultSource: freezed == defaultSource ? _self.defaultSource : defaultSource // ignore: cast_nullable_to_non_nullable
as SourceDto?,sourcesByResolution: null == sourcesByResolution ? _self._sourcesByResolution : sourcesByResolution // ignore: cast_nullable_to_non_nullable
as Map<String, List<SourceDto>>,inlineAudioTracks: null == inlineAudioTracks ? _self._inlineAudioTracks : inlineAudioTracks // ignore: cast_nullable_to_non_nullable
as List<String>,languagesRequiringSwitch: null == languagesRequiringSwitch ? _self._languagesRequiringSwitch : languagesRequiringSwitch // ignore: cast_nullable_to_non_nullable
as List<String>,totalSources: null == totalSources ? _self.totalSources : totalSources // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of EpisodeSourcesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceDtoCopyWith<$Res>? get defaultSource {
    if (_self.defaultSource == null) {
    return null;
  }

  return $SourceDtoCopyWith<$Res>(_self.defaultSource!, (value) {
    return _then(_self.copyWith(defaultSource: value));
  });
}
}


/// @nodoc
mixin _$AnimeImageDto {

 String get kind; String get path;@JsonKey(name: 'thumb_url') String get thumbUrl;@JsonKey(name: 'full_url') String get fullUrl; String? get lang; int? get width; int? get height;@JsonKey(name: 'vote_average') double? get voteAverage;@JsonKey(name: 'vote_count') int? get voteCount; bool get selected;
/// Create a copy of AnimeImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeImageDtoCopyWith<AnimeImageDto> get copyWith => _$AnimeImageDtoCopyWithImpl<AnimeImageDto>(this as AnimeImageDto, _$identity);

  /// Serializes this AnimeImageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeImageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeImageDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.thumbUrl, _this.thumbUrl) || other.thumbUrl == _this.thumbUrl)&&(identical(other.fullUrl, _this.fullUrl) || other.fullUrl == _this.fullUrl)&&(identical(other.lang, _this.lang) || other.lang == _this.lang)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.voteAverage, _this.voteAverage) || other.voteAverage == _this.voteAverage)&&(identical(other.voteCount, _this.voteCount) || other.voteCount == _this.voteCount)&&(identical(other.selected, _this.selected) || other.selected == _this.selected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeImageDto;
  return Object.hash(runtimeType,_this.kind,_this.path,_this.thumbUrl,_this.fullUrl,_this.lang,_this.width,_this.height,_this.voteAverage,_this.voteCount,_this.selected);
}

@override
String toString() {
  final _this = this as AnimeImageDto;
  return 'AnimeImageDto(kind: ${_this.kind}, path: ${_this.path}, thumbUrl: ${_this.thumbUrl}, fullUrl: ${_this.fullUrl}, lang: ${_this.lang}, width: ${_this.width}, height: ${_this.height}, voteAverage: ${_this.voteAverage}, voteCount: ${_this.voteCount}, selected: ${_this.selected})';
}


}

/// @nodoc
abstract mixin class $AnimeImageDtoCopyWith<$Res>  {
  factory $AnimeImageDtoCopyWith(AnimeImageDto value, $Res Function(AnimeImageDto) _then) = _$AnimeImageDtoCopyWithImpl;
@useResult
$Res call({
 String kind, String path,@JsonKey(name: 'thumb_url') String thumbUrl,@JsonKey(name: 'full_url') String fullUrl, String? lang, int? width, int? height,@JsonKey(name: 'vote_average') double? voteAverage,@JsonKey(name: 'vote_count') int? voteCount, bool selected
});




}
/// @nodoc
class _$AnimeImageDtoCopyWithImpl<$Res>
    implements $AnimeImageDtoCopyWith<$Res> {
  _$AnimeImageDtoCopyWithImpl(this._self, this._then);

  final AnimeImageDto _self;
  final $Res Function(AnimeImageDto) _then;

/// Create a copy of AnimeImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? path = null,Object? thumbUrl = null,Object? fullUrl = null,Object? lang = freezed,Object? width = freezed,Object? height = freezed,Object? voteAverage = freezed,Object? voteCount = freezed,Object? selected = null,}) {
  return _then(AnimeImageDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,thumbUrl: null == thumbUrl ? _self.thumbUrl : thumbUrl // ignore: cast_nullable_to_non_nullable
as String,fullUrl: null == fullUrl ? _self.fullUrl : fullUrl // ignore: cast_nullable_to_non_nullable
as String,lang: freezed == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,voteAverage: freezed == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as double?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeImageDto].
extension AnimeImageDtoPatterns on AnimeImageDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeImageDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeImageDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeImageDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeImageDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String path, @JsonKey(name: 'thumb_url')  String thumbUrl, @JsonKey(name: 'full_url')  String fullUrl,  String? lang,  int? width,  int? height, @JsonKey(name: 'vote_average')  double? voteAverage, @JsonKey(name: 'vote_count')  int? voteCount,  bool selected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeImageDto() when $default != null:
return $default(_that.kind,_that.path,_that.thumbUrl,_that.fullUrl,_that.lang,_that.width,_that.height,_that.voteAverage,_that.voteCount,_that.selected);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String path, @JsonKey(name: 'thumb_url')  String thumbUrl, @JsonKey(name: 'full_url')  String fullUrl,  String? lang,  int? width,  int? height, @JsonKey(name: 'vote_average')  double? voteAverage, @JsonKey(name: 'vote_count')  int? voteCount,  bool selected)  $default,) {final _that = this;
switch (_that) {
case _AnimeImageDto():
return $default(_that.kind,_that.path,_that.thumbUrl,_that.fullUrl,_that.lang,_that.width,_that.height,_that.voteAverage,_that.voteCount,_that.selected);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String path, @JsonKey(name: 'thumb_url')  String thumbUrl, @JsonKey(name: 'full_url')  String fullUrl,  String? lang,  int? width,  int? height, @JsonKey(name: 'vote_average')  double? voteAverage, @JsonKey(name: 'vote_count')  int? voteCount,  bool selected)?  $default,) {final _that = this;
switch (_that) {
case _AnimeImageDto() when $default != null:
return $default(_that.kind,_that.path,_that.thumbUrl,_that.fullUrl,_that.lang,_that.width,_that.height,_that.voteAverage,_that.voteCount,_that.selected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeImageDto implements AnimeImageDto {
  const _AnimeImageDto({required this.kind, required this.path, @JsonKey(name: 'thumb_url') required this.thumbUrl, @JsonKey(name: 'full_url') required this.fullUrl, this.lang, this.width, this.height, @JsonKey(name: 'vote_average') this.voteAverage, @JsonKey(name: 'vote_count') this.voteCount, this.selected = false});
  factory _AnimeImageDto.fromJson(Map<String, dynamic> json) => _$AnimeImageDtoFromJson(json);

@override final  String kind;
@override final  String path;
@override@JsonKey(name: 'thumb_url') final  String thumbUrl;
@override@JsonKey(name: 'full_url') final  String fullUrl;
@override final  String? lang;
@override final  int? width;
@override final  int? height;
@override@JsonKey(name: 'vote_average') final  double? voteAverage;
@override@JsonKey(name: 'vote_count') final  int? voteCount;
@override@JsonKey() final  bool selected;

/// Create a copy of AnimeImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeImageDtoCopyWith<_AnimeImageDto> get copyWith => __$AnimeImageDtoCopyWithImpl<_AnimeImageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeImageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeImageDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.path, path) || other.path == path)&&(identical(other.thumbUrl, thumbUrl) || other.thumbUrl == thumbUrl)&&(identical(other.fullUrl, fullUrl) || other.fullUrl == fullUrl)&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount)&&(identical(other.selected, selected) || other.selected == selected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,path,thumbUrl,fullUrl,lang,width,height,voteAverage,voteCount,selected);
}

@override
String toString() {
    return 'AnimeImageDto(kind: $kind, path: $path, thumbUrl: $thumbUrl, fullUrl: $fullUrl, lang: $lang, width: $width, height: $height, voteAverage: $voteAverage, voteCount: $voteCount, selected: $selected)';
}


}

/// @nodoc
abstract mixin class _$AnimeImageDtoCopyWith<$Res> implements $AnimeImageDtoCopyWith<$Res> {
  factory _$AnimeImageDtoCopyWith(_AnimeImageDto value, $Res Function(_AnimeImageDto) _then) = __$AnimeImageDtoCopyWithImpl;
@override @useResult
$Res call({
 String kind, String path,@JsonKey(name: 'thumb_url') String thumbUrl,@JsonKey(name: 'full_url') String fullUrl, String? lang, int? width, int? height,@JsonKey(name: 'vote_average') double? voteAverage,@JsonKey(name: 'vote_count') int? voteCount, bool selected
});




}
/// @nodoc
class __$AnimeImageDtoCopyWithImpl<$Res>
    implements _$AnimeImageDtoCopyWith<$Res> {
  __$AnimeImageDtoCopyWithImpl(this._self, this._then);

  final _AnimeImageDto _self;
  final $Res Function(_AnimeImageDto) _then;

/// Create a copy of AnimeImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? path = null,Object? thumbUrl = null,Object? fullUrl = null,Object? lang = freezed,Object? width = freezed,Object? height = freezed,Object? voteAverage = freezed,Object? voteCount = freezed,Object? selected = null,}) {
  return _then(_AnimeImageDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,thumbUrl: null == thumbUrl ? _self.thumbUrl : thumbUrl // ignore: cast_nullable_to_non_nullable
as String,fullUrl: null == fullUrl ? _self.fullUrl : fullUrl // ignore: cast_nullable_to_non_nullable
as String,lang: freezed == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,voteAverage: freezed == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as double?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AnimeImagesDto {

@JsonKey(name: 'anime_id') String get animeId; List<AnimeImageDto> get images;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'banner_image_url') String? get bannerImageUrl;@JsonKey(name: 'logo_image_url') String? get logoImageUrl;@JsonKey(name: 'default_cover_image_url') String? get defaultCoverImageUrl;@JsonKey(name: 'default_banner_image_url') String? get defaultBannerImageUrl;@JsonKey(name: 'default_logo_image_url') String? get defaultLogoImageUrl;
/// Create a copy of AnimeImagesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeImagesDtoCopyWith<AnimeImagesDto> get copyWith => _$AnimeImagesDtoCopyWithImpl<AnimeImagesDto>(this as AnimeImagesDto, _$identity);

  /// Serializes this AnimeImagesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeImagesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeImagesDto&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&const DeepCollectionEquality().equals(other.images, _this.images)&&(identical(other.coverImageUrl, _this.coverImageUrl) || other.coverImageUrl == _this.coverImageUrl)&&(identical(other.bannerImageUrl, _this.bannerImageUrl) || other.bannerImageUrl == _this.bannerImageUrl)&&(identical(other.logoImageUrl, _this.logoImageUrl) || other.logoImageUrl == _this.logoImageUrl)&&(identical(other.defaultCoverImageUrl, _this.defaultCoverImageUrl) || other.defaultCoverImageUrl == _this.defaultCoverImageUrl)&&(identical(other.defaultBannerImageUrl, _this.defaultBannerImageUrl) || other.defaultBannerImageUrl == _this.defaultBannerImageUrl)&&(identical(other.defaultLogoImageUrl, _this.defaultLogoImageUrl) || other.defaultLogoImageUrl == _this.defaultLogoImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeImagesDto;
  return Object.hash(runtimeType,_this.animeId,const DeepCollectionEquality().hash(_this.images),_this.coverImageUrl,_this.bannerImageUrl,_this.logoImageUrl,_this.defaultCoverImageUrl,_this.defaultBannerImageUrl,_this.defaultLogoImageUrl);
}

@override
String toString() {
  final _this = this as AnimeImagesDto;
  return 'AnimeImagesDto(animeId: ${_this.animeId}, images: ${_this.images}, coverImageUrl: ${_this.coverImageUrl}, bannerImageUrl: ${_this.bannerImageUrl}, logoImageUrl: ${_this.logoImageUrl}, defaultCoverImageUrl: ${_this.defaultCoverImageUrl}, defaultBannerImageUrl: ${_this.defaultBannerImageUrl}, defaultLogoImageUrl: ${_this.defaultLogoImageUrl})';
}


}

/// @nodoc
abstract mixin class $AnimeImagesDtoCopyWith<$Res>  {
  factory $AnimeImagesDtoCopyWith(AnimeImagesDto value, $Res Function(AnimeImagesDto) _then) = _$AnimeImagesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, List<AnimeImageDto> images,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'default_cover_image_url') String? defaultCoverImageUrl,@JsonKey(name: 'default_banner_image_url') String? defaultBannerImageUrl,@JsonKey(name: 'default_logo_image_url') String? defaultLogoImageUrl
});




}
/// @nodoc
class _$AnimeImagesDtoCopyWithImpl<$Res>
    implements $AnimeImagesDtoCopyWith<$Res> {
  _$AnimeImagesDtoCopyWithImpl(this._self, this._then);

  final AnimeImagesDto _self;
  final $Res Function(AnimeImagesDto) _then;

/// Create a copy of AnimeImagesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animeId = null,Object? images = null,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? defaultCoverImageUrl = freezed,Object? defaultBannerImageUrl = freezed,Object? defaultLogoImageUrl = freezed,}) {
  return _then(AnimeImagesDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<AnimeImageDto>,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultCoverImageUrl: freezed == defaultCoverImageUrl ? _self.defaultCoverImageUrl : defaultCoverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultBannerImageUrl: freezed == defaultBannerImageUrl ? _self.defaultBannerImageUrl : defaultBannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultLogoImageUrl: freezed == defaultLogoImageUrl ? _self.defaultLogoImageUrl : defaultLogoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeImagesDto].
extension AnimeImagesDtoPatterns on AnimeImagesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeImagesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeImagesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeImagesDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeImagesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeImagesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeImagesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  List<AnimeImageDto> images, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'default_cover_image_url')  String? defaultCoverImageUrl, @JsonKey(name: 'default_banner_image_url')  String? defaultBannerImageUrl, @JsonKey(name: 'default_logo_image_url')  String? defaultLogoImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeImagesDto() when $default != null:
return $default(_that.animeId,_that.images,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.defaultCoverImageUrl,_that.defaultBannerImageUrl,_that.defaultLogoImageUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  List<AnimeImageDto> images, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'default_cover_image_url')  String? defaultCoverImageUrl, @JsonKey(name: 'default_banner_image_url')  String? defaultBannerImageUrl, @JsonKey(name: 'default_logo_image_url')  String? defaultLogoImageUrl)  $default,) {final _that = this;
switch (_that) {
case _AnimeImagesDto():
return $default(_that.animeId,_that.images,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.defaultCoverImageUrl,_that.defaultBannerImageUrl,_that.defaultLogoImageUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'anime_id')  String animeId,  List<AnimeImageDto> images, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl, @JsonKey(name: 'default_cover_image_url')  String? defaultCoverImageUrl, @JsonKey(name: 'default_banner_image_url')  String? defaultBannerImageUrl, @JsonKey(name: 'default_logo_image_url')  String? defaultLogoImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _AnimeImagesDto() when $default != null:
return $default(_that.animeId,_that.images,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl,_that.defaultCoverImageUrl,_that.defaultBannerImageUrl,_that.defaultLogoImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeImagesDto implements AnimeImagesDto {
  const _AnimeImagesDto({@JsonKey(name: 'anime_id') required this.animeId,  List<AnimeImageDto> images = const <AnimeImageDto>[], @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'banner_image_url') this.bannerImageUrl, @JsonKey(name: 'logo_image_url') this.logoImageUrl, @JsonKey(name: 'default_cover_image_url') this.defaultCoverImageUrl, @JsonKey(name: 'default_banner_image_url') this.defaultBannerImageUrl, @JsonKey(name: 'default_logo_image_url') this.defaultLogoImageUrl}): _images = images;
  factory _AnimeImagesDto.fromJson(Map<String, dynamic> json) => _$AnimeImagesDtoFromJson(json);

@override@JsonKey(name: 'anime_id') final  String animeId;
 final  List<AnimeImageDto> _images;
@override@JsonKey() List<AnimeImageDto> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'banner_image_url') final  String? bannerImageUrl;
@override@JsonKey(name: 'logo_image_url') final  String? logoImageUrl;
@override@JsonKey(name: 'default_cover_image_url') final  String? defaultCoverImageUrl;
@override@JsonKey(name: 'default_banner_image_url') final  String? defaultBannerImageUrl;
@override@JsonKey(name: 'default_logo_image_url') final  String? defaultLogoImageUrl;

/// Create a copy of AnimeImagesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeImagesDtoCopyWith<_AnimeImagesDto> get copyWith => __$AnimeImagesDtoCopyWithImpl<_AnimeImagesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeImagesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeImagesDto&&(identical(other.animeId, animeId) || other.animeId == animeId)&&const DeepCollectionEquality().equals(other.images, _images)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.bannerImageUrl, bannerImageUrl) || other.bannerImageUrl == bannerImageUrl)&&(identical(other.logoImageUrl, logoImageUrl) || other.logoImageUrl == logoImageUrl)&&(identical(other.defaultCoverImageUrl, defaultCoverImageUrl) || other.defaultCoverImageUrl == defaultCoverImageUrl)&&(identical(other.defaultBannerImageUrl, defaultBannerImageUrl) || other.defaultBannerImageUrl == defaultBannerImageUrl)&&(identical(other.defaultLogoImageUrl, defaultLogoImageUrl) || other.defaultLogoImageUrl == defaultLogoImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,animeId,const DeepCollectionEquality().hash(_images),coverImageUrl,bannerImageUrl,logoImageUrl,defaultCoverImageUrl,defaultBannerImageUrl,defaultLogoImageUrl);
}

@override
String toString() {
    return 'AnimeImagesDto(animeId: $animeId, images: $images, coverImageUrl: $coverImageUrl, bannerImageUrl: $bannerImageUrl, logoImageUrl: $logoImageUrl, defaultCoverImageUrl: $defaultCoverImageUrl, defaultBannerImageUrl: $defaultBannerImageUrl, defaultLogoImageUrl: $defaultLogoImageUrl)';
}


}

/// @nodoc
abstract mixin class _$AnimeImagesDtoCopyWith<$Res> implements $AnimeImagesDtoCopyWith<$Res> {
  factory _$AnimeImagesDtoCopyWith(_AnimeImagesDto value, $Res Function(_AnimeImagesDto) _then) = __$AnimeImagesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, List<AnimeImageDto> images,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl,@JsonKey(name: 'default_cover_image_url') String? defaultCoverImageUrl,@JsonKey(name: 'default_banner_image_url') String? defaultBannerImageUrl,@JsonKey(name: 'default_logo_image_url') String? defaultLogoImageUrl
});




}
/// @nodoc
class __$AnimeImagesDtoCopyWithImpl<$Res>
    implements _$AnimeImagesDtoCopyWith<$Res> {
  __$AnimeImagesDtoCopyWithImpl(this._self, this._then);

  final _AnimeImagesDto _self;
  final $Res Function(_AnimeImagesDto) _then;

/// Create a copy of AnimeImagesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animeId = null,Object? images = null,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,Object? defaultCoverImageUrl = freezed,Object? defaultBannerImageUrl = freezed,Object? defaultLogoImageUrl = freezed,}) {
  return _then(_AnimeImagesDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<AnimeImageDto>,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultCoverImageUrl: freezed == defaultCoverImageUrl ? _self.defaultCoverImageUrl : defaultCoverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultBannerImageUrl: freezed == defaultBannerImageUrl ? _self.defaultBannerImageUrl : defaultBannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultLogoImageUrl: freezed == defaultLogoImageUrl ? _self.defaultLogoImageUrl : defaultLogoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AnimeOverrideDto {

@JsonKey(name: 'anime_id') String get animeId; String? get title; String? get synopsis; String? get tagline; String? get kind; String? get status;@JsonKey(name: 'season_year') int? get seasonYear;@JsonKey(name: 'season_name') String? get seasonName;@JsonKey(name: 'start_date') DateTime? get startDate;@JsonKey(name: 'end_date') DateTime? get endDate;@JsonKey(name: 'number_of_episodes') int? get numberOfEpisodes;@JsonKey(name: 'episode_run_time') int? get episodeRunTime;@JsonKey(name: 'average_score') double? get averageScore; List<String>? get studios; List<String>? get genres;@JsonKey(name: 'color_hex') String? get colorHex;@JsonKey(name: 'cover_image_url') String? get coverImageUrl;@JsonKey(name: 'banner_image_url') String? get bannerImageUrl;@JsonKey(name: 'logo_image_url') String? get logoImageUrl;
/// Create a copy of AnimeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeOverrideDtoCopyWith<AnimeOverrideDto> get copyWith => _$AnimeOverrideDtoCopyWithImpl<AnimeOverrideDto>(this as AnimeOverrideDto, _$identity);

  /// Serializes this AnimeOverrideDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeOverrideDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeOverrideDto&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.synopsis, _this.synopsis) || other.synopsis == _this.synopsis)&&(identical(other.tagline, _this.tagline) || other.tagline == _this.tagline)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.seasonYear, _this.seasonYear) || other.seasonYear == _this.seasonYear)&&(identical(other.seasonName, _this.seasonName) || other.seasonName == _this.seasonName)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.numberOfEpisodes, _this.numberOfEpisodes) || other.numberOfEpisodes == _this.numberOfEpisodes)&&(identical(other.episodeRunTime, _this.episodeRunTime) || other.episodeRunTime == _this.episodeRunTime)&&(identical(other.averageScore, _this.averageScore) || other.averageScore == _this.averageScore)&&const DeepCollectionEquality().equals(other.studios, _this.studios)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.coverImageUrl, _this.coverImageUrl) || other.coverImageUrl == _this.coverImageUrl)&&(identical(other.bannerImageUrl, _this.bannerImageUrl) || other.bannerImageUrl == _this.bannerImageUrl)&&(identical(other.logoImageUrl, _this.logoImageUrl) || other.logoImageUrl == _this.logoImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeOverrideDto;
  return Object.hashAll([runtimeType,_this.animeId,_this.title,_this.synopsis,_this.tagline,_this.kind,_this.status,_this.seasonYear,_this.seasonName,_this.startDate,_this.endDate,_this.numberOfEpisodes,_this.episodeRunTime,_this.averageScore,const DeepCollectionEquality().hash(_this.studios),const DeepCollectionEquality().hash(_this.genres),_this.colorHex,_this.coverImageUrl,_this.bannerImageUrl,_this.logoImageUrl]);
}

@override
String toString() {
  final _this = this as AnimeOverrideDto;
  return 'AnimeOverrideDto(animeId: ${_this.animeId}, title: ${_this.title}, synopsis: ${_this.synopsis}, tagline: ${_this.tagline}, kind: ${_this.kind}, status: ${_this.status}, seasonYear: ${_this.seasonYear}, seasonName: ${_this.seasonName}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, numberOfEpisodes: ${_this.numberOfEpisodes}, episodeRunTime: ${_this.episodeRunTime}, averageScore: ${_this.averageScore}, studios: ${_this.studios}, genres: ${_this.genres}, colorHex: ${_this.colorHex}, coverImageUrl: ${_this.coverImageUrl}, bannerImageUrl: ${_this.bannerImageUrl}, logoImageUrl: ${_this.logoImageUrl})';
}


}

/// @nodoc
abstract mixin class $AnimeOverrideDtoCopyWith<$Res>  {
  factory $AnimeOverrideDtoCopyWith(AnimeOverrideDto value, $Res Function(AnimeOverrideDto) _then) = _$AnimeOverrideDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, String? title, String? synopsis, String? tagline, String? kind, String? status,@JsonKey(name: 'season_year') int? seasonYear,@JsonKey(name: 'season_name') String? seasonName,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'end_date') DateTime? endDate,@JsonKey(name: 'number_of_episodes') int? numberOfEpisodes,@JsonKey(name: 'episode_run_time') int? episodeRunTime,@JsonKey(name: 'average_score') double? averageScore, List<String>? studios, List<String>? genres,@JsonKey(name: 'color_hex') String? colorHex,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl
});




}
/// @nodoc
class _$AnimeOverrideDtoCopyWithImpl<$Res>
    implements $AnimeOverrideDtoCopyWith<$Res> {
  _$AnimeOverrideDtoCopyWithImpl(this._self, this._then);

  final AnimeOverrideDto _self;
  final $Res Function(AnimeOverrideDto) _then;

/// Create a copy of AnimeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animeId = null,Object? title = freezed,Object? synopsis = freezed,Object? tagline = freezed,Object? kind = freezed,Object? status = freezed,Object? seasonYear = freezed,Object? seasonName = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? numberOfEpisodes = freezed,Object? episodeRunTime = freezed,Object? averageScore = freezed,Object? studios = freezed,Object? genres = freezed,Object? colorHex = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,}) {
  return _then(AnimeOverrideDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,tagline: freezed == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,seasonYear: freezed == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int?,seasonName: freezed == seasonName ? _self.seasonName : seasonName // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,numberOfEpisodes: freezed == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int?,episodeRunTime: freezed == episodeRunTime ? _self.episodeRunTime : episodeRunTime // ignore: cast_nullable_to_non_nullable
as int?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,studios: freezed == studios ? _self.studios : studios // ignore: cast_nullable_to_non_nullable
as List<String>?,genres: freezed == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeOverrideDto].
extension AnimeOverrideDtoPatterns on AnimeOverrideDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeOverrideDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeOverrideDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeOverrideDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeOverrideDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeOverrideDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeOverrideDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  String? title,  String? synopsis,  String? tagline,  String? kind,  String? status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'season_name')  String? seasonName, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes, @JsonKey(name: 'episode_run_time')  int? episodeRunTime, @JsonKey(name: 'average_score')  double? averageScore,  List<String>? studios,  List<String>? genres, @JsonKey(name: 'color_hex')  String? colorHex, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeOverrideDto() when $default != null:
return $default(_that.animeId,_that.title,_that.synopsis,_that.tagline,_that.kind,_that.status,_that.seasonYear,_that.seasonName,_that.startDate,_that.endDate,_that.numberOfEpisodes,_that.episodeRunTime,_that.averageScore,_that.studios,_that.genres,_that.colorHex,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  String? title,  String? synopsis,  String? tagline,  String? kind,  String? status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'season_name')  String? seasonName, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes, @JsonKey(name: 'episode_run_time')  int? episodeRunTime, @JsonKey(name: 'average_score')  double? averageScore,  List<String>? studios,  List<String>? genres, @JsonKey(name: 'color_hex')  String? colorHex, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl)  $default,) {final _that = this;
switch (_that) {
case _AnimeOverrideDto():
return $default(_that.animeId,_that.title,_that.synopsis,_that.tagline,_that.kind,_that.status,_that.seasonYear,_that.seasonName,_that.startDate,_that.endDate,_that.numberOfEpisodes,_that.episodeRunTime,_that.averageScore,_that.studios,_that.genres,_that.colorHex,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'anime_id')  String animeId,  String? title,  String? synopsis,  String? tagline,  String? kind,  String? status, @JsonKey(name: 'season_year')  int? seasonYear, @JsonKey(name: 'season_name')  String? seasonName, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate, @JsonKey(name: 'number_of_episodes')  int? numberOfEpisodes, @JsonKey(name: 'episode_run_time')  int? episodeRunTime, @JsonKey(name: 'average_score')  double? averageScore,  List<String>? studios,  List<String>? genres, @JsonKey(name: 'color_hex')  String? colorHex, @JsonKey(name: 'cover_image_url')  String? coverImageUrl, @JsonKey(name: 'banner_image_url')  String? bannerImageUrl, @JsonKey(name: 'logo_image_url')  String? logoImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _AnimeOverrideDto() when $default != null:
return $default(_that.animeId,_that.title,_that.synopsis,_that.tagline,_that.kind,_that.status,_that.seasonYear,_that.seasonName,_that.startDate,_that.endDate,_that.numberOfEpisodes,_that.episodeRunTime,_that.averageScore,_that.studios,_that.genres,_that.colorHex,_that.coverImageUrl,_that.bannerImageUrl,_that.logoImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeOverrideDto implements AnimeOverrideDto {
  const _AnimeOverrideDto({@JsonKey(name: 'anime_id') required this.animeId, this.title, this.synopsis, this.tagline, this.kind, this.status, @JsonKey(name: 'season_year') this.seasonYear, @JsonKey(name: 'season_name') this.seasonName, @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'end_date') this.endDate, @JsonKey(name: 'number_of_episodes') this.numberOfEpisodes, @JsonKey(name: 'episode_run_time') this.episodeRunTime, @JsonKey(name: 'average_score') this.averageScore,  List<String>? studios,  List<String>? genres, @JsonKey(name: 'color_hex') this.colorHex, @JsonKey(name: 'cover_image_url') this.coverImageUrl, @JsonKey(name: 'banner_image_url') this.bannerImageUrl, @JsonKey(name: 'logo_image_url') this.logoImageUrl}): _studios = studios,_genres = genres;
  factory _AnimeOverrideDto.fromJson(Map<String, dynamic> json) => _$AnimeOverrideDtoFromJson(json);

@override@JsonKey(name: 'anime_id') final  String animeId;
@override final  String? title;
@override final  String? synopsis;
@override final  String? tagline;
@override final  String? kind;
@override final  String? status;
@override@JsonKey(name: 'season_year') final  int? seasonYear;
@override@JsonKey(name: 'season_name') final  String? seasonName;
@override@JsonKey(name: 'start_date') final  DateTime? startDate;
@override@JsonKey(name: 'end_date') final  DateTime? endDate;
@override@JsonKey(name: 'number_of_episodes') final  int? numberOfEpisodes;
@override@JsonKey(name: 'episode_run_time') final  int? episodeRunTime;
@override@JsonKey(name: 'average_score') final  double? averageScore;
 final  List<String>? _studios;
@override List<String>? get studios {
  final value = _studios;
  if (value == null) return null;
  if (_studios is EqualUnmodifiableListView) return _studios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _genres;
@override List<String>? get genres {
  final value = _genres;
  if (value == null) return null;
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'color_hex') final  String? colorHex;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override@JsonKey(name: 'banner_image_url') final  String? bannerImageUrl;
@override@JsonKey(name: 'logo_image_url') final  String? logoImageUrl;

/// Create a copy of AnimeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeOverrideDtoCopyWith<_AnimeOverrideDto> get copyWith => __$AnimeOverrideDtoCopyWithImpl<_AnimeOverrideDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeOverrideDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeOverrideDto&&(identical(other.animeId, animeId) || other.animeId == animeId)&&(identical(other.title, title) || other.title == title)&&(identical(other.synopsis, synopsis) || other.synopsis == synopsis)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.seasonYear, seasonYear) || other.seasonYear == seasonYear)&&(identical(other.seasonName, seasonName) || other.seasonName == seasonName)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.numberOfEpisodes, numberOfEpisodes) || other.numberOfEpisodes == numberOfEpisodes)&&(identical(other.episodeRunTime, episodeRunTime) || other.episodeRunTime == episodeRunTime)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore)&&const DeepCollectionEquality().equals(other.studios, _studios)&&const DeepCollectionEquality().equals(other.genres, _genres)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.bannerImageUrl, bannerImageUrl) || other.bannerImageUrl == bannerImageUrl)&&(identical(other.logoImageUrl, logoImageUrl) || other.logoImageUrl == logoImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,animeId,title,synopsis,tagline,kind,status,seasonYear,seasonName,startDate,endDate,numberOfEpisodes,episodeRunTime,averageScore,const DeepCollectionEquality().hash(_studios),const DeepCollectionEquality().hash(_genres),colorHex,coverImageUrl,bannerImageUrl,logoImageUrl]);
}

@override
String toString() {
    return 'AnimeOverrideDto(animeId: $animeId, title: $title, synopsis: $synopsis, tagline: $tagline, kind: $kind, status: $status, seasonYear: $seasonYear, seasonName: $seasonName, startDate: $startDate, endDate: $endDate, numberOfEpisodes: $numberOfEpisodes, episodeRunTime: $episodeRunTime, averageScore: $averageScore, studios: $studios, genres: $genres, colorHex: $colorHex, coverImageUrl: $coverImageUrl, bannerImageUrl: $bannerImageUrl, logoImageUrl: $logoImageUrl)';
}


}

/// @nodoc
abstract mixin class _$AnimeOverrideDtoCopyWith<$Res> implements $AnimeOverrideDtoCopyWith<$Res> {
  factory _$AnimeOverrideDtoCopyWith(_AnimeOverrideDto value, $Res Function(_AnimeOverrideDto) _then) = __$AnimeOverrideDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, String? title, String? synopsis, String? tagline, String? kind, String? status,@JsonKey(name: 'season_year') int? seasonYear,@JsonKey(name: 'season_name') String? seasonName,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'end_date') DateTime? endDate,@JsonKey(name: 'number_of_episodes') int? numberOfEpisodes,@JsonKey(name: 'episode_run_time') int? episodeRunTime,@JsonKey(name: 'average_score') double? averageScore, List<String>? studios, List<String>? genres,@JsonKey(name: 'color_hex') String? colorHex,@JsonKey(name: 'cover_image_url') String? coverImageUrl,@JsonKey(name: 'banner_image_url') String? bannerImageUrl,@JsonKey(name: 'logo_image_url') String? logoImageUrl
});




}
/// @nodoc
class __$AnimeOverrideDtoCopyWithImpl<$Res>
    implements _$AnimeOverrideDtoCopyWith<$Res> {
  __$AnimeOverrideDtoCopyWithImpl(this._self, this._then);

  final _AnimeOverrideDto _self;
  final $Res Function(_AnimeOverrideDto) _then;

/// Create a copy of AnimeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animeId = null,Object? title = freezed,Object? synopsis = freezed,Object? tagline = freezed,Object? kind = freezed,Object? status = freezed,Object? seasonYear = freezed,Object? seasonName = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? numberOfEpisodes = freezed,Object? episodeRunTime = freezed,Object? averageScore = freezed,Object? studios = freezed,Object? genres = freezed,Object? colorHex = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? logoImageUrl = freezed,}) {
  return _then(_AnimeOverrideDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,tagline: freezed == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,seasonYear: freezed == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int?,seasonName: freezed == seasonName ? _self.seasonName : seasonName // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,numberOfEpisodes: freezed == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int?,episodeRunTime: freezed == episodeRunTime ? _self.episodeRunTime : episodeRunTime // ignore: cast_nullable_to_non_nullable
as int?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,studios: freezed == studios ? _self._studios : studios // ignore: cast_nullable_to_non_nullable
as List<String>?,genres: freezed == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>?,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,logoImageUrl: freezed == logoImageUrl ? _self.logoImageUrl : logoImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EpisodeImagesDto {

@JsonKey(name: 'episode_id') String get episodeId; List<AnimeImageDto> get images;@JsonKey(name: 'still_image_url') String? get stillImageUrl;@JsonKey(name: 'default_still_image_url') String? get defaultStillImageUrl;
/// Create a copy of EpisodeImagesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeImagesDtoCopyWith<EpisodeImagesDto> get copyWith => _$EpisodeImagesDtoCopyWithImpl<EpisodeImagesDto>(this as EpisodeImagesDto, _$identity);

  /// Serializes this EpisodeImagesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeImagesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeImagesDto&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&const DeepCollectionEquality().equals(other.images, _this.images)&&(identical(other.stillImageUrl, _this.stillImageUrl) || other.stillImageUrl == _this.stillImageUrl)&&(identical(other.defaultStillImageUrl, _this.defaultStillImageUrl) || other.defaultStillImageUrl == _this.defaultStillImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeImagesDto;
  return Object.hash(runtimeType,_this.episodeId,const DeepCollectionEquality().hash(_this.images),_this.stillImageUrl,_this.defaultStillImageUrl);
}

@override
String toString() {
  final _this = this as EpisodeImagesDto;
  return 'EpisodeImagesDto(episodeId: ${_this.episodeId}, images: ${_this.images}, stillImageUrl: ${_this.stillImageUrl}, defaultStillImageUrl: ${_this.defaultStillImageUrl})';
}


}

/// @nodoc
abstract mixin class $EpisodeImagesDtoCopyWith<$Res>  {
  factory $EpisodeImagesDtoCopyWith(EpisodeImagesDto value, $Res Function(EpisodeImagesDto) _then) = _$EpisodeImagesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId, List<AnimeImageDto> images,@JsonKey(name: 'still_image_url') String? stillImageUrl,@JsonKey(name: 'default_still_image_url') String? defaultStillImageUrl
});




}
/// @nodoc
class _$EpisodeImagesDtoCopyWithImpl<$Res>
    implements $EpisodeImagesDtoCopyWith<$Res> {
  _$EpisodeImagesDtoCopyWithImpl(this._self, this._then);

  final EpisodeImagesDto _self;
  final $Res Function(EpisodeImagesDto) _then;

/// Create a copy of EpisodeImagesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeId = null,Object? images = null,Object? stillImageUrl = freezed,Object? defaultStillImageUrl = freezed,}) {
  return _then(EpisodeImagesDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<AnimeImageDto>,stillImageUrl: freezed == stillImageUrl ? _self.stillImageUrl : stillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultStillImageUrl: freezed == defaultStillImageUrl ? _self.defaultStillImageUrl : defaultStillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeImagesDto].
extension EpisodeImagesDtoPatterns on EpisodeImagesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeImagesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeImagesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeImagesDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeImagesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeImagesDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeImagesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId,  List<AnimeImageDto> images, @JsonKey(name: 'still_image_url')  String? stillImageUrl, @JsonKey(name: 'default_still_image_url')  String? defaultStillImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeImagesDto() when $default != null:
return $default(_that.episodeId,_that.images,_that.stillImageUrl,_that.defaultStillImageUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId,  List<AnimeImageDto> images, @JsonKey(name: 'still_image_url')  String? stillImageUrl, @JsonKey(name: 'default_still_image_url')  String? defaultStillImageUrl)  $default,) {final _that = this;
switch (_that) {
case _EpisodeImagesDto():
return $default(_that.episodeId,_that.images,_that.stillImageUrl,_that.defaultStillImageUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episode_id')  String episodeId,  List<AnimeImageDto> images, @JsonKey(name: 'still_image_url')  String? stillImageUrl, @JsonKey(name: 'default_still_image_url')  String? defaultStillImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeImagesDto() when $default != null:
return $default(_that.episodeId,_that.images,_that.stillImageUrl,_that.defaultStillImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeImagesDto implements EpisodeImagesDto {
  const _EpisodeImagesDto({@JsonKey(name: 'episode_id') required this.episodeId,  List<AnimeImageDto> images = const <AnimeImageDto>[], @JsonKey(name: 'still_image_url') this.stillImageUrl, @JsonKey(name: 'default_still_image_url') this.defaultStillImageUrl}): _images = images;
  factory _EpisodeImagesDto.fromJson(Map<String, dynamic> json) => _$EpisodeImagesDtoFromJson(json);

@override@JsonKey(name: 'episode_id') final  String episodeId;
 final  List<AnimeImageDto> _images;
@override@JsonKey() List<AnimeImageDto> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override@JsonKey(name: 'still_image_url') final  String? stillImageUrl;
@override@JsonKey(name: 'default_still_image_url') final  String? defaultStillImageUrl;

/// Create a copy of EpisodeImagesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeImagesDtoCopyWith<_EpisodeImagesDto> get copyWith => __$EpisodeImagesDtoCopyWithImpl<_EpisodeImagesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeImagesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeImagesDto&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&const DeepCollectionEquality().equals(other.images, _images)&&(identical(other.stillImageUrl, stillImageUrl) || other.stillImageUrl == stillImageUrl)&&(identical(other.defaultStillImageUrl, defaultStillImageUrl) || other.defaultStillImageUrl == defaultStillImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,episodeId,const DeepCollectionEquality().hash(_images),stillImageUrl,defaultStillImageUrl);
}

@override
String toString() {
    return 'EpisodeImagesDto(episodeId: $episodeId, images: $images, stillImageUrl: $stillImageUrl, defaultStillImageUrl: $defaultStillImageUrl)';
}


}

/// @nodoc
abstract mixin class _$EpisodeImagesDtoCopyWith<$Res> implements $EpisodeImagesDtoCopyWith<$Res> {
  factory _$EpisodeImagesDtoCopyWith(_EpisodeImagesDto value, $Res Function(_EpisodeImagesDto) _then) = __$EpisodeImagesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId, List<AnimeImageDto> images,@JsonKey(name: 'still_image_url') String? stillImageUrl,@JsonKey(name: 'default_still_image_url') String? defaultStillImageUrl
});




}
/// @nodoc
class __$EpisodeImagesDtoCopyWithImpl<$Res>
    implements _$EpisodeImagesDtoCopyWith<$Res> {
  __$EpisodeImagesDtoCopyWithImpl(this._self, this._then);

  final _EpisodeImagesDto _self;
  final $Res Function(_EpisodeImagesDto) _then;

/// Create a copy of EpisodeImagesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeId = null,Object? images = null,Object? stillImageUrl = freezed,Object? defaultStillImageUrl = freezed,}) {
  return _then(_EpisodeImagesDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<AnimeImageDto>,stillImageUrl: freezed == stillImageUrl ? _self.stillImageUrl : stillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,defaultStillImageUrl: freezed == defaultStillImageUrl ? _self.defaultStillImageUrl : defaultStillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EpisodeOverrideDto {

@JsonKey(name: 'episode_id') String get episodeId; String? get title; String? get synopsis;@JsonKey(name: 'air_date') DateTime? get airDate;@JsonKey(name: 'duration_minutes') int? get durationMinutes;@JsonKey(name: 'still_image_url') String? get stillImageUrl;
/// Create a copy of EpisodeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeOverrideDtoCopyWith<EpisodeOverrideDto> get copyWith => _$EpisodeOverrideDtoCopyWithImpl<EpisodeOverrideDto>(this as EpisodeOverrideDto, _$identity);

  /// Serializes this EpisodeOverrideDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeOverrideDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeOverrideDto&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.synopsis, _this.synopsis) || other.synopsis == _this.synopsis)&&(identical(other.airDate, _this.airDate) || other.airDate == _this.airDate)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.stillImageUrl, _this.stillImageUrl) || other.stillImageUrl == _this.stillImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeOverrideDto;
  return Object.hash(runtimeType,_this.episodeId,_this.title,_this.synopsis,_this.airDate,_this.durationMinutes,_this.stillImageUrl);
}

@override
String toString() {
  final _this = this as EpisodeOverrideDto;
  return 'EpisodeOverrideDto(episodeId: ${_this.episodeId}, title: ${_this.title}, synopsis: ${_this.synopsis}, airDate: ${_this.airDate}, durationMinutes: ${_this.durationMinutes}, stillImageUrl: ${_this.stillImageUrl})';
}


}

/// @nodoc
abstract mixin class $EpisodeOverrideDtoCopyWith<$Res>  {
  factory $EpisodeOverrideDtoCopyWith(EpisodeOverrideDto value, $Res Function(EpisodeOverrideDto) _then) = _$EpisodeOverrideDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId, String? title, String? synopsis,@JsonKey(name: 'air_date') DateTime? airDate,@JsonKey(name: 'duration_minutes') int? durationMinutes,@JsonKey(name: 'still_image_url') String? stillImageUrl
});




}
/// @nodoc
class _$EpisodeOverrideDtoCopyWithImpl<$Res>
    implements $EpisodeOverrideDtoCopyWith<$Res> {
  _$EpisodeOverrideDtoCopyWithImpl(this._self, this._then);

  final EpisodeOverrideDto _self;
  final $Res Function(EpisodeOverrideDto) _then;

/// Create a copy of EpisodeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeId = null,Object? title = freezed,Object? synopsis = freezed,Object? airDate = freezed,Object? durationMinutes = freezed,Object? stillImageUrl = freezed,}) {
  return _then(EpisodeOverrideDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,stillImageUrl: freezed == stillImageUrl ? _self.stillImageUrl : stillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeOverrideDto].
extension EpisodeOverrideDtoPatterns on EpisodeOverrideDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeOverrideDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeOverrideDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeOverrideDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeOverrideDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeOverrideDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeOverrideDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId,  String? title,  String? synopsis, @JsonKey(name: 'air_date')  DateTime? airDate, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'still_image_url')  String? stillImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeOverrideDto() when $default != null:
return $default(_that.episodeId,_that.title,_that.synopsis,_that.airDate,_that.durationMinutes,_that.stillImageUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId,  String? title,  String? synopsis, @JsonKey(name: 'air_date')  DateTime? airDate, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'still_image_url')  String? stillImageUrl)  $default,) {final _that = this;
switch (_that) {
case _EpisodeOverrideDto():
return $default(_that.episodeId,_that.title,_that.synopsis,_that.airDate,_that.durationMinutes,_that.stillImageUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episode_id')  String episodeId,  String? title,  String? synopsis, @JsonKey(name: 'air_date')  DateTime? airDate, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'still_image_url')  String? stillImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeOverrideDto() when $default != null:
return $default(_that.episodeId,_that.title,_that.synopsis,_that.airDate,_that.durationMinutes,_that.stillImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeOverrideDto implements EpisodeOverrideDto {
  const _EpisodeOverrideDto({@JsonKey(name: 'episode_id') required this.episodeId, this.title, this.synopsis, @JsonKey(name: 'air_date') this.airDate, @JsonKey(name: 'duration_minutes') this.durationMinutes, @JsonKey(name: 'still_image_url') this.stillImageUrl});
  factory _EpisodeOverrideDto.fromJson(Map<String, dynamic> json) => _$EpisodeOverrideDtoFromJson(json);

@override@JsonKey(name: 'episode_id') final  String episodeId;
@override final  String? title;
@override final  String? synopsis;
@override@JsonKey(name: 'air_date') final  DateTime? airDate;
@override@JsonKey(name: 'duration_minutes') final  int? durationMinutes;
@override@JsonKey(name: 'still_image_url') final  String? stillImageUrl;

/// Create a copy of EpisodeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeOverrideDtoCopyWith<_EpisodeOverrideDto> get copyWith => __$EpisodeOverrideDtoCopyWithImpl<_EpisodeOverrideDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeOverrideDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeOverrideDto&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.title, title) || other.title == title)&&(identical(other.synopsis, synopsis) || other.synopsis == synopsis)&&(identical(other.airDate, airDate) || other.airDate == airDate)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.stillImageUrl, stillImageUrl) || other.stillImageUrl == stillImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,episodeId,title,synopsis,airDate,durationMinutes,stillImageUrl);
}

@override
String toString() {
    return 'EpisodeOverrideDto(episodeId: $episodeId, title: $title, synopsis: $synopsis, airDate: $airDate, durationMinutes: $durationMinutes, stillImageUrl: $stillImageUrl)';
}


}

/// @nodoc
abstract mixin class _$EpisodeOverrideDtoCopyWith<$Res> implements $EpisodeOverrideDtoCopyWith<$Res> {
  factory _$EpisodeOverrideDtoCopyWith(_EpisodeOverrideDto value, $Res Function(_EpisodeOverrideDto) _then) = __$EpisodeOverrideDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId, String? title, String? synopsis,@JsonKey(name: 'air_date') DateTime? airDate,@JsonKey(name: 'duration_minutes') int? durationMinutes,@JsonKey(name: 'still_image_url') String? stillImageUrl
});




}
/// @nodoc
class __$EpisodeOverrideDtoCopyWithImpl<$Res>
    implements _$EpisodeOverrideDtoCopyWith<$Res> {
  __$EpisodeOverrideDtoCopyWithImpl(this._self, this._then);

  final _EpisodeOverrideDto _self;
  final $Res Function(_EpisodeOverrideDto) _then;

/// Create a copy of EpisodeOverrideDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeId = null,Object? title = freezed,Object? synopsis = freezed,Object? airDate = freezed,Object? durationMinutes = freezed,Object? stillImageUrl = freezed,}) {
  return _then(_EpisodeOverrideDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,synopsis: freezed == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,stillImageUrl: freezed == stillImageUrl ? _self.stillImageUrl : stillImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AnimeWatchedDto {

@JsonKey(name: 'episodes_changed') int get episodesChanged;@JsonKey(name: 'episodes_total') int get episodesTotal;
/// Create a copy of AnimeWatchedDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeWatchedDtoCopyWith<AnimeWatchedDto> get copyWith => _$AnimeWatchedDtoCopyWithImpl<AnimeWatchedDto>(this as AnimeWatchedDto, _$identity);

  /// Serializes this AnimeWatchedDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeWatchedDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeWatchedDto&&(identical(other.episodesChanged, _this.episodesChanged) || other.episodesChanged == _this.episodesChanged)&&(identical(other.episodesTotal, _this.episodesTotal) || other.episodesTotal == _this.episodesTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeWatchedDto;
  return Object.hash(runtimeType,_this.episodesChanged,_this.episodesTotal);
}

@override
String toString() {
  final _this = this as AnimeWatchedDto;
  return 'AnimeWatchedDto(episodesChanged: ${_this.episodesChanged}, episodesTotal: ${_this.episodesTotal})';
}


}

/// @nodoc
abstract mixin class $AnimeWatchedDtoCopyWith<$Res>  {
  factory $AnimeWatchedDtoCopyWith(AnimeWatchedDto value, $Res Function(AnimeWatchedDto) _then) = _$AnimeWatchedDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episodes_changed') int episodesChanged,@JsonKey(name: 'episodes_total') int episodesTotal
});




}
/// @nodoc
class _$AnimeWatchedDtoCopyWithImpl<$Res>
    implements $AnimeWatchedDtoCopyWith<$Res> {
  _$AnimeWatchedDtoCopyWithImpl(this._self, this._then);

  final AnimeWatchedDto _self;
  final $Res Function(AnimeWatchedDto) _then;

/// Create a copy of AnimeWatchedDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodesChanged = null,Object? episodesTotal = null,}) {
  return _then(AnimeWatchedDto(
episodesChanged: null == episodesChanged ? _self.episodesChanged : episodesChanged // ignore: cast_nullable_to_non_nullable
as int,episodesTotal: null == episodesTotal ? _self.episodesTotal : episodesTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeWatchedDto].
extension AnimeWatchedDtoPatterns on AnimeWatchedDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeWatchedDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeWatchedDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeWatchedDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeWatchedDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeWatchedDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeWatchedDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episodes_changed')  int episodesChanged, @JsonKey(name: 'episodes_total')  int episodesTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeWatchedDto() when $default != null:
return $default(_that.episodesChanged,_that.episodesTotal);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episodes_changed')  int episodesChanged, @JsonKey(name: 'episodes_total')  int episodesTotal)  $default,) {final _that = this;
switch (_that) {
case _AnimeWatchedDto():
return $default(_that.episodesChanged,_that.episodesTotal);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episodes_changed')  int episodesChanged, @JsonKey(name: 'episodes_total')  int episodesTotal)?  $default,) {final _that = this;
switch (_that) {
case _AnimeWatchedDto() when $default != null:
return $default(_that.episodesChanged,_that.episodesTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeWatchedDto implements AnimeWatchedDto {
  const _AnimeWatchedDto({@JsonKey(name: 'episodes_changed') required this.episodesChanged, @JsonKey(name: 'episodes_total') required this.episodesTotal});
  factory _AnimeWatchedDto.fromJson(Map<String, dynamic> json) => _$AnimeWatchedDtoFromJson(json);

@override@JsonKey(name: 'episodes_changed') final  int episodesChanged;
@override@JsonKey(name: 'episodes_total') final  int episodesTotal;

/// Create a copy of AnimeWatchedDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeWatchedDtoCopyWith<_AnimeWatchedDto> get copyWith => __$AnimeWatchedDtoCopyWithImpl<_AnimeWatchedDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeWatchedDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeWatchedDto&&(identical(other.episodesChanged, episodesChanged) || other.episodesChanged == episodesChanged)&&(identical(other.episodesTotal, episodesTotal) || other.episodesTotal == episodesTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,episodesChanged,episodesTotal);
}

@override
String toString() {
    return 'AnimeWatchedDto(episodesChanged: $episodesChanged, episodesTotal: $episodesTotal)';
}


}

/// @nodoc
abstract mixin class _$AnimeWatchedDtoCopyWith<$Res> implements $AnimeWatchedDtoCopyWith<$Res> {
  factory _$AnimeWatchedDtoCopyWith(_AnimeWatchedDto value, $Res Function(_AnimeWatchedDto) _then) = __$AnimeWatchedDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episodes_changed') int episodesChanged,@JsonKey(name: 'episodes_total') int episodesTotal
});




}
/// @nodoc
class __$AnimeWatchedDtoCopyWithImpl<$Res>
    implements _$AnimeWatchedDtoCopyWith<$Res> {
  __$AnimeWatchedDtoCopyWithImpl(this._self, this._then);

  final _AnimeWatchedDto _self;
  final $Res Function(_AnimeWatchedDto) _then;

/// Create a copy of AnimeWatchedDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodesChanged = null,Object? episodesTotal = null,}) {
  return _then(_AnimeWatchedDto(
episodesChanged: null == episodesChanged ? _self.episodesChanged : episodesChanged // ignore: cast_nullable_to_non_nullable
as int,episodesTotal: null == episodesTotal ? _self.episodesTotal : episodesTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
