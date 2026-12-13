// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnimeStateInDto {

@JsonKey(name: 'anime_id') String get animeId; String get status;@JsonKey(name: 'total_watch_time_seconds') int get totalWatchTimeSeconds;@JsonKey(name: 'episodes_watched') int get episodesWatched; int? get score;@JsonKey(name: 'is_favorite') bool get isFavorite; String? get notes;@JsonKey(name: 'started_at') DateTime? get startedAt;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'is_deleted') bool get isDeleted;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of AnimeStateInDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeStateInDtoCopyWith<AnimeStateInDto> get copyWith => _$AnimeStateInDtoCopyWithImpl<AnimeStateInDto>(this as AnimeStateInDto, _$identity);

  /// Serializes this AnimeStateInDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeStateInDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeStateInDto&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.totalWatchTimeSeconds, _this.totalWatchTimeSeconds) || other.totalWatchTimeSeconds == _this.totalWatchTimeSeconds)&&(identical(other.episodesWatched, _this.episodesWatched) || other.episodesWatched == _this.episodesWatched)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeStateInDto;
  return Object.hash(runtimeType,_this.animeId,_this.status,_this.totalWatchTimeSeconds,_this.episodesWatched,_this.score,_this.isFavorite,_this.notes,_this.startedAt,_this.completedAt,_this.isDeleted,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AnimeStateInDto;
  return 'AnimeStateInDto(animeId: ${_this.animeId}, status: ${_this.status}, totalWatchTimeSeconds: ${_this.totalWatchTimeSeconds}, episodesWatched: ${_this.episodesWatched}, score: ${_this.score}, isFavorite: ${_this.isFavorite}, notes: ${_this.notes}, startedAt: ${_this.startedAt}, completedAt: ${_this.completedAt}, isDeleted: ${_this.isDeleted}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AnimeStateInDtoCopyWith<$Res>  {
  factory $AnimeStateInDtoCopyWith(AnimeStateInDto value, $Res Function(AnimeStateInDto) _then) = _$AnimeStateInDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, String status,@JsonKey(name: 'total_watch_time_seconds') int totalWatchTimeSeconds,@JsonKey(name: 'episodes_watched') int episodesWatched, int? score,@JsonKey(name: 'is_favorite') bool isFavorite, String? notes,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$AnimeStateInDtoCopyWithImpl<$Res>
    implements $AnimeStateInDtoCopyWith<$Res> {
  _$AnimeStateInDtoCopyWithImpl(this._self, this._then);

  final AnimeStateInDto _self;
  final $Res Function(AnimeStateInDto) _then;

/// Create a copy of AnimeStateInDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animeId = null,Object? status = null,Object? totalWatchTimeSeconds = null,Object? episodesWatched = null,Object? score = freezed,Object? isFavorite = null,Object? notes = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? isDeleted = null,Object? updatedAt = null,}) {
  return _then(AnimeStateInDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalWatchTimeSeconds: null == totalWatchTimeSeconds ? _self.totalWatchTimeSeconds : totalWatchTimeSeconds // ignore: cast_nullable_to_non_nullable
as int,episodesWatched: null == episodesWatched ? _self.episodesWatched : episodesWatched // ignore: cast_nullable_to_non_nullable
as int,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeStateInDto].
extension AnimeStateInDtoPatterns on AnimeStateInDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeStateInDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeStateInDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeStateInDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeStateInDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeStateInDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeStateInDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  String status, @JsonKey(name: 'total_watch_time_seconds')  int totalWatchTimeSeconds, @JsonKey(name: 'episodes_watched')  int episodesWatched,  int? score, @JsonKey(name: 'is_favorite')  bool isFavorite,  String? notes, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeStateInDto() when $default != null:
return $default(_that.animeId,_that.status,_that.totalWatchTimeSeconds,_that.episodesWatched,_that.score,_that.isFavorite,_that.notes,_that.startedAt,_that.completedAt,_that.isDeleted,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  String status, @JsonKey(name: 'total_watch_time_seconds')  int totalWatchTimeSeconds, @JsonKey(name: 'episodes_watched')  int episodesWatched,  int? score, @JsonKey(name: 'is_favorite')  bool isFavorite,  String? notes, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AnimeStateInDto():
return $default(_that.animeId,_that.status,_that.totalWatchTimeSeconds,_that.episodesWatched,_that.score,_that.isFavorite,_that.notes,_that.startedAt,_that.completedAt,_that.isDeleted,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'anime_id')  String animeId,  String status, @JsonKey(name: 'total_watch_time_seconds')  int totalWatchTimeSeconds, @JsonKey(name: 'episodes_watched')  int episodesWatched,  int? score, @JsonKey(name: 'is_favorite')  bool isFavorite,  String? notes, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AnimeStateInDto() when $default != null:
return $default(_that.animeId,_that.status,_that.totalWatchTimeSeconds,_that.episodesWatched,_that.score,_that.isFavorite,_that.notes,_that.startedAt,_that.completedAt,_that.isDeleted,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeStateInDto implements AnimeStateInDto {
  const _AnimeStateInDto({@JsonKey(name: 'anime_id') required this.animeId, required this.status, @JsonKey(name: 'total_watch_time_seconds') this.totalWatchTimeSeconds = 0, @JsonKey(name: 'episodes_watched') this.episodesWatched = 0, this.score, @JsonKey(name: 'is_favorite') this.isFavorite = false, this.notes, @JsonKey(name: 'started_at') this.startedAt, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'is_deleted') this.isDeleted = false, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _AnimeStateInDto.fromJson(Map<String, dynamic> json) => _$AnimeStateInDtoFromJson(json);

@override@JsonKey(name: 'anime_id') final  String animeId;
@override final  String status;
@override@JsonKey(name: 'total_watch_time_seconds') final  int totalWatchTimeSeconds;
@override@JsonKey(name: 'episodes_watched') final  int episodesWatched;
@override final  int? score;
@override@JsonKey(name: 'is_favorite') final  bool isFavorite;
@override final  String? notes;
@override@JsonKey(name: 'started_at') final  DateTime? startedAt;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'is_deleted') final  bool isDeleted;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of AnimeStateInDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeStateInDtoCopyWith<_AnimeStateInDto> get copyWith => __$AnimeStateInDtoCopyWithImpl<_AnimeStateInDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeStateInDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeStateInDto&&(identical(other.animeId, animeId) || other.animeId == animeId)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalWatchTimeSeconds, totalWatchTimeSeconds) || other.totalWatchTimeSeconds == totalWatchTimeSeconds)&&(identical(other.episodesWatched, episodesWatched) || other.episodesWatched == episodesWatched)&&(identical(other.score, score) || other.score == score)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,animeId,status,totalWatchTimeSeconds,episodesWatched,score,isFavorite,notes,startedAt,completedAt,isDeleted,updatedAt);
}

@override
String toString() {
    return 'AnimeStateInDto(animeId: $animeId, status: $status, totalWatchTimeSeconds: $totalWatchTimeSeconds, episodesWatched: $episodesWatched, score: $score, isFavorite: $isFavorite, notes: $notes, startedAt: $startedAt, completedAt: $completedAt, isDeleted: $isDeleted, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AnimeStateInDtoCopyWith<$Res> implements $AnimeStateInDtoCopyWith<$Res> {
  factory _$AnimeStateInDtoCopyWith(_AnimeStateInDto value, $Res Function(_AnimeStateInDto) _then) = __$AnimeStateInDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, String status,@JsonKey(name: 'total_watch_time_seconds') int totalWatchTimeSeconds,@JsonKey(name: 'episodes_watched') int episodesWatched, int? score,@JsonKey(name: 'is_favorite') bool isFavorite, String? notes,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$AnimeStateInDtoCopyWithImpl<$Res>
    implements _$AnimeStateInDtoCopyWith<$Res> {
  __$AnimeStateInDtoCopyWithImpl(this._self, this._then);

  final _AnimeStateInDto _self;
  final $Res Function(_AnimeStateInDto) _then;

/// Create a copy of AnimeStateInDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animeId = null,Object? status = null,Object? totalWatchTimeSeconds = null,Object? episodesWatched = null,Object? score = freezed,Object? isFavorite = null,Object? notes = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? isDeleted = null,Object? updatedAt = null,}) {
  return _then(_AnimeStateInDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalWatchTimeSeconds: null == totalWatchTimeSeconds ? _self.totalWatchTimeSeconds : totalWatchTimeSeconds // ignore: cast_nullable_to_non_nullable
as int,episodesWatched: null == episodesWatched ? _self.episodesWatched : episodesWatched // ignore: cast_nullable_to_non_nullable
as int,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$AnimeStateOutDto {

@JsonKey(name: 'anime_id') String get animeId; String get status;@JsonKey(name: 'total_watch_time_seconds') int get totalWatchTimeSeconds;@JsonKey(name: 'episodes_watched') int get episodesWatched; int? get score;@JsonKey(name: 'is_favorite') bool get isFavorite; String? get notes;@JsonKey(name: 'started_at') DateTime? get startedAt;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'is_deleted') bool get isDeleted;@JsonKey(name: 'updated_at') DateTime get updatedAt; int get revision;
/// Create a copy of AnimeStateOutDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeStateOutDtoCopyWith<AnimeStateOutDto> get copyWith => _$AnimeStateOutDtoCopyWithImpl<AnimeStateOutDto>(this as AnimeStateOutDto, _$identity);

  /// Serializes this AnimeStateOutDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnimeStateOutDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeStateOutDto&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.totalWatchTimeSeconds, _this.totalWatchTimeSeconds) || other.totalWatchTimeSeconds == _this.totalWatchTimeSeconds)&&(identical(other.episodesWatched, _this.episodesWatched) || other.episodesWatched == _this.episodesWatched)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.revision, _this.revision) || other.revision == _this.revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnimeStateOutDto;
  return Object.hash(runtimeType,_this.animeId,_this.status,_this.totalWatchTimeSeconds,_this.episodesWatched,_this.score,_this.isFavorite,_this.notes,_this.startedAt,_this.completedAt,_this.isDeleted,_this.updatedAt,_this.revision);
}

@override
String toString() {
  final _this = this as AnimeStateOutDto;
  return 'AnimeStateOutDto(animeId: ${_this.animeId}, status: ${_this.status}, totalWatchTimeSeconds: ${_this.totalWatchTimeSeconds}, episodesWatched: ${_this.episodesWatched}, score: ${_this.score}, isFavorite: ${_this.isFavorite}, notes: ${_this.notes}, startedAt: ${_this.startedAt}, completedAt: ${_this.completedAt}, isDeleted: ${_this.isDeleted}, updatedAt: ${_this.updatedAt}, revision: ${_this.revision})';
}


}

/// @nodoc
abstract mixin class $AnimeStateOutDtoCopyWith<$Res>  {
  factory $AnimeStateOutDtoCopyWith(AnimeStateOutDto value, $Res Function(AnimeStateOutDto) _then) = _$AnimeStateOutDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, String status,@JsonKey(name: 'total_watch_time_seconds') int totalWatchTimeSeconds,@JsonKey(name: 'episodes_watched') int episodesWatched, int? score,@JsonKey(name: 'is_favorite') bool isFavorite, String? notes,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt, int revision
});




}
/// @nodoc
class _$AnimeStateOutDtoCopyWithImpl<$Res>
    implements $AnimeStateOutDtoCopyWith<$Res> {
  _$AnimeStateOutDtoCopyWithImpl(this._self, this._then);

  final AnimeStateOutDto _self;
  final $Res Function(AnimeStateOutDto) _then;

/// Create a copy of AnimeStateOutDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animeId = null,Object? status = null,Object? totalWatchTimeSeconds = null,Object? episodesWatched = null,Object? score = freezed,Object? isFavorite = null,Object? notes = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? isDeleted = null,Object? updatedAt = null,Object? revision = null,}) {
  return _then(AnimeStateOutDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalWatchTimeSeconds: null == totalWatchTimeSeconds ? _self.totalWatchTimeSeconds : totalWatchTimeSeconds // ignore: cast_nullable_to_non_nullable
as int,episodesWatched: null == episodesWatched ? _self.episodesWatched : episodesWatched // ignore: cast_nullable_to_non_nullable
as int,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeStateOutDto].
extension AnimeStateOutDtoPatterns on AnimeStateOutDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeStateOutDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeStateOutDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeStateOutDto value)  $default,){
final _that = this;
switch (_that) {
case _AnimeStateOutDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeStateOutDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeStateOutDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  String status, @JsonKey(name: 'total_watch_time_seconds')  int totalWatchTimeSeconds, @JsonKey(name: 'episodes_watched')  int episodesWatched,  int? score, @JsonKey(name: 'is_favorite')  bool isFavorite,  String? notes, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeStateOutDto() when $default != null:
return $default(_that.animeId,_that.status,_that.totalWatchTimeSeconds,_that.episodesWatched,_that.score,_that.isFavorite,_that.notes,_that.startedAt,_that.completedAt,_that.isDeleted,_that.updatedAt,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_id')  String animeId,  String status, @JsonKey(name: 'total_watch_time_seconds')  int totalWatchTimeSeconds, @JsonKey(name: 'episodes_watched')  int episodesWatched,  int? score, @JsonKey(name: 'is_favorite')  bool isFavorite,  String? notes, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt,  int revision)  $default,) {final _that = this;
switch (_that) {
case _AnimeStateOutDto():
return $default(_that.animeId,_that.status,_that.totalWatchTimeSeconds,_that.episodesWatched,_that.score,_that.isFavorite,_that.notes,_that.startedAt,_that.completedAt,_that.isDeleted,_that.updatedAt,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'anime_id')  String animeId,  String status, @JsonKey(name: 'total_watch_time_seconds')  int totalWatchTimeSeconds, @JsonKey(name: 'episodes_watched')  int episodesWatched,  int? score, @JsonKey(name: 'is_favorite')  bool isFavorite,  String? notes, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _AnimeStateOutDto() when $default != null:
return $default(_that.animeId,_that.status,_that.totalWatchTimeSeconds,_that.episodesWatched,_that.score,_that.isFavorite,_that.notes,_that.startedAt,_that.completedAt,_that.isDeleted,_that.updatedAt,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimeStateOutDto implements AnimeStateOutDto {
  const _AnimeStateOutDto({@JsonKey(name: 'anime_id') required this.animeId, required this.status, @JsonKey(name: 'total_watch_time_seconds') required this.totalWatchTimeSeconds, @JsonKey(name: 'episodes_watched') required this.episodesWatched, this.score, @JsonKey(name: 'is_favorite') required this.isFavorite, this.notes, @JsonKey(name: 'started_at') this.startedAt, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'is_deleted') required this.isDeleted, @JsonKey(name: 'updated_at') required this.updatedAt, required this.revision});
  factory _AnimeStateOutDto.fromJson(Map<String, dynamic> json) => _$AnimeStateOutDtoFromJson(json);

@override@JsonKey(name: 'anime_id') final  String animeId;
@override final  String status;
@override@JsonKey(name: 'total_watch_time_seconds') final  int totalWatchTimeSeconds;
@override@JsonKey(name: 'episodes_watched') final  int episodesWatched;
@override final  int? score;
@override@JsonKey(name: 'is_favorite') final  bool isFavorite;
@override final  String? notes;
@override@JsonKey(name: 'started_at') final  DateTime? startedAt;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'is_deleted') final  bool isDeleted;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override final  int revision;

/// Create a copy of AnimeStateOutDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeStateOutDtoCopyWith<_AnimeStateOutDto> get copyWith => __$AnimeStateOutDtoCopyWithImpl<_AnimeStateOutDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimeStateOutDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeStateOutDto&&(identical(other.animeId, animeId) || other.animeId == animeId)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalWatchTimeSeconds, totalWatchTimeSeconds) || other.totalWatchTimeSeconds == totalWatchTimeSeconds)&&(identical(other.episodesWatched, episodesWatched) || other.episodesWatched == episodesWatched)&&(identical(other.score, score) || other.score == score)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,animeId,status,totalWatchTimeSeconds,episodesWatched,score,isFavorite,notes,startedAt,completedAt,isDeleted,updatedAt,revision);
}

@override
String toString() {
    return 'AnimeStateOutDto(animeId: $animeId, status: $status, totalWatchTimeSeconds: $totalWatchTimeSeconds, episodesWatched: $episodesWatched, score: $score, isFavorite: $isFavorite, notes: $notes, startedAt: $startedAt, completedAt: $completedAt, isDeleted: $isDeleted, updatedAt: $updatedAt, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$AnimeStateOutDtoCopyWith<$Res> implements $AnimeStateOutDtoCopyWith<$Res> {
  factory _$AnimeStateOutDtoCopyWith(_AnimeStateOutDto value, $Res Function(_AnimeStateOutDto) _then) = __$AnimeStateOutDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'anime_id') String animeId, String status,@JsonKey(name: 'total_watch_time_seconds') int totalWatchTimeSeconds,@JsonKey(name: 'episodes_watched') int episodesWatched, int? score,@JsonKey(name: 'is_favorite') bool isFavorite, String? notes,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt, int revision
});




}
/// @nodoc
class __$AnimeStateOutDtoCopyWithImpl<$Res>
    implements _$AnimeStateOutDtoCopyWith<$Res> {
  __$AnimeStateOutDtoCopyWithImpl(this._self, this._then);

  final _AnimeStateOutDto _self;
  final $Res Function(_AnimeStateOutDto) _then;

/// Create a copy of AnimeStateOutDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animeId = null,Object? status = null,Object? totalWatchTimeSeconds = null,Object? episodesWatched = null,Object? score = freezed,Object? isFavorite = null,Object? notes = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? isDeleted = null,Object? updatedAt = null,Object? revision = null,}) {
  return _then(_AnimeStateOutDto(
animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalWatchTimeSeconds: null == totalWatchTimeSeconds ? _self.totalWatchTimeSeconds : totalWatchTimeSeconds // ignore: cast_nullable_to_non_nullable
as int,episodesWatched: null == episodesWatched ? _self.episodesWatched : episodesWatched // ignore: cast_nullable_to_non_nullable
as int,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EpisodeProgressInDto {

@JsonKey(name: 'episode_id') String get episodeId;@JsonKey(name: 'anime_id') String get animeId;@JsonKey(name: 'progress_seconds') int get progressSeconds;@JsonKey(name: 'duration_seconds') int? get durationSeconds;@JsonKey(name: 'is_completed') bool get isCompleted;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'preferred_release_id') String? get preferredReleaseId;@JsonKey(name: 'preferred_audio_lang') String? get preferredAudioLang;@JsonKey(name: 'preferred_sub_lang') String? get preferredSubLang;@JsonKey(name: 'is_deleted') bool get isDeleted;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of EpisodeProgressInDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeProgressInDtoCopyWith<EpisodeProgressInDto> get copyWith => _$EpisodeProgressInDtoCopyWithImpl<EpisodeProgressInDto>(this as EpisodeProgressInDto, _$identity);

  /// Serializes this EpisodeProgressInDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeProgressInDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeProgressInDto&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&(identical(other.progressSeconds, _this.progressSeconds) || other.progressSeconds == _this.progressSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.preferredReleaseId, _this.preferredReleaseId) || other.preferredReleaseId == _this.preferredReleaseId)&&(identical(other.preferredAudioLang, _this.preferredAudioLang) || other.preferredAudioLang == _this.preferredAudioLang)&&(identical(other.preferredSubLang, _this.preferredSubLang) || other.preferredSubLang == _this.preferredSubLang)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeProgressInDto;
  return Object.hash(runtimeType,_this.episodeId,_this.animeId,_this.progressSeconds,_this.durationSeconds,_this.isCompleted,_this.completedAt,_this.preferredReleaseId,_this.preferredAudioLang,_this.preferredSubLang,_this.isDeleted,_this.updatedAt);
}

@override
String toString() {
  final _this = this as EpisodeProgressInDto;
  return 'EpisodeProgressInDto(episodeId: ${_this.episodeId}, animeId: ${_this.animeId}, progressSeconds: ${_this.progressSeconds}, durationSeconds: ${_this.durationSeconds}, isCompleted: ${_this.isCompleted}, completedAt: ${_this.completedAt}, preferredReleaseId: ${_this.preferredReleaseId}, preferredAudioLang: ${_this.preferredAudioLang}, preferredSubLang: ${_this.preferredSubLang}, isDeleted: ${_this.isDeleted}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $EpisodeProgressInDtoCopyWith<$Res>  {
  factory $EpisodeProgressInDtoCopyWith(EpisodeProgressInDto value, $Res Function(EpisodeProgressInDto) _then) = _$EpisodeProgressInDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId,@JsonKey(name: 'anime_id') String animeId,@JsonKey(name: 'progress_seconds') int progressSeconds,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'is_completed') bool isCompleted,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'preferred_release_id') String? preferredReleaseId,@JsonKey(name: 'preferred_audio_lang') String? preferredAudioLang,@JsonKey(name: 'preferred_sub_lang') String? preferredSubLang,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$EpisodeProgressInDtoCopyWithImpl<$Res>
    implements $EpisodeProgressInDtoCopyWith<$Res> {
  _$EpisodeProgressInDtoCopyWithImpl(this._self, this._then);

  final EpisodeProgressInDto _self;
  final $Res Function(EpisodeProgressInDto) _then;

/// Create a copy of EpisodeProgressInDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeId = null,Object? animeId = null,Object? progressSeconds = null,Object? durationSeconds = freezed,Object? isCompleted = null,Object? completedAt = freezed,Object? preferredReleaseId = freezed,Object? preferredAudioLang = freezed,Object? preferredSubLang = freezed,Object? isDeleted = null,Object? updatedAt = null,}) {
  return _then(EpisodeProgressInDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,progressSeconds: null == progressSeconds ? _self.progressSeconds : progressSeconds // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,preferredReleaseId: freezed == preferredReleaseId ? _self.preferredReleaseId : preferredReleaseId // ignore: cast_nullable_to_non_nullable
as String?,preferredAudioLang: freezed == preferredAudioLang ? _self.preferredAudioLang : preferredAudioLang // ignore: cast_nullable_to_non_nullable
as String?,preferredSubLang: freezed == preferredSubLang ? _self.preferredSubLang : preferredSubLang // ignore: cast_nullable_to_non_nullable
as String?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeProgressInDto].
extension EpisodeProgressInDtoPatterns on EpisodeProgressInDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeProgressInDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeProgressInDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeProgressInDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeProgressInDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeProgressInDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeProgressInDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'progress_seconds')  int progressSeconds, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'is_completed')  bool isCompleted, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'preferred_release_id')  String? preferredReleaseId, @JsonKey(name: 'preferred_audio_lang')  String? preferredAudioLang, @JsonKey(name: 'preferred_sub_lang')  String? preferredSubLang, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeProgressInDto() when $default != null:
return $default(_that.episodeId,_that.animeId,_that.progressSeconds,_that.durationSeconds,_that.isCompleted,_that.completedAt,_that.preferredReleaseId,_that.preferredAudioLang,_that.preferredSubLang,_that.isDeleted,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'progress_seconds')  int progressSeconds, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'is_completed')  bool isCompleted, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'preferred_release_id')  String? preferredReleaseId, @JsonKey(name: 'preferred_audio_lang')  String? preferredAudioLang, @JsonKey(name: 'preferred_sub_lang')  String? preferredSubLang, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _EpisodeProgressInDto():
return $default(_that.episodeId,_that.animeId,_that.progressSeconds,_that.durationSeconds,_that.isCompleted,_that.completedAt,_that.preferredReleaseId,_that.preferredAudioLang,_that.preferredSubLang,_that.isDeleted,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'progress_seconds')  int progressSeconds, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'is_completed')  bool isCompleted, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'preferred_release_id')  String? preferredReleaseId, @JsonKey(name: 'preferred_audio_lang')  String? preferredAudioLang, @JsonKey(name: 'preferred_sub_lang')  String? preferredSubLang, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeProgressInDto() when $default != null:
return $default(_that.episodeId,_that.animeId,_that.progressSeconds,_that.durationSeconds,_that.isCompleted,_that.completedAt,_that.preferredReleaseId,_that.preferredAudioLang,_that.preferredSubLang,_that.isDeleted,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeProgressInDto implements EpisodeProgressInDto {
  const _EpisodeProgressInDto({@JsonKey(name: 'episode_id') required this.episodeId, @JsonKey(name: 'anime_id') required this.animeId, @JsonKey(name: 'progress_seconds') this.progressSeconds = 0, @JsonKey(name: 'duration_seconds') this.durationSeconds, @JsonKey(name: 'is_completed') this.isCompleted = false, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'preferred_release_id') this.preferredReleaseId, @JsonKey(name: 'preferred_audio_lang') this.preferredAudioLang, @JsonKey(name: 'preferred_sub_lang') this.preferredSubLang, @JsonKey(name: 'is_deleted') this.isDeleted = false, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _EpisodeProgressInDto.fromJson(Map<String, dynamic> json) => _$EpisodeProgressInDtoFromJson(json);

@override@JsonKey(name: 'episode_id') final  String episodeId;
@override@JsonKey(name: 'anime_id') final  String animeId;
@override@JsonKey(name: 'progress_seconds') final  int progressSeconds;
@override@JsonKey(name: 'duration_seconds') final  int? durationSeconds;
@override@JsonKey(name: 'is_completed') final  bool isCompleted;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'preferred_release_id') final  String? preferredReleaseId;
@override@JsonKey(name: 'preferred_audio_lang') final  String? preferredAudioLang;
@override@JsonKey(name: 'preferred_sub_lang') final  String? preferredSubLang;
@override@JsonKey(name: 'is_deleted') final  bool isDeleted;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of EpisodeProgressInDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeProgressInDtoCopyWith<_EpisodeProgressInDto> get copyWith => __$EpisodeProgressInDtoCopyWithImpl<_EpisodeProgressInDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeProgressInDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeProgressInDto&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.animeId, animeId) || other.animeId == animeId)&&(identical(other.progressSeconds, progressSeconds) || other.progressSeconds == progressSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.preferredReleaseId, preferredReleaseId) || other.preferredReleaseId == preferredReleaseId)&&(identical(other.preferredAudioLang, preferredAudioLang) || other.preferredAudioLang == preferredAudioLang)&&(identical(other.preferredSubLang, preferredSubLang) || other.preferredSubLang == preferredSubLang)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,episodeId,animeId,progressSeconds,durationSeconds,isCompleted,completedAt,preferredReleaseId,preferredAudioLang,preferredSubLang,isDeleted,updatedAt);
}

@override
String toString() {
    return 'EpisodeProgressInDto(episodeId: $episodeId, animeId: $animeId, progressSeconds: $progressSeconds, durationSeconds: $durationSeconds, isCompleted: $isCompleted, completedAt: $completedAt, preferredReleaseId: $preferredReleaseId, preferredAudioLang: $preferredAudioLang, preferredSubLang: $preferredSubLang, isDeleted: $isDeleted, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$EpisodeProgressInDtoCopyWith<$Res> implements $EpisodeProgressInDtoCopyWith<$Res> {
  factory _$EpisodeProgressInDtoCopyWith(_EpisodeProgressInDto value, $Res Function(_EpisodeProgressInDto) _then) = __$EpisodeProgressInDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId,@JsonKey(name: 'anime_id') String animeId,@JsonKey(name: 'progress_seconds') int progressSeconds,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'is_completed') bool isCompleted,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'preferred_release_id') String? preferredReleaseId,@JsonKey(name: 'preferred_audio_lang') String? preferredAudioLang,@JsonKey(name: 'preferred_sub_lang') String? preferredSubLang,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$EpisodeProgressInDtoCopyWithImpl<$Res>
    implements _$EpisodeProgressInDtoCopyWith<$Res> {
  __$EpisodeProgressInDtoCopyWithImpl(this._self, this._then);

  final _EpisodeProgressInDto _self;
  final $Res Function(_EpisodeProgressInDto) _then;

/// Create a copy of EpisodeProgressInDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeId = null,Object? animeId = null,Object? progressSeconds = null,Object? durationSeconds = freezed,Object? isCompleted = null,Object? completedAt = freezed,Object? preferredReleaseId = freezed,Object? preferredAudioLang = freezed,Object? preferredSubLang = freezed,Object? isDeleted = null,Object? updatedAt = null,}) {
  return _then(_EpisodeProgressInDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,progressSeconds: null == progressSeconds ? _self.progressSeconds : progressSeconds // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,preferredReleaseId: freezed == preferredReleaseId ? _self.preferredReleaseId : preferredReleaseId // ignore: cast_nullable_to_non_nullable
as String?,preferredAudioLang: freezed == preferredAudioLang ? _self.preferredAudioLang : preferredAudioLang // ignore: cast_nullable_to_non_nullable
as String?,preferredSubLang: freezed == preferredSubLang ? _self.preferredSubLang : preferredSubLang // ignore: cast_nullable_to_non_nullable
as String?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$EpisodeProgressOutDto {

@JsonKey(name: 'episode_id') String get episodeId;@JsonKey(name: 'anime_id') String get animeId;@JsonKey(name: 'progress_seconds') int get progressSeconds;@JsonKey(name: 'duration_seconds') int? get durationSeconds;@JsonKey(name: 'is_completed') bool get isCompleted;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'preferred_release_id') String? get preferredReleaseId;@JsonKey(name: 'preferred_audio_lang') String? get preferredAudioLang;@JsonKey(name: 'preferred_sub_lang') String? get preferredSubLang;@JsonKey(name: 'is_deleted') bool get isDeleted;@JsonKey(name: 'updated_at') DateTime get updatedAt; int get revision;
/// Create a copy of EpisodeProgressOutDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeProgressOutDtoCopyWith<EpisodeProgressOutDto> get copyWith => _$EpisodeProgressOutDtoCopyWithImpl<EpisodeProgressOutDto>(this as EpisodeProgressOutDto, _$identity);

  /// Serializes this EpisodeProgressOutDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeProgressOutDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeProgressOutDto&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&(identical(other.progressSeconds, _this.progressSeconds) || other.progressSeconds == _this.progressSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.preferredReleaseId, _this.preferredReleaseId) || other.preferredReleaseId == _this.preferredReleaseId)&&(identical(other.preferredAudioLang, _this.preferredAudioLang) || other.preferredAudioLang == _this.preferredAudioLang)&&(identical(other.preferredSubLang, _this.preferredSubLang) || other.preferredSubLang == _this.preferredSubLang)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.revision, _this.revision) || other.revision == _this.revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeProgressOutDto;
  return Object.hash(runtimeType,_this.episodeId,_this.animeId,_this.progressSeconds,_this.durationSeconds,_this.isCompleted,_this.completedAt,_this.preferredReleaseId,_this.preferredAudioLang,_this.preferredSubLang,_this.isDeleted,_this.updatedAt,_this.revision);
}

@override
String toString() {
  final _this = this as EpisodeProgressOutDto;
  return 'EpisodeProgressOutDto(episodeId: ${_this.episodeId}, animeId: ${_this.animeId}, progressSeconds: ${_this.progressSeconds}, durationSeconds: ${_this.durationSeconds}, isCompleted: ${_this.isCompleted}, completedAt: ${_this.completedAt}, preferredReleaseId: ${_this.preferredReleaseId}, preferredAudioLang: ${_this.preferredAudioLang}, preferredSubLang: ${_this.preferredSubLang}, isDeleted: ${_this.isDeleted}, updatedAt: ${_this.updatedAt}, revision: ${_this.revision})';
}


}

/// @nodoc
abstract mixin class $EpisodeProgressOutDtoCopyWith<$Res>  {
  factory $EpisodeProgressOutDtoCopyWith(EpisodeProgressOutDto value, $Res Function(EpisodeProgressOutDto) _then) = _$EpisodeProgressOutDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId,@JsonKey(name: 'anime_id') String animeId,@JsonKey(name: 'progress_seconds') int progressSeconds,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'is_completed') bool isCompleted,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'preferred_release_id') String? preferredReleaseId,@JsonKey(name: 'preferred_audio_lang') String? preferredAudioLang,@JsonKey(name: 'preferred_sub_lang') String? preferredSubLang,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt, int revision
});




}
/// @nodoc
class _$EpisodeProgressOutDtoCopyWithImpl<$Res>
    implements $EpisodeProgressOutDtoCopyWith<$Res> {
  _$EpisodeProgressOutDtoCopyWithImpl(this._self, this._then);

  final EpisodeProgressOutDto _self;
  final $Res Function(EpisodeProgressOutDto) _then;

/// Create a copy of EpisodeProgressOutDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeId = null,Object? animeId = null,Object? progressSeconds = null,Object? durationSeconds = freezed,Object? isCompleted = null,Object? completedAt = freezed,Object? preferredReleaseId = freezed,Object? preferredAudioLang = freezed,Object? preferredSubLang = freezed,Object? isDeleted = null,Object? updatedAt = null,Object? revision = null,}) {
  return _then(EpisodeProgressOutDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,progressSeconds: null == progressSeconds ? _self.progressSeconds : progressSeconds // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,preferredReleaseId: freezed == preferredReleaseId ? _self.preferredReleaseId : preferredReleaseId // ignore: cast_nullable_to_non_nullable
as String?,preferredAudioLang: freezed == preferredAudioLang ? _self.preferredAudioLang : preferredAudioLang // ignore: cast_nullable_to_non_nullable
as String?,preferredSubLang: freezed == preferredSubLang ? _self.preferredSubLang : preferredSubLang // ignore: cast_nullable_to_non_nullable
as String?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeProgressOutDto].
extension EpisodeProgressOutDtoPatterns on EpisodeProgressOutDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeProgressOutDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeProgressOutDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeProgressOutDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeProgressOutDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeProgressOutDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeProgressOutDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'progress_seconds')  int progressSeconds, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'is_completed')  bool isCompleted, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'preferred_release_id')  String? preferredReleaseId, @JsonKey(name: 'preferred_audio_lang')  String? preferredAudioLang, @JsonKey(name: 'preferred_sub_lang')  String? preferredSubLang, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeProgressOutDto() when $default != null:
return $default(_that.episodeId,_that.animeId,_that.progressSeconds,_that.durationSeconds,_that.isCompleted,_that.completedAt,_that.preferredReleaseId,_that.preferredAudioLang,_that.preferredSubLang,_that.isDeleted,_that.updatedAt,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'progress_seconds')  int progressSeconds, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'is_completed')  bool isCompleted, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'preferred_release_id')  String? preferredReleaseId, @JsonKey(name: 'preferred_audio_lang')  String? preferredAudioLang, @JsonKey(name: 'preferred_sub_lang')  String? preferredSubLang, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt,  int revision)  $default,) {final _that = this;
switch (_that) {
case _EpisodeProgressOutDto():
return $default(_that.episodeId,_that.animeId,_that.progressSeconds,_that.durationSeconds,_that.isCompleted,_that.completedAt,_that.preferredReleaseId,_that.preferredAudioLang,_that.preferredSubLang,_that.isDeleted,_that.updatedAt,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episode_id')  String episodeId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'progress_seconds')  int progressSeconds, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'is_completed')  bool isCompleted, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'preferred_release_id')  String? preferredReleaseId, @JsonKey(name: 'preferred_audio_lang')  String? preferredAudioLang, @JsonKey(name: 'preferred_sub_lang')  String? preferredSubLang, @JsonKey(name: 'is_deleted')  bool isDeleted, @JsonKey(name: 'updated_at')  DateTime updatedAt,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeProgressOutDto() when $default != null:
return $default(_that.episodeId,_that.animeId,_that.progressSeconds,_that.durationSeconds,_that.isCompleted,_that.completedAt,_that.preferredReleaseId,_that.preferredAudioLang,_that.preferredSubLang,_that.isDeleted,_that.updatedAt,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeProgressOutDto implements EpisodeProgressOutDto {
  const _EpisodeProgressOutDto({@JsonKey(name: 'episode_id') required this.episodeId, @JsonKey(name: 'anime_id') required this.animeId, @JsonKey(name: 'progress_seconds') required this.progressSeconds, @JsonKey(name: 'duration_seconds') this.durationSeconds, @JsonKey(name: 'is_completed') required this.isCompleted, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'preferred_release_id') this.preferredReleaseId, @JsonKey(name: 'preferred_audio_lang') this.preferredAudioLang, @JsonKey(name: 'preferred_sub_lang') this.preferredSubLang, @JsonKey(name: 'is_deleted') required this.isDeleted, @JsonKey(name: 'updated_at') required this.updatedAt, required this.revision});
  factory _EpisodeProgressOutDto.fromJson(Map<String, dynamic> json) => _$EpisodeProgressOutDtoFromJson(json);

@override@JsonKey(name: 'episode_id') final  String episodeId;
@override@JsonKey(name: 'anime_id') final  String animeId;
@override@JsonKey(name: 'progress_seconds') final  int progressSeconds;
@override@JsonKey(name: 'duration_seconds') final  int? durationSeconds;
@override@JsonKey(name: 'is_completed') final  bool isCompleted;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'preferred_release_id') final  String? preferredReleaseId;
@override@JsonKey(name: 'preferred_audio_lang') final  String? preferredAudioLang;
@override@JsonKey(name: 'preferred_sub_lang') final  String? preferredSubLang;
@override@JsonKey(name: 'is_deleted') final  bool isDeleted;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override final  int revision;

/// Create a copy of EpisodeProgressOutDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeProgressOutDtoCopyWith<_EpisodeProgressOutDto> get copyWith => __$EpisodeProgressOutDtoCopyWithImpl<_EpisodeProgressOutDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeProgressOutDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeProgressOutDto&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.animeId, animeId) || other.animeId == animeId)&&(identical(other.progressSeconds, progressSeconds) || other.progressSeconds == progressSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.preferredReleaseId, preferredReleaseId) || other.preferredReleaseId == preferredReleaseId)&&(identical(other.preferredAudioLang, preferredAudioLang) || other.preferredAudioLang == preferredAudioLang)&&(identical(other.preferredSubLang, preferredSubLang) || other.preferredSubLang == preferredSubLang)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,episodeId,animeId,progressSeconds,durationSeconds,isCompleted,completedAt,preferredReleaseId,preferredAudioLang,preferredSubLang,isDeleted,updatedAt,revision);
}

@override
String toString() {
    return 'EpisodeProgressOutDto(episodeId: $episodeId, animeId: $animeId, progressSeconds: $progressSeconds, durationSeconds: $durationSeconds, isCompleted: $isCompleted, completedAt: $completedAt, preferredReleaseId: $preferredReleaseId, preferredAudioLang: $preferredAudioLang, preferredSubLang: $preferredSubLang, isDeleted: $isDeleted, updatedAt: $updatedAt, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$EpisodeProgressOutDtoCopyWith<$Res> implements $EpisodeProgressOutDtoCopyWith<$Res> {
  factory _$EpisodeProgressOutDtoCopyWith(_EpisodeProgressOutDto value, $Res Function(_EpisodeProgressOutDto) _then) = __$EpisodeProgressOutDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episode_id') String episodeId,@JsonKey(name: 'anime_id') String animeId,@JsonKey(name: 'progress_seconds') int progressSeconds,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'is_completed') bool isCompleted,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'preferred_release_id') String? preferredReleaseId,@JsonKey(name: 'preferred_audio_lang') String? preferredAudioLang,@JsonKey(name: 'preferred_sub_lang') String? preferredSubLang,@JsonKey(name: 'is_deleted') bool isDeleted,@JsonKey(name: 'updated_at') DateTime updatedAt, int revision
});




}
/// @nodoc
class __$EpisodeProgressOutDtoCopyWithImpl<$Res>
    implements _$EpisodeProgressOutDtoCopyWith<$Res> {
  __$EpisodeProgressOutDtoCopyWithImpl(this._self, this._then);

  final _EpisodeProgressOutDto _self;
  final $Res Function(_EpisodeProgressOutDto) _then;

/// Create a copy of EpisodeProgressOutDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeId = null,Object? animeId = null,Object? progressSeconds = null,Object? durationSeconds = freezed,Object? isCompleted = null,Object? completedAt = freezed,Object? preferredReleaseId = freezed,Object? preferredAudioLang = freezed,Object? preferredSubLang = freezed,Object? isDeleted = null,Object? updatedAt = null,Object? revision = null,}) {
  return _then(_EpisodeProgressOutDto(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,progressSeconds: null == progressSeconds ? _self.progressSeconds : progressSeconds // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,preferredReleaseId: freezed == preferredReleaseId ? _self.preferredReleaseId : preferredReleaseId // ignore: cast_nullable_to_non_nullable
as String?,preferredAudioLang: freezed == preferredAudioLang ? _self.preferredAudioLang : preferredAudioLang // ignore: cast_nullable_to_non_nullable
as String?,preferredSubLang: freezed == preferredSubLang ? _self.preferredSubLang : preferredSubLang // ignore: cast_nullable_to_non_nullable
as String?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WatchSessionInDto {

@JsonKey(name: 'client_session_id') String get clientSessionId;@JsonKey(name: 'anime_id') String get animeId;@JsonKey(name: 'episode_id') String? get episodeId;@JsonKey(name: 'started_at') DateTime get startedAt;@JsonKey(name: 'ended_at') DateTime? get endedAt;@JsonKey(name: 'watched_seconds') int get watchedSeconds;@JsonKey(name: 'from_position_seconds') int get fromPositionSeconds;@JsonKey(name: 'to_position_seconds') int get toPositionSeconds;@JsonKey(name: 'release_id') String? get releaseId;
/// Create a copy of WatchSessionInDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchSessionInDtoCopyWith<WatchSessionInDto> get copyWith => _$WatchSessionInDtoCopyWithImpl<WatchSessionInDto>(this as WatchSessionInDto, _$identity);

  /// Serializes this WatchSessionInDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WatchSessionInDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchSessionInDto&&(identical(other.clientSessionId, _this.clientSessionId) || other.clientSessionId == _this.clientSessionId)&&(identical(other.animeId, _this.animeId) || other.animeId == _this.animeId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.watchedSeconds, _this.watchedSeconds) || other.watchedSeconds == _this.watchedSeconds)&&(identical(other.fromPositionSeconds, _this.fromPositionSeconds) || other.fromPositionSeconds == _this.fromPositionSeconds)&&(identical(other.toPositionSeconds, _this.toPositionSeconds) || other.toPositionSeconds == _this.toPositionSeconds)&&(identical(other.releaseId, _this.releaseId) || other.releaseId == _this.releaseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WatchSessionInDto;
  return Object.hash(runtimeType,_this.clientSessionId,_this.animeId,_this.episodeId,_this.startedAt,_this.endedAt,_this.watchedSeconds,_this.fromPositionSeconds,_this.toPositionSeconds,_this.releaseId);
}

@override
String toString() {
  final _this = this as WatchSessionInDto;
  return 'WatchSessionInDto(clientSessionId: ${_this.clientSessionId}, animeId: ${_this.animeId}, episodeId: ${_this.episodeId}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, watchedSeconds: ${_this.watchedSeconds}, fromPositionSeconds: ${_this.fromPositionSeconds}, toPositionSeconds: ${_this.toPositionSeconds}, releaseId: ${_this.releaseId})';
}


}

/// @nodoc
abstract mixin class $WatchSessionInDtoCopyWith<$Res>  {
  factory $WatchSessionInDtoCopyWith(WatchSessionInDto value, $Res Function(WatchSessionInDto) _then) = _$WatchSessionInDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'client_session_id') String clientSessionId,@JsonKey(name: 'anime_id') String animeId,@JsonKey(name: 'episode_id') String? episodeId,@JsonKey(name: 'started_at') DateTime startedAt,@JsonKey(name: 'ended_at') DateTime? endedAt,@JsonKey(name: 'watched_seconds') int watchedSeconds,@JsonKey(name: 'from_position_seconds') int fromPositionSeconds,@JsonKey(name: 'to_position_seconds') int toPositionSeconds,@JsonKey(name: 'release_id') String? releaseId
});




}
/// @nodoc
class _$WatchSessionInDtoCopyWithImpl<$Res>
    implements $WatchSessionInDtoCopyWith<$Res> {
  _$WatchSessionInDtoCopyWithImpl(this._self, this._then);

  final WatchSessionInDto _self;
  final $Res Function(WatchSessionInDto) _then;

/// Create a copy of WatchSessionInDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientSessionId = null,Object? animeId = null,Object? episodeId = freezed,Object? startedAt = null,Object? endedAt = freezed,Object? watchedSeconds = null,Object? fromPositionSeconds = null,Object? toPositionSeconds = null,Object? releaseId = freezed,}) {
  return _then(WatchSessionInDto(
clientSessionId: null == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String,animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,watchedSeconds: null == watchedSeconds ? _self.watchedSeconds : watchedSeconds // ignore: cast_nullable_to_non_nullable
as int,fromPositionSeconds: null == fromPositionSeconds ? _self.fromPositionSeconds : fromPositionSeconds // ignore: cast_nullable_to_non_nullable
as int,toPositionSeconds: null == toPositionSeconds ? _self.toPositionSeconds : toPositionSeconds // ignore: cast_nullable_to_non_nullable
as int,releaseId: freezed == releaseId ? _self.releaseId : releaseId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchSessionInDto].
extension WatchSessionInDtoPatterns on WatchSessionInDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchSessionInDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchSessionInDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchSessionInDto value)  $default,){
final _that = this;
switch (_that) {
case _WatchSessionInDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchSessionInDto value)?  $default,){
final _that = this;
switch (_that) {
case _WatchSessionInDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'client_session_id')  String clientSessionId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'episode_id')  String? episodeId, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime? endedAt, @JsonKey(name: 'watched_seconds')  int watchedSeconds, @JsonKey(name: 'from_position_seconds')  int fromPositionSeconds, @JsonKey(name: 'to_position_seconds')  int toPositionSeconds, @JsonKey(name: 'release_id')  String? releaseId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchSessionInDto() when $default != null:
return $default(_that.clientSessionId,_that.animeId,_that.episodeId,_that.startedAt,_that.endedAt,_that.watchedSeconds,_that.fromPositionSeconds,_that.toPositionSeconds,_that.releaseId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'client_session_id')  String clientSessionId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'episode_id')  String? episodeId, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime? endedAt, @JsonKey(name: 'watched_seconds')  int watchedSeconds, @JsonKey(name: 'from_position_seconds')  int fromPositionSeconds, @JsonKey(name: 'to_position_seconds')  int toPositionSeconds, @JsonKey(name: 'release_id')  String? releaseId)  $default,) {final _that = this;
switch (_that) {
case _WatchSessionInDto():
return $default(_that.clientSessionId,_that.animeId,_that.episodeId,_that.startedAt,_that.endedAt,_that.watchedSeconds,_that.fromPositionSeconds,_that.toPositionSeconds,_that.releaseId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'client_session_id')  String clientSessionId, @JsonKey(name: 'anime_id')  String animeId, @JsonKey(name: 'episode_id')  String? episodeId, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime? endedAt, @JsonKey(name: 'watched_seconds')  int watchedSeconds, @JsonKey(name: 'from_position_seconds')  int fromPositionSeconds, @JsonKey(name: 'to_position_seconds')  int toPositionSeconds, @JsonKey(name: 'release_id')  String? releaseId)?  $default,) {final _that = this;
switch (_that) {
case _WatchSessionInDto() when $default != null:
return $default(_that.clientSessionId,_that.animeId,_that.episodeId,_that.startedAt,_that.endedAt,_that.watchedSeconds,_that.fromPositionSeconds,_that.toPositionSeconds,_that.releaseId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WatchSessionInDto implements WatchSessionInDto {
  const _WatchSessionInDto({@JsonKey(name: 'client_session_id') required this.clientSessionId, @JsonKey(name: 'anime_id') required this.animeId, @JsonKey(name: 'episode_id') this.episodeId, @JsonKey(name: 'started_at') required this.startedAt, @JsonKey(name: 'ended_at') this.endedAt, @JsonKey(name: 'watched_seconds') required this.watchedSeconds, @JsonKey(name: 'from_position_seconds') this.fromPositionSeconds = 0, @JsonKey(name: 'to_position_seconds') this.toPositionSeconds = 0, @JsonKey(name: 'release_id') this.releaseId});
  factory _WatchSessionInDto.fromJson(Map<String, dynamic> json) => _$WatchSessionInDtoFromJson(json);

@override@JsonKey(name: 'client_session_id') final  String clientSessionId;
@override@JsonKey(name: 'anime_id') final  String animeId;
@override@JsonKey(name: 'episode_id') final  String? episodeId;
@override@JsonKey(name: 'started_at') final  DateTime startedAt;
@override@JsonKey(name: 'ended_at') final  DateTime? endedAt;
@override@JsonKey(name: 'watched_seconds') final  int watchedSeconds;
@override@JsonKey(name: 'from_position_seconds') final  int fromPositionSeconds;
@override@JsonKey(name: 'to_position_seconds') final  int toPositionSeconds;
@override@JsonKey(name: 'release_id') final  String? releaseId;

/// Create a copy of WatchSessionInDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchSessionInDtoCopyWith<_WatchSessionInDto> get copyWith => __$WatchSessionInDtoCopyWithImpl<_WatchSessionInDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WatchSessionInDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchSessionInDto&&(identical(other.clientSessionId, clientSessionId) || other.clientSessionId == clientSessionId)&&(identical(other.animeId, animeId) || other.animeId == animeId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.watchedSeconds, watchedSeconds) || other.watchedSeconds == watchedSeconds)&&(identical(other.fromPositionSeconds, fromPositionSeconds) || other.fromPositionSeconds == fromPositionSeconds)&&(identical(other.toPositionSeconds, toPositionSeconds) || other.toPositionSeconds == toPositionSeconds)&&(identical(other.releaseId, releaseId) || other.releaseId == releaseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientSessionId,animeId,episodeId,startedAt,endedAt,watchedSeconds,fromPositionSeconds,toPositionSeconds,releaseId);
}

@override
String toString() {
    return 'WatchSessionInDto(clientSessionId: $clientSessionId, animeId: $animeId, episodeId: $episodeId, startedAt: $startedAt, endedAt: $endedAt, watchedSeconds: $watchedSeconds, fromPositionSeconds: $fromPositionSeconds, toPositionSeconds: $toPositionSeconds, releaseId: $releaseId)';
}


}

/// @nodoc
abstract mixin class _$WatchSessionInDtoCopyWith<$Res> implements $WatchSessionInDtoCopyWith<$Res> {
  factory _$WatchSessionInDtoCopyWith(_WatchSessionInDto value, $Res Function(_WatchSessionInDto) _then) = __$WatchSessionInDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'client_session_id') String clientSessionId,@JsonKey(name: 'anime_id') String animeId,@JsonKey(name: 'episode_id') String? episodeId,@JsonKey(name: 'started_at') DateTime startedAt,@JsonKey(name: 'ended_at') DateTime? endedAt,@JsonKey(name: 'watched_seconds') int watchedSeconds,@JsonKey(name: 'from_position_seconds') int fromPositionSeconds,@JsonKey(name: 'to_position_seconds') int toPositionSeconds,@JsonKey(name: 'release_id') String? releaseId
});




}
/// @nodoc
class __$WatchSessionInDtoCopyWithImpl<$Res>
    implements _$WatchSessionInDtoCopyWith<$Res> {
  __$WatchSessionInDtoCopyWithImpl(this._self, this._then);

  final _WatchSessionInDto _self;
  final $Res Function(_WatchSessionInDto) _then;

/// Create a copy of WatchSessionInDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientSessionId = null,Object? animeId = null,Object? episodeId = freezed,Object? startedAt = null,Object? endedAt = freezed,Object? watchedSeconds = null,Object? fromPositionSeconds = null,Object? toPositionSeconds = null,Object? releaseId = freezed,}) {
  return _then(_WatchSessionInDto(
clientSessionId: null == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String,animeId: null == animeId ? _self.animeId : animeId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,watchedSeconds: null == watchedSeconds ? _self.watchedSeconds : watchedSeconds // ignore: cast_nullable_to_non_nullable
as int,fromPositionSeconds: null == fromPositionSeconds ? _self.fromPositionSeconds : fromPositionSeconds // ignore: cast_nullable_to_non_nullable
as int,toPositionSeconds: null == toPositionSeconds ? _self.toPositionSeconds : toPositionSeconds // ignore: cast_nullable_to_non_nullable
as int,releaseId: freezed == releaseId ? _self.releaseId : releaseId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SyncStateRequestDto {

@JsonKey(name: 'device_id') String get deviceId;@JsonKey(name: 'client_request_id') String? get clientRequestId;@JsonKey(name: 'last_sync_token') int? get lastSyncToken;@JsonKey(name: 'client_time') DateTime? get clientTime;@JsonKey(name: 'anime_states') List<AnimeStateInDto> get animeStates;@JsonKey(name: 'episode_progress') List<EpisodeProgressInDto> get episodeProgress;@JsonKey(name: 'watch_sessions') List<WatchSessionInDto> get watchSessions;
/// Create a copy of SyncStateRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncStateRequestDtoCopyWith<SyncStateRequestDto> get copyWith => _$SyncStateRequestDtoCopyWithImpl<SyncStateRequestDto>(this as SyncStateRequestDto, _$identity);

  /// Serializes this SyncStateRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncStateRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStateRequestDto&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.clientRequestId, _this.clientRequestId) || other.clientRequestId == _this.clientRequestId)&&(identical(other.lastSyncToken, _this.lastSyncToken) || other.lastSyncToken == _this.lastSyncToken)&&(identical(other.clientTime, _this.clientTime) || other.clientTime == _this.clientTime)&&const DeepCollectionEquality().equals(other.animeStates, _this.animeStates)&&const DeepCollectionEquality().equals(other.episodeProgress, _this.episodeProgress)&&const DeepCollectionEquality().equals(other.watchSessions, _this.watchSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncStateRequestDto;
  return Object.hash(runtimeType,_this.deviceId,_this.clientRequestId,_this.lastSyncToken,_this.clientTime,const DeepCollectionEquality().hash(_this.animeStates),const DeepCollectionEquality().hash(_this.episodeProgress),const DeepCollectionEquality().hash(_this.watchSessions));
}

@override
String toString() {
  final _this = this as SyncStateRequestDto;
  return 'SyncStateRequestDto(deviceId: ${_this.deviceId}, clientRequestId: ${_this.clientRequestId}, lastSyncToken: ${_this.lastSyncToken}, clientTime: ${_this.clientTime}, animeStates: ${_this.animeStates}, episodeProgress: ${_this.episodeProgress}, watchSessions: ${_this.watchSessions})';
}


}

/// @nodoc
abstract mixin class $SyncStateRequestDtoCopyWith<$Res>  {
  factory $SyncStateRequestDtoCopyWith(SyncStateRequestDto value, $Res Function(SyncStateRequestDto) _then) = _$SyncStateRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'device_id') String deviceId,@JsonKey(name: 'client_request_id') String? clientRequestId,@JsonKey(name: 'last_sync_token') int? lastSyncToken,@JsonKey(name: 'client_time') DateTime? clientTime,@JsonKey(name: 'anime_states') List<AnimeStateInDto> animeStates,@JsonKey(name: 'episode_progress') List<EpisodeProgressInDto> episodeProgress,@JsonKey(name: 'watch_sessions') List<WatchSessionInDto> watchSessions
});




}
/// @nodoc
class _$SyncStateRequestDtoCopyWithImpl<$Res>
    implements $SyncStateRequestDtoCopyWith<$Res> {
  _$SyncStateRequestDtoCopyWithImpl(this._self, this._then);

  final SyncStateRequestDto _self;
  final $Res Function(SyncStateRequestDto) _then;

/// Create a copy of SyncStateRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = null,Object? clientRequestId = freezed,Object? lastSyncToken = freezed,Object? clientTime = freezed,Object? animeStates = null,Object? episodeProgress = null,Object? watchSessions = null,}) {
  return _then(SyncStateRequestDto(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,clientRequestId: freezed == clientRequestId ? _self.clientRequestId : clientRequestId // ignore: cast_nullable_to_non_nullable
as String?,lastSyncToken: freezed == lastSyncToken ? _self.lastSyncToken : lastSyncToken // ignore: cast_nullable_to_non_nullable
as int?,clientTime: freezed == clientTime ? _self.clientTime : clientTime // ignore: cast_nullable_to_non_nullable
as DateTime?,animeStates: null == animeStates ? _self.animeStates : animeStates // ignore: cast_nullable_to_non_nullable
as List<AnimeStateInDto>,episodeProgress: null == episodeProgress ? _self.episodeProgress : episodeProgress // ignore: cast_nullable_to_non_nullable
as List<EpisodeProgressInDto>,watchSessions: null == watchSessions ? _self.watchSessions : watchSessions // ignore: cast_nullable_to_non_nullable
as List<WatchSessionInDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncStateRequestDto].
extension SyncStateRequestDtoPatterns on SyncStateRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncStateRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncStateRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncStateRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncStateRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncStateRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncStateRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'device_id')  String deviceId, @JsonKey(name: 'client_request_id')  String? clientRequestId, @JsonKey(name: 'last_sync_token')  int? lastSyncToken, @JsonKey(name: 'client_time')  DateTime? clientTime, @JsonKey(name: 'anime_states')  List<AnimeStateInDto> animeStates, @JsonKey(name: 'episode_progress')  List<EpisodeProgressInDto> episodeProgress, @JsonKey(name: 'watch_sessions')  List<WatchSessionInDto> watchSessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncStateRequestDto() when $default != null:
return $default(_that.deviceId,_that.clientRequestId,_that.lastSyncToken,_that.clientTime,_that.animeStates,_that.episodeProgress,_that.watchSessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'device_id')  String deviceId, @JsonKey(name: 'client_request_id')  String? clientRequestId, @JsonKey(name: 'last_sync_token')  int? lastSyncToken, @JsonKey(name: 'client_time')  DateTime? clientTime, @JsonKey(name: 'anime_states')  List<AnimeStateInDto> animeStates, @JsonKey(name: 'episode_progress')  List<EpisodeProgressInDto> episodeProgress, @JsonKey(name: 'watch_sessions')  List<WatchSessionInDto> watchSessions)  $default,) {final _that = this;
switch (_that) {
case _SyncStateRequestDto():
return $default(_that.deviceId,_that.clientRequestId,_that.lastSyncToken,_that.clientTime,_that.animeStates,_that.episodeProgress,_that.watchSessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'device_id')  String deviceId, @JsonKey(name: 'client_request_id')  String? clientRequestId, @JsonKey(name: 'last_sync_token')  int? lastSyncToken, @JsonKey(name: 'client_time')  DateTime? clientTime, @JsonKey(name: 'anime_states')  List<AnimeStateInDto> animeStates, @JsonKey(name: 'episode_progress')  List<EpisodeProgressInDto> episodeProgress, @JsonKey(name: 'watch_sessions')  List<WatchSessionInDto> watchSessions)?  $default,) {final _that = this;
switch (_that) {
case _SyncStateRequestDto() when $default != null:
return $default(_that.deviceId,_that.clientRequestId,_that.lastSyncToken,_that.clientTime,_that.animeStates,_that.episodeProgress,_that.watchSessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncStateRequestDto implements SyncStateRequestDto {
  const _SyncStateRequestDto({@JsonKey(name: 'device_id') required this.deviceId, @JsonKey(name: 'client_request_id') this.clientRequestId, @JsonKey(name: 'last_sync_token') this.lastSyncToken, @JsonKey(name: 'client_time') this.clientTime, @JsonKey(name: 'anime_states')  List<AnimeStateInDto> animeStates = const [], @JsonKey(name: 'episode_progress')  List<EpisodeProgressInDto> episodeProgress = const [], @JsonKey(name: 'watch_sessions')  List<WatchSessionInDto> watchSessions = const []}): _animeStates = animeStates,_episodeProgress = episodeProgress,_watchSessions = watchSessions;
  factory _SyncStateRequestDto.fromJson(Map<String, dynamic> json) => _$SyncStateRequestDtoFromJson(json);

@override@JsonKey(name: 'device_id') final  String deviceId;
@override@JsonKey(name: 'client_request_id') final  String? clientRequestId;
@override@JsonKey(name: 'last_sync_token') final  int? lastSyncToken;
@override@JsonKey(name: 'client_time') final  DateTime? clientTime;
 final  List<AnimeStateInDto> _animeStates;
@override@JsonKey(name: 'anime_states') List<AnimeStateInDto> get animeStates {
  if (_animeStates is EqualUnmodifiableListView) return _animeStates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animeStates);
}

 final  List<EpisodeProgressInDto> _episodeProgress;
@override@JsonKey(name: 'episode_progress') List<EpisodeProgressInDto> get episodeProgress {
  if (_episodeProgress is EqualUnmodifiableListView) return _episodeProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodeProgress);
}

 final  List<WatchSessionInDto> _watchSessions;
@override@JsonKey(name: 'watch_sessions') List<WatchSessionInDto> get watchSessions {
  if (_watchSessions is EqualUnmodifiableListView) return _watchSessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_watchSessions);
}


/// Create a copy of SyncStateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncStateRequestDtoCopyWith<_SyncStateRequestDto> get copyWith => __$SyncStateRequestDtoCopyWithImpl<_SyncStateRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncStateRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncStateRequestDto&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.clientRequestId, clientRequestId) || other.clientRequestId == clientRequestId)&&(identical(other.lastSyncToken, lastSyncToken) || other.lastSyncToken == lastSyncToken)&&(identical(other.clientTime, clientTime) || other.clientTime == clientTime)&&const DeepCollectionEquality().equals(other.animeStates, _animeStates)&&const DeepCollectionEquality().equals(other.episodeProgress, _episodeProgress)&&const DeepCollectionEquality().equals(other.watchSessions, _watchSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,clientRequestId,lastSyncToken,clientTime,const DeepCollectionEquality().hash(_animeStates),const DeepCollectionEquality().hash(_episodeProgress),const DeepCollectionEquality().hash(_watchSessions));
}

@override
String toString() {
    return 'SyncStateRequestDto(deviceId: $deviceId, clientRequestId: $clientRequestId, lastSyncToken: $lastSyncToken, clientTime: $clientTime, animeStates: $animeStates, episodeProgress: $episodeProgress, watchSessions: $watchSessions)';
}


}

/// @nodoc
abstract mixin class _$SyncStateRequestDtoCopyWith<$Res> implements $SyncStateRequestDtoCopyWith<$Res> {
  factory _$SyncStateRequestDtoCopyWith(_SyncStateRequestDto value, $Res Function(_SyncStateRequestDto) _then) = __$SyncStateRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'device_id') String deviceId,@JsonKey(name: 'client_request_id') String? clientRequestId,@JsonKey(name: 'last_sync_token') int? lastSyncToken,@JsonKey(name: 'client_time') DateTime? clientTime,@JsonKey(name: 'anime_states') List<AnimeStateInDto> animeStates,@JsonKey(name: 'episode_progress') List<EpisodeProgressInDto> episodeProgress,@JsonKey(name: 'watch_sessions') List<WatchSessionInDto> watchSessions
});




}
/// @nodoc
class __$SyncStateRequestDtoCopyWithImpl<$Res>
    implements _$SyncStateRequestDtoCopyWith<$Res> {
  __$SyncStateRequestDtoCopyWithImpl(this._self, this._then);

  final _SyncStateRequestDto _self;
  final $Res Function(_SyncStateRequestDto) _then;

/// Create a copy of SyncStateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? clientRequestId = freezed,Object? lastSyncToken = freezed,Object? clientTime = freezed,Object? animeStates = null,Object? episodeProgress = null,Object? watchSessions = null,}) {
  return _then(_SyncStateRequestDto(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,clientRequestId: freezed == clientRequestId ? _self.clientRequestId : clientRequestId // ignore: cast_nullable_to_non_nullable
as String?,lastSyncToken: freezed == lastSyncToken ? _self.lastSyncToken : lastSyncToken // ignore: cast_nullable_to_non_nullable
as int?,clientTime: freezed == clientTime ? _self.clientTime : clientTime // ignore: cast_nullable_to_non_nullable
as DateTime?,animeStates: null == animeStates ? _self._animeStates : animeStates // ignore: cast_nullable_to_non_nullable
as List<AnimeStateInDto>,episodeProgress: null == episodeProgress ? _self._episodeProgress : episodeProgress // ignore: cast_nullable_to_non_nullable
as List<EpisodeProgressInDto>,watchSessions: null == watchSessions ? _self._watchSessions : watchSessions // ignore: cast_nullable_to_non_nullable
as List<WatchSessionInDto>,
  ));
}


}


/// @nodoc
mixin _$SyncAppliedDto {

@JsonKey(name: 'anime_states') List<String> get animeStates;@JsonKey(name: 'episode_progress') List<String> get episodeProgress;@JsonKey(name: 'watch_sessions_accepted') int get watchSessionsAccepted;@JsonKey(name: 'watch_sessions_duplicate') int get watchSessionsDuplicate;
/// Create a copy of SyncAppliedDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncAppliedDtoCopyWith<SyncAppliedDto> get copyWith => _$SyncAppliedDtoCopyWithImpl<SyncAppliedDto>(this as SyncAppliedDto, _$identity);

  /// Serializes this SyncAppliedDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncAppliedDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncAppliedDto&&const DeepCollectionEquality().equals(other.animeStates, _this.animeStates)&&const DeepCollectionEquality().equals(other.episodeProgress, _this.episodeProgress)&&(identical(other.watchSessionsAccepted, _this.watchSessionsAccepted) || other.watchSessionsAccepted == _this.watchSessionsAccepted)&&(identical(other.watchSessionsDuplicate, _this.watchSessionsDuplicate) || other.watchSessionsDuplicate == _this.watchSessionsDuplicate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncAppliedDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.animeStates),const DeepCollectionEquality().hash(_this.episodeProgress),_this.watchSessionsAccepted,_this.watchSessionsDuplicate);
}

@override
String toString() {
  final _this = this as SyncAppliedDto;
  return 'SyncAppliedDto(animeStates: ${_this.animeStates}, episodeProgress: ${_this.episodeProgress}, watchSessionsAccepted: ${_this.watchSessionsAccepted}, watchSessionsDuplicate: ${_this.watchSessionsDuplicate})';
}


}

/// @nodoc
abstract mixin class $SyncAppliedDtoCopyWith<$Res>  {
  factory $SyncAppliedDtoCopyWith(SyncAppliedDto value, $Res Function(SyncAppliedDto) _then) = _$SyncAppliedDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'anime_states') List<String> animeStates,@JsonKey(name: 'episode_progress') List<String> episodeProgress,@JsonKey(name: 'watch_sessions_accepted') int watchSessionsAccepted,@JsonKey(name: 'watch_sessions_duplicate') int watchSessionsDuplicate
});




}
/// @nodoc
class _$SyncAppliedDtoCopyWithImpl<$Res>
    implements $SyncAppliedDtoCopyWith<$Res> {
  _$SyncAppliedDtoCopyWithImpl(this._self, this._then);

  final SyncAppliedDto _self;
  final $Res Function(SyncAppliedDto) _then;

/// Create a copy of SyncAppliedDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animeStates = null,Object? episodeProgress = null,Object? watchSessionsAccepted = null,Object? watchSessionsDuplicate = null,}) {
  return _then(SyncAppliedDto(
animeStates: null == animeStates ? _self.animeStates : animeStates // ignore: cast_nullable_to_non_nullable
as List<String>,episodeProgress: null == episodeProgress ? _self.episodeProgress : episodeProgress // ignore: cast_nullable_to_non_nullable
as List<String>,watchSessionsAccepted: null == watchSessionsAccepted ? _self.watchSessionsAccepted : watchSessionsAccepted // ignore: cast_nullable_to_non_nullable
as int,watchSessionsDuplicate: null == watchSessionsDuplicate ? _self.watchSessionsDuplicate : watchSessionsDuplicate // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncAppliedDto].
extension SyncAppliedDtoPatterns on SyncAppliedDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncAppliedDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncAppliedDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncAppliedDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncAppliedDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncAppliedDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncAppliedDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_states')  List<String> animeStates, @JsonKey(name: 'episode_progress')  List<String> episodeProgress, @JsonKey(name: 'watch_sessions_accepted')  int watchSessionsAccepted, @JsonKey(name: 'watch_sessions_duplicate')  int watchSessionsDuplicate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncAppliedDto() when $default != null:
return $default(_that.animeStates,_that.episodeProgress,_that.watchSessionsAccepted,_that.watchSessionsDuplicate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_states')  List<String> animeStates, @JsonKey(name: 'episode_progress')  List<String> episodeProgress, @JsonKey(name: 'watch_sessions_accepted')  int watchSessionsAccepted, @JsonKey(name: 'watch_sessions_duplicate')  int watchSessionsDuplicate)  $default,) {final _that = this;
switch (_that) {
case _SyncAppliedDto():
return $default(_that.animeStates,_that.episodeProgress,_that.watchSessionsAccepted,_that.watchSessionsDuplicate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'anime_states')  List<String> animeStates, @JsonKey(name: 'episode_progress')  List<String> episodeProgress, @JsonKey(name: 'watch_sessions_accepted')  int watchSessionsAccepted, @JsonKey(name: 'watch_sessions_duplicate')  int watchSessionsDuplicate)?  $default,) {final _that = this;
switch (_that) {
case _SyncAppliedDto() when $default != null:
return $default(_that.animeStates,_that.episodeProgress,_that.watchSessionsAccepted,_that.watchSessionsDuplicate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncAppliedDto implements SyncAppliedDto {
  const _SyncAppliedDto({@JsonKey(name: 'anime_states')  List<String> animeStates = const [], @JsonKey(name: 'episode_progress')  List<String> episodeProgress = const [], @JsonKey(name: 'watch_sessions_accepted') this.watchSessionsAccepted = 0, @JsonKey(name: 'watch_sessions_duplicate') this.watchSessionsDuplicate = 0}): _animeStates = animeStates,_episodeProgress = episodeProgress;
  factory _SyncAppliedDto.fromJson(Map<String, dynamic> json) => _$SyncAppliedDtoFromJson(json);

 final  List<String> _animeStates;
@override@JsonKey(name: 'anime_states') List<String> get animeStates {
  if (_animeStates is EqualUnmodifiableListView) return _animeStates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animeStates);
}

 final  List<String> _episodeProgress;
@override@JsonKey(name: 'episode_progress') List<String> get episodeProgress {
  if (_episodeProgress is EqualUnmodifiableListView) return _episodeProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodeProgress);
}

@override@JsonKey(name: 'watch_sessions_accepted') final  int watchSessionsAccepted;
@override@JsonKey(name: 'watch_sessions_duplicate') final  int watchSessionsDuplicate;

/// Create a copy of SyncAppliedDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncAppliedDtoCopyWith<_SyncAppliedDto> get copyWith => __$SyncAppliedDtoCopyWithImpl<_SyncAppliedDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncAppliedDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncAppliedDto&&const DeepCollectionEquality().equals(other.animeStates, _animeStates)&&const DeepCollectionEquality().equals(other.episodeProgress, _episodeProgress)&&(identical(other.watchSessionsAccepted, watchSessionsAccepted) || other.watchSessionsAccepted == watchSessionsAccepted)&&(identical(other.watchSessionsDuplicate, watchSessionsDuplicate) || other.watchSessionsDuplicate == watchSessionsDuplicate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_animeStates),const DeepCollectionEquality().hash(_episodeProgress),watchSessionsAccepted,watchSessionsDuplicate);
}

@override
String toString() {
    return 'SyncAppliedDto(animeStates: $animeStates, episodeProgress: $episodeProgress, watchSessionsAccepted: $watchSessionsAccepted, watchSessionsDuplicate: $watchSessionsDuplicate)';
}


}

/// @nodoc
abstract mixin class _$SyncAppliedDtoCopyWith<$Res> implements $SyncAppliedDtoCopyWith<$Res> {
  factory _$SyncAppliedDtoCopyWith(_SyncAppliedDto value, $Res Function(_SyncAppliedDto) _then) = __$SyncAppliedDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'anime_states') List<String> animeStates,@JsonKey(name: 'episode_progress') List<String> episodeProgress,@JsonKey(name: 'watch_sessions_accepted') int watchSessionsAccepted,@JsonKey(name: 'watch_sessions_duplicate') int watchSessionsDuplicate
});




}
/// @nodoc
class __$SyncAppliedDtoCopyWithImpl<$Res>
    implements _$SyncAppliedDtoCopyWith<$Res> {
  __$SyncAppliedDtoCopyWithImpl(this._self, this._then);

  final _SyncAppliedDto _self;
  final $Res Function(_SyncAppliedDto) _then;

/// Create a copy of SyncAppliedDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animeStates = null,Object? episodeProgress = null,Object? watchSessionsAccepted = null,Object? watchSessionsDuplicate = null,}) {
  return _then(_SyncAppliedDto(
animeStates: null == animeStates ? _self._animeStates : animeStates // ignore: cast_nullable_to_non_nullable
as List<String>,episodeProgress: null == episodeProgress ? _self._episodeProgress : episodeProgress // ignore: cast_nullable_to_non_nullable
as List<String>,watchSessionsAccepted: null == watchSessionsAccepted ? _self.watchSessionsAccepted : watchSessionsAccepted // ignore: cast_nullable_to_non_nullable
as int,watchSessionsDuplicate: null == watchSessionsDuplicate ? _self.watchSessionsDuplicate : watchSessionsDuplicate // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SyncConflictDto {

 String get entity; String get key; String get reason;@JsonKey(name: 'server_value') Map<String, dynamic> get serverValue;
/// Create a copy of SyncConflictDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncConflictDtoCopyWith<SyncConflictDto> get copyWith => _$SyncConflictDtoCopyWithImpl<SyncConflictDto>(this as SyncConflictDto, _$identity);

  /// Serializes this SyncConflictDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncConflictDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncConflictDto&&(identical(other.entity, _this.entity) || other.entity == _this.entity)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&const DeepCollectionEquality().equals(other.serverValue, _this.serverValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncConflictDto;
  return Object.hash(runtimeType,_this.entity,_this.key,_this.reason,const DeepCollectionEquality().hash(_this.serverValue));
}

@override
String toString() {
  final _this = this as SyncConflictDto;
  return 'SyncConflictDto(entity: ${_this.entity}, key: ${_this.key}, reason: ${_this.reason}, serverValue: ${_this.serverValue})';
}


}

/// @nodoc
abstract mixin class $SyncConflictDtoCopyWith<$Res>  {
  factory $SyncConflictDtoCopyWith(SyncConflictDto value, $Res Function(SyncConflictDto) _then) = _$SyncConflictDtoCopyWithImpl;
@useResult
$Res call({
 String entity, String key, String reason,@JsonKey(name: 'server_value') Map<String, dynamic> serverValue
});




}
/// @nodoc
class _$SyncConflictDtoCopyWithImpl<$Res>
    implements $SyncConflictDtoCopyWith<$Res> {
  _$SyncConflictDtoCopyWithImpl(this._self, this._then);

  final SyncConflictDto _self;
  final $Res Function(SyncConflictDto) _then;

/// Create a copy of SyncConflictDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entity = null,Object? key = null,Object? reason = null,Object? serverValue = null,}) {
  return _then(SyncConflictDto(
entity: null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,serverValue: null == serverValue ? _self.serverValue : serverValue // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncConflictDto].
extension SyncConflictDtoPatterns on SyncConflictDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncConflictDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncConflictDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncConflictDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncConflictDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncConflictDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncConflictDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entity,  String key,  String reason, @JsonKey(name: 'server_value')  Map<String, dynamic> serverValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncConflictDto() when $default != null:
return $default(_that.entity,_that.key,_that.reason,_that.serverValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entity,  String key,  String reason, @JsonKey(name: 'server_value')  Map<String, dynamic> serverValue)  $default,) {final _that = this;
switch (_that) {
case _SyncConflictDto():
return $default(_that.entity,_that.key,_that.reason,_that.serverValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entity,  String key,  String reason, @JsonKey(name: 'server_value')  Map<String, dynamic> serverValue)?  $default,) {final _that = this;
switch (_that) {
case _SyncConflictDto() when $default != null:
return $default(_that.entity,_that.key,_that.reason,_that.serverValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncConflictDto implements SyncConflictDto {
  const _SyncConflictDto({required this.entity, required this.key, required this.reason, @JsonKey(name: 'server_value') required  Map<String, dynamic> serverValue}): _serverValue = serverValue;
  factory _SyncConflictDto.fromJson(Map<String, dynamic> json) => _$SyncConflictDtoFromJson(json);

@override final  String entity;
@override final  String key;
@override final  String reason;
 final  Map<String, dynamic> _serverValue;
@override@JsonKey(name: 'server_value') Map<String, dynamic> get serverValue {
  if (_serverValue is EqualUnmodifiableMapView) return _serverValue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_serverValue);
}


/// Create a copy of SyncConflictDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncConflictDtoCopyWith<_SyncConflictDto> get copyWith => __$SyncConflictDtoCopyWithImpl<_SyncConflictDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncConflictDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncConflictDto&&(identical(other.entity, entity) || other.entity == entity)&&(identical(other.key, key) || other.key == key)&&(identical(other.reason, reason) || other.reason == reason)&&const DeepCollectionEquality().equals(other.serverValue, _serverValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entity,key,reason,const DeepCollectionEquality().hash(_serverValue));
}

@override
String toString() {
    return 'SyncConflictDto(entity: $entity, key: $key, reason: $reason, serverValue: $serverValue)';
}


}

/// @nodoc
abstract mixin class _$SyncConflictDtoCopyWith<$Res> implements $SyncConflictDtoCopyWith<$Res> {
  factory _$SyncConflictDtoCopyWith(_SyncConflictDto value, $Res Function(_SyncConflictDto) _then) = __$SyncConflictDtoCopyWithImpl;
@override @useResult
$Res call({
 String entity, String key, String reason,@JsonKey(name: 'server_value') Map<String, dynamic> serverValue
});




}
/// @nodoc
class __$SyncConflictDtoCopyWithImpl<$Res>
    implements _$SyncConflictDtoCopyWith<$Res> {
  __$SyncConflictDtoCopyWithImpl(this._self, this._then);

  final _SyncConflictDto _self;
  final $Res Function(_SyncConflictDto) _then;

/// Create a copy of SyncConflictDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entity = null,Object? key = null,Object? reason = null,Object? serverValue = null,}) {
  return _then(_SyncConflictDto(
entity: null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,serverValue: null == serverValue ? _self._serverValue : serverValue // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$SyncServerChangesDto {

@JsonKey(name: 'anime_states') List<AnimeStateOutDto> get animeStates;@JsonKey(name: 'episode_progress') List<EpisodeProgressOutDto> get episodeProgress;
/// Create a copy of SyncServerChangesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncServerChangesDtoCopyWith<SyncServerChangesDto> get copyWith => _$SyncServerChangesDtoCopyWithImpl<SyncServerChangesDto>(this as SyncServerChangesDto, _$identity);

  /// Serializes this SyncServerChangesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncServerChangesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncServerChangesDto&&const DeepCollectionEquality().equals(other.animeStates, _this.animeStates)&&const DeepCollectionEquality().equals(other.episodeProgress, _this.episodeProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncServerChangesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.animeStates),const DeepCollectionEquality().hash(_this.episodeProgress));
}

@override
String toString() {
  final _this = this as SyncServerChangesDto;
  return 'SyncServerChangesDto(animeStates: ${_this.animeStates}, episodeProgress: ${_this.episodeProgress})';
}


}

/// @nodoc
abstract mixin class $SyncServerChangesDtoCopyWith<$Res>  {
  factory $SyncServerChangesDtoCopyWith(SyncServerChangesDto value, $Res Function(SyncServerChangesDto) _then) = _$SyncServerChangesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'anime_states') List<AnimeStateOutDto> animeStates,@JsonKey(name: 'episode_progress') List<EpisodeProgressOutDto> episodeProgress
});




}
/// @nodoc
class _$SyncServerChangesDtoCopyWithImpl<$Res>
    implements $SyncServerChangesDtoCopyWith<$Res> {
  _$SyncServerChangesDtoCopyWithImpl(this._self, this._then);

  final SyncServerChangesDto _self;
  final $Res Function(SyncServerChangesDto) _then;

/// Create a copy of SyncServerChangesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? animeStates = null,Object? episodeProgress = null,}) {
  return _then(SyncServerChangesDto(
animeStates: null == animeStates ? _self.animeStates : animeStates // ignore: cast_nullable_to_non_nullable
as List<AnimeStateOutDto>,episodeProgress: null == episodeProgress ? _self.episodeProgress : episodeProgress // ignore: cast_nullable_to_non_nullable
as List<EpisodeProgressOutDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncServerChangesDto].
extension SyncServerChangesDtoPatterns on SyncServerChangesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncServerChangesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncServerChangesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncServerChangesDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncServerChangesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncServerChangesDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncServerChangesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_states')  List<AnimeStateOutDto> animeStates, @JsonKey(name: 'episode_progress')  List<EpisodeProgressOutDto> episodeProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncServerChangesDto() when $default != null:
return $default(_that.animeStates,_that.episodeProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'anime_states')  List<AnimeStateOutDto> animeStates, @JsonKey(name: 'episode_progress')  List<EpisodeProgressOutDto> episodeProgress)  $default,) {final _that = this;
switch (_that) {
case _SyncServerChangesDto():
return $default(_that.animeStates,_that.episodeProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'anime_states')  List<AnimeStateOutDto> animeStates, @JsonKey(name: 'episode_progress')  List<EpisodeProgressOutDto> episodeProgress)?  $default,) {final _that = this;
switch (_that) {
case _SyncServerChangesDto() when $default != null:
return $default(_that.animeStates,_that.episodeProgress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncServerChangesDto implements SyncServerChangesDto {
  const _SyncServerChangesDto({@JsonKey(name: 'anime_states')  List<AnimeStateOutDto> animeStates = const [], @JsonKey(name: 'episode_progress')  List<EpisodeProgressOutDto> episodeProgress = const []}): _animeStates = animeStates,_episodeProgress = episodeProgress;
  factory _SyncServerChangesDto.fromJson(Map<String, dynamic> json) => _$SyncServerChangesDtoFromJson(json);

 final  List<AnimeStateOutDto> _animeStates;
@override@JsonKey(name: 'anime_states') List<AnimeStateOutDto> get animeStates {
  if (_animeStates is EqualUnmodifiableListView) return _animeStates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animeStates);
}

 final  List<EpisodeProgressOutDto> _episodeProgress;
@override@JsonKey(name: 'episode_progress') List<EpisodeProgressOutDto> get episodeProgress {
  if (_episodeProgress is EqualUnmodifiableListView) return _episodeProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodeProgress);
}


/// Create a copy of SyncServerChangesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncServerChangesDtoCopyWith<_SyncServerChangesDto> get copyWith => __$SyncServerChangesDtoCopyWithImpl<_SyncServerChangesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncServerChangesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncServerChangesDto&&const DeepCollectionEquality().equals(other.animeStates, _animeStates)&&const DeepCollectionEquality().equals(other.episodeProgress, _episodeProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_animeStates),const DeepCollectionEquality().hash(_episodeProgress));
}

@override
String toString() {
    return 'SyncServerChangesDto(animeStates: $animeStates, episodeProgress: $episodeProgress)';
}


}

/// @nodoc
abstract mixin class _$SyncServerChangesDtoCopyWith<$Res> implements $SyncServerChangesDtoCopyWith<$Res> {
  factory _$SyncServerChangesDtoCopyWith(_SyncServerChangesDto value, $Res Function(_SyncServerChangesDto) _then) = __$SyncServerChangesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'anime_states') List<AnimeStateOutDto> animeStates,@JsonKey(name: 'episode_progress') List<EpisodeProgressOutDto> episodeProgress
});




}
/// @nodoc
class __$SyncServerChangesDtoCopyWithImpl<$Res>
    implements _$SyncServerChangesDtoCopyWith<$Res> {
  __$SyncServerChangesDtoCopyWithImpl(this._self, this._then);

  final _SyncServerChangesDto _self;
  final $Res Function(_SyncServerChangesDto) _then;

/// Create a copy of SyncServerChangesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? animeStates = null,Object? episodeProgress = null,}) {
  return _then(_SyncServerChangesDto(
animeStates: null == animeStates ? _self._animeStates : animeStates // ignore: cast_nullable_to_non_nullable
as List<AnimeStateOutDto>,episodeProgress: null == episodeProgress ? _self._episodeProgress : episodeProgress // ignore: cast_nullable_to_non_nullable
as List<EpisodeProgressOutDto>,
  ));
}


}


/// @nodoc
mixin _$SyncStateResponseDto {

@JsonKey(name: 'server_time') DateTime get serverTime;@JsonKey(name: 'next_sync_token') int get nextSyncToken; SyncAppliedDto get applied; List<SyncConflictDto> get conflicts;@JsonKey(name: 'server_changes') SyncServerChangesDto get serverChanges;@JsonKey(name: 'has_more') bool get hasMore;@JsonKey(name: 'clock_skew_detected') bool get clockSkewDetected; bool get replayed;
/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncStateResponseDtoCopyWith<SyncStateResponseDto> get copyWith => _$SyncStateResponseDtoCopyWithImpl<SyncStateResponseDto>(this as SyncStateResponseDto, _$identity);

  /// Serializes this SyncStateResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncStateResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStateResponseDto&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&(identical(other.nextSyncToken, _this.nextSyncToken) || other.nextSyncToken == _this.nextSyncToken)&&(identical(other.applied, _this.applied) || other.applied == _this.applied)&&const DeepCollectionEquality().equals(other.conflicts, _this.conflicts)&&(identical(other.serverChanges, _this.serverChanges) || other.serverChanges == _this.serverChanges)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.clockSkewDetected, _this.clockSkewDetected) || other.clockSkewDetected == _this.clockSkewDetected)&&(identical(other.replayed, _this.replayed) || other.replayed == _this.replayed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncStateResponseDto;
  return Object.hash(runtimeType,_this.serverTime,_this.nextSyncToken,_this.applied,const DeepCollectionEquality().hash(_this.conflicts),_this.serverChanges,_this.hasMore,_this.clockSkewDetected,_this.replayed);
}

@override
String toString() {
  final _this = this as SyncStateResponseDto;
  return 'SyncStateResponseDto(serverTime: ${_this.serverTime}, nextSyncToken: ${_this.nextSyncToken}, applied: ${_this.applied}, conflicts: ${_this.conflicts}, serverChanges: ${_this.serverChanges}, hasMore: ${_this.hasMore}, clockSkewDetected: ${_this.clockSkewDetected}, replayed: ${_this.replayed})';
}


}

/// @nodoc
abstract mixin class $SyncStateResponseDtoCopyWith<$Res>  {
  factory $SyncStateResponseDtoCopyWith(SyncStateResponseDto value, $Res Function(SyncStateResponseDto) _then) = _$SyncStateResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'server_time') DateTime serverTime,@JsonKey(name: 'next_sync_token') int nextSyncToken, SyncAppliedDto applied, List<SyncConflictDto> conflicts,@JsonKey(name: 'server_changes') SyncServerChangesDto serverChanges,@JsonKey(name: 'has_more') bool hasMore,@JsonKey(name: 'clock_skew_detected') bool clockSkewDetected, bool replayed
});


$SyncAppliedDtoCopyWith<$Res> get applied;$SyncServerChangesDtoCopyWith<$Res> get serverChanges;

}
/// @nodoc
class _$SyncStateResponseDtoCopyWithImpl<$Res>
    implements $SyncStateResponseDtoCopyWith<$Res> {
  _$SyncStateResponseDtoCopyWithImpl(this._self, this._then);

  final SyncStateResponseDto _self;
  final $Res Function(SyncStateResponseDto) _then;

/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? nextSyncToken = null,Object? applied = null,Object? conflicts = null,Object? serverChanges = null,Object? hasMore = null,Object? clockSkewDetected = null,Object? replayed = null,}) {
  return _then(SyncStateResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,nextSyncToken: null == nextSyncToken ? _self.nextSyncToken : nextSyncToken // ignore: cast_nullable_to_non_nullable
as int,applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as SyncAppliedDto,conflicts: null == conflicts ? _self.conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<SyncConflictDto>,serverChanges: null == serverChanges ? _self.serverChanges : serverChanges // ignore: cast_nullable_to_non_nullable
as SyncServerChangesDto,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,clockSkewDetected: null == clockSkewDetected ? _self.clockSkewDetected : clockSkewDetected // ignore: cast_nullable_to_non_nullable
as bool,replayed: null == replayed ? _self.replayed : replayed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncAppliedDtoCopyWith<$Res> get applied {
  
  return $SyncAppliedDtoCopyWith<$Res>(_self.applied, (value) {
    return _then(_self.copyWith(applied: value));
  });
}/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncServerChangesDtoCopyWith<$Res> get serverChanges {
  
  return $SyncServerChangesDtoCopyWith<$Res>(_self.serverChanges, (value) {
    return _then(_self.copyWith(serverChanges: value));
  });
}
}


/// Adds pattern-matching-related methods to [SyncStateResponseDto].
extension SyncStateResponseDtoPatterns on SyncStateResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncStateResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncStateResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncStateResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncStateResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncStateResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncStateResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  DateTime serverTime, @JsonKey(name: 'next_sync_token')  int nextSyncToken,  SyncAppliedDto applied,  List<SyncConflictDto> conflicts, @JsonKey(name: 'server_changes')  SyncServerChangesDto serverChanges, @JsonKey(name: 'has_more')  bool hasMore, @JsonKey(name: 'clock_skew_detected')  bool clockSkewDetected,  bool replayed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncStateResponseDto() when $default != null:
return $default(_that.serverTime,_that.nextSyncToken,_that.applied,_that.conflicts,_that.serverChanges,_that.hasMore,_that.clockSkewDetected,_that.replayed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  DateTime serverTime, @JsonKey(name: 'next_sync_token')  int nextSyncToken,  SyncAppliedDto applied,  List<SyncConflictDto> conflicts, @JsonKey(name: 'server_changes')  SyncServerChangesDto serverChanges, @JsonKey(name: 'has_more')  bool hasMore, @JsonKey(name: 'clock_skew_detected')  bool clockSkewDetected,  bool replayed)  $default,) {final _that = this;
switch (_that) {
case _SyncStateResponseDto():
return $default(_that.serverTime,_that.nextSyncToken,_that.applied,_that.conflicts,_that.serverChanges,_that.hasMore,_that.clockSkewDetected,_that.replayed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'server_time')  DateTime serverTime, @JsonKey(name: 'next_sync_token')  int nextSyncToken,  SyncAppliedDto applied,  List<SyncConflictDto> conflicts, @JsonKey(name: 'server_changes')  SyncServerChangesDto serverChanges, @JsonKey(name: 'has_more')  bool hasMore, @JsonKey(name: 'clock_skew_detected')  bool clockSkewDetected,  bool replayed)?  $default,) {final _that = this;
switch (_that) {
case _SyncStateResponseDto() when $default != null:
return $default(_that.serverTime,_that.nextSyncToken,_that.applied,_that.conflicts,_that.serverChanges,_that.hasMore,_that.clockSkewDetected,_that.replayed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncStateResponseDto implements SyncStateResponseDto {
  const _SyncStateResponseDto({@JsonKey(name: 'server_time') required this.serverTime, @JsonKey(name: 'next_sync_token') required this.nextSyncToken, required this.applied,  List<SyncConflictDto> conflicts = const [], @JsonKey(name: 'server_changes') required this.serverChanges, @JsonKey(name: 'has_more') this.hasMore = false, @JsonKey(name: 'clock_skew_detected') this.clockSkewDetected = false, this.replayed = false}): _conflicts = conflicts;
  factory _SyncStateResponseDto.fromJson(Map<String, dynamic> json) => _$SyncStateResponseDtoFromJson(json);

@override@JsonKey(name: 'server_time') final  DateTime serverTime;
@override@JsonKey(name: 'next_sync_token') final  int nextSyncToken;
@override final  SyncAppliedDto applied;
 final  List<SyncConflictDto> _conflicts;
@override@JsonKey() List<SyncConflictDto> get conflicts {
  if (_conflicts is EqualUnmodifiableListView) return _conflicts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conflicts);
}

@override@JsonKey(name: 'server_changes') final  SyncServerChangesDto serverChanges;
@override@JsonKey(name: 'has_more') final  bool hasMore;
@override@JsonKey(name: 'clock_skew_detected') final  bool clockSkewDetected;
@override@JsonKey() final  bool replayed;

/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncStateResponseDtoCopyWith<_SyncStateResponseDto> get copyWith => __$SyncStateResponseDtoCopyWithImpl<_SyncStateResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncStateResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncStateResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.nextSyncToken, nextSyncToken) || other.nextSyncToken == nextSyncToken)&&(identical(other.applied, applied) || other.applied == applied)&&const DeepCollectionEquality().equals(other.conflicts, _conflicts)&&(identical(other.serverChanges, serverChanges) || other.serverChanges == serverChanges)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.clockSkewDetected, clockSkewDetected) || other.clockSkewDetected == clockSkewDetected)&&(identical(other.replayed, replayed) || other.replayed == replayed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverTime,nextSyncToken,applied,const DeepCollectionEquality().hash(_conflicts),serverChanges,hasMore,clockSkewDetected,replayed);
}

@override
String toString() {
    return 'SyncStateResponseDto(serverTime: $serverTime, nextSyncToken: $nextSyncToken, applied: $applied, conflicts: $conflicts, serverChanges: $serverChanges, hasMore: $hasMore, clockSkewDetected: $clockSkewDetected, replayed: $replayed)';
}


}

/// @nodoc
abstract mixin class _$SyncStateResponseDtoCopyWith<$Res> implements $SyncStateResponseDtoCopyWith<$Res> {
  factory _$SyncStateResponseDtoCopyWith(_SyncStateResponseDto value, $Res Function(_SyncStateResponseDto) _then) = __$SyncStateResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'server_time') DateTime serverTime,@JsonKey(name: 'next_sync_token') int nextSyncToken, SyncAppliedDto applied, List<SyncConflictDto> conflicts,@JsonKey(name: 'server_changes') SyncServerChangesDto serverChanges,@JsonKey(name: 'has_more') bool hasMore,@JsonKey(name: 'clock_skew_detected') bool clockSkewDetected, bool replayed
});


@override $SyncAppliedDtoCopyWith<$Res> get applied;@override $SyncServerChangesDtoCopyWith<$Res> get serverChanges;

}
/// @nodoc
class __$SyncStateResponseDtoCopyWithImpl<$Res>
    implements _$SyncStateResponseDtoCopyWith<$Res> {
  __$SyncStateResponseDtoCopyWithImpl(this._self, this._then);

  final _SyncStateResponseDto _self;
  final $Res Function(_SyncStateResponseDto) _then;

/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? nextSyncToken = null,Object? applied = null,Object? conflicts = null,Object? serverChanges = null,Object? hasMore = null,Object? clockSkewDetected = null,Object? replayed = null,}) {
  return _then(_SyncStateResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,nextSyncToken: null == nextSyncToken ? _self.nextSyncToken : nextSyncToken // ignore: cast_nullable_to_non_nullable
as int,applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as SyncAppliedDto,conflicts: null == conflicts ? _self._conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<SyncConflictDto>,serverChanges: null == serverChanges ? _self.serverChanges : serverChanges // ignore: cast_nullable_to_non_nullable
as SyncServerChangesDto,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,clockSkewDetected: null == clockSkewDetected ? _self.clockSkewDetected : clockSkewDetected // ignore: cast_nullable_to_non_nullable
as bool,replayed: null == replayed ? _self.replayed : replayed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncAppliedDtoCopyWith<$Res> get applied {
  
  return $SyncAppliedDtoCopyWith<$Res>(_self.applied, (value) {
    return _then(_self.copyWith(applied: value));
  });
}/// Create a copy of SyncStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncServerChangesDtoCopyWith<$Res> get serverChanges {
  
  return $SyncServerChangesDtoCopyWith<$Res>(_self.serverChanges, (value) {
    return _then(_self.copyWith(serverChanges: value));
  });
}
}


/// @nodoc
mixin _$SyncDeltaResponseDto {

@JsonKey(name: 'server_time') DateTime get serverTime;@JsonKey(name: 'next_sync_token') int get nextSyncToken; SyncServerChangesDto get changes;@JsonKey(name: 'has_more') bool get hasMore;
/// Create a copy of SyncDeltaResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncDeltaResponseDtoCopyWith<SyncDeltaResponseDto> get copyWith => _$SyncDeltaResponseDtoCopyWithImpl<SyncDeltaResponseDto>(this as SyncDeltaResponseDto, _$identity);

  /// Serializes this SyncDeltaResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncDeltaResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncDeltaResponseDto&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&(identical(other.nextSyncToken, _this.nextSyncToken) || other.nextSyncToken == _this.nextSyncToken)&&(identical(other.changes, _this.changes) || other.changes == _this.changes)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncDeltaResponseDto;
  return Object.hash(runtimeType,_this.serverTime,_this.nextSyncToken,_this.changes,_this.hasMore);
}

@override
String toString() {
  final _this = this as SyncDeltaResponseDto;
  return 'SyncDeltaResponseDto(serverTime: ${_this.serverTime}, nextSyncToken: ${_this.nextSyncToken}, changes: ${_this.changes}, hasMore: ${_this.hasMore})';
}


}

/// @nodoc
abstract mixin class $SyncDeltaResponseDtoCopyWith<$Res>  {
  factory $SyncDeltaResponseDtoCopyWith(SyncDeltaResponseDto value, $Res Function(SyncDeltaResponseDto) _then) = _$SyncDeltaResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'server_time') DateTime serverTime,@JsonKey(name: 'next_sync_token') int nextSyncToken, SyncServerChangesDto changes,@JsonKey(name: 'has_more') bool hasMore
});


$SyncServerChangesDtoCopyWith<$Res> get changes;

}
/// @nodoc
class _$SyncDeltaResponseDtoCopyWithImpl<$Res>
    implements $SyncDeltaResponseDtoCopyWith<$Res> {
  _$SyncDeltaResponseDtoCopyWithImpl(this._self, this._then);

  final SyncDeltaResponseDto _self;
  final $Res Function(SyncDeltaResponseDto) _then;

/// Create a copy of SyncDeltaResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? nextSyncToken = null,Object? changes = null,Object? hasMore = null,}) {
  return _then(SyncDeltaResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,nextSyncToken: null == nextSyncToken ? _self.nextSyncToken : nextSyncToken // ignore: cast_nullable_to_non_nullable
as int,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as SyncServerChangesDto,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SyncDeltaResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncServerChangesDtoCopyWith<$Res> get changes {
  
  return $SyncServerChangesDtoCopyWith<$Res>(_self.changes, (value) {
    return _then(_self.copyWith(changes: value));
  });
}
}


/// Adds pattern-matching-related methods to [SyncDeltaResponseDto].
extension SyncDeltaResponseDtoPatterns on SyncDeltaResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncDeltaResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncDeltaResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncDeltaResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncDeltaResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncDeltaResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncDeltaResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  DateTime serverTime, @JsonKey(name: 'next_sync_token')  int nextSyncToken,  SyncServerChangesDto changes, @JsonKey(name: 'has_more')  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncDeltaResponseDto() when $default != null:
return $default(_that.serverTime,_that.nextSyncToken,_that.changes,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  DateTime serverTime, @JsonKey(name: 'next_sync_token')  int nextSyncToken,  SyncServerChangesDto changes, @JsonKey(name: 'has_more')  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _SyncDeltaResponseDto():
return $default(_that.serverTime,_that.nextSyncToken,_that.changes,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'server_time')  DateTime serverTime, @JsonKey(name: 'next_sync_token')  int nextSyncToken,  SyncServerChangesDto changes, @JsonKey(name: 'has_more')  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _SyncDeltaResponseDto() when $default != null:
return $default(_that.serverTime,_that.nextSyncToken,_that.changes,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncDeltaResponseDto implements SyncDeltaResponseDto {
  const _SyncDeltaResponseDto({@JsonKey(name: 'server_time') required this.serverTime, @JsonKey(name: 'next_sync_token') required this.nextSyncToken, required this.changes, @JsonKey(name: 'has_more') this.hasMore = false});
  factory _SyncDeltaResponseDto.fromJson(Map<String, dynamic> json) => _$SyncDeltaResponseDtoFromJson(json);

@override@JsonKey(name: 'server_time') final  DateTime serverTime;
@override@JsonKey(name: 'next_sync_token') final  int nextSyncToken;
@override final  SyncServerChangesDto changes;
@override@JsonKey(name: 'has_more') final  bool hasMore;

/// Create a copy of SyncDeltaResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncDeltaResponseDtoCopyWith<_SyncDeltaResponseDto> get copyWith => __$SyncDeltaResponseDtoCopyWithImpl<_SyncDeltaResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncDeltaResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncDeltaResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.nextSyncToken, nextSyncToken) || other.nextSyncToken == nextSyncToken)&&(identical(other.changes, changes) || other.changes == changes)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverTime,nextSyncToken,changes,hasMore);
}

@override
String toString() {
    return 'SyncDeltaResponseDto(serverTime: $serverTime, nextSyncToken: $nextSyncToken, changes: $changes, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$SyncDeltaResponseDtoCopyWith<$Res> implements $SyncDeltaResponseDtoCopyWith<$Res> {
  factory _$SyncDeltaResponseDtoCopyWith(_SyncDeltaResponseDto value, $Res Function(_SyncDeltaResponseDto) _then) = __$SyncDeltaResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'server_time') DateTime serverTime,@JsonKey(name: 'next_sync_token') int nextSyncToken, SyncServerChangesDto changes,@JsonKey(name: 'has_more') bool hasMore
});


@override $SyncServerChangesDtoCopyWith<$Res> get changes;

}
/// @nodoc
class __$SyncDeltaResponseDtoCopyWithImpl<$Res>
    implements _$SyncDeltaResponseDtoCopyWith<$Res> {
  __$SyncDeltaResponseDtoCopyWithImpl(this._self, this._then);

  final _SyncDeltaResponseDto _self;
  final $Res Function(_SyncDeltaResponseDto) _then;

/// Create a copy of SyncDeltaResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? nextSyncToken = null,Object? changes = null,Object? hasMore = null,}) {
  return _then(_SyncDeltaResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,nextSyncToken: null == nextSyncToken ? _self.nextSyncToken : nextSyncToken // ignore: cast_nullable_to_non_nullable
as int,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as SyncServerChangesDto,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SyncDeltaResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncServerChangesDtoCopyWith<$Res> get changes {
  
  return $SyncServerChangesDtoCopyWith<$Res>(_self.changes, (value) {
    return _then(_self.copyWith(changes: value));
  });
}
}

// dart format on
