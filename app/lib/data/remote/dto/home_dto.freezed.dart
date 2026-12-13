// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeSectionDto {

 String get key; String get title; List<AnimeCardDto> get items;
/// Create a copy of HomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeSectionDtoCopyWith<HomeSectionDto> get copyWith => _$HomeSectionDtoCopyWithImpl<HomeSectionDto>(this as HomeSectionDto, _$identity);

  /// Serializes this HomeSectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeSectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeSectionDto&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeSectionDto;
  return Object.hash(runtimeType,_this.key,_this.title,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as HomeSectionDto;
  return 'HomeSectionDto(key: ${_this.key}, title: ${_this.title}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $HomeSectionDtoCopyWith<$Res>  {
  factory $HomeSectionDtoCopyWith(HomeSectionDto value, $Res Function(HomeSectionDto) _then) = _$HomeSectionDtoCopyWithImpl;
@useResult
$Res call({
 String key, String title, List<AnimeCardDto> items
});




}
/// @nodoc
class _$HomeSectionDtoCopyWithImpl<$Res>
    implements $HomeSectionDtoCopyWith<$Res> {
  _$HomeSectionDtoCopyWithImpl(this._self, this._then);

  final HomeSectionDto _self;
  final $Res Function(HomeSectionDto) _then;

/// Create a copy of HomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? title = null,Object? items = null,}) {
  return _then(HomeSectionDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AnimeCardDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeSectionDto].
extension HomeSectionDtoPatterns on HomeSectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeSectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeSectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeSectionDto value)  $default,){
final _that = this;
switch (_that) {
case _HomeSectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeSectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _HomeSectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String title,  List<AnimeCardDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeSectionDto() when $default != null:
return $default(_that.key,_that.title,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String title,  List<AnimeCardDto> items)  $default,) {final _that = this;
switch (_that) {
case _HomeSectionDto():
return $default(_that.key,_that.title,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String title,  List<AnimeCardDto> items)?  $default,) {final _that = this;
switch (_that) {
case _HomeSectionDto() when $default != null:
return $default(_that.key,_that.title,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeSectionDto implements HomeSectionDto {
  const _HomeSectionDto({required this.key, required this.title,  List<AnimeCardDto> items = const []}): _items = items;
  factory _HomeSectionDto.fromJson(Map<String, dynamic> json) => _$HomeSectionDtoFromJson(json);

@override final  String key;
@override final  String title;
 final  List<AnimeCardDto> _items;
@override@JsonKey() List<AnimeCardDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of HomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeSectionDtoCopyWith<_HomeSectionDto> get copyWith => __$HomeSectionDtoCopyWithImpl<_HomeSectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeSectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeSectionDto&&(identical(other.key, key) || other.key == key)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,title,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'HomeSectionDto(key: $key, title: $title, items: $items)';
}


}

/// @nodoc
abstract mixin class _$HomeSectionDtoCopyWith<$Res> implements $HomeSectionDtoCopyWith<$Res> {
  factory _$HomeSectionDtoCopyWith(_HomeSectionDto value, $Res Function(_HomeSectionDto) _then) = __$HomeSectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String key, String title, List<AnimeCardDto> items
});




}
/// @nodoc
class __$HomeSectionDtoCopyWithImpl<$Res>
    implements _$HomeSectionDtoCopyWith<$Res> {
  __$HomeSectionDtoCopyWithImpl(this._self, this._then);

  final _HomeSectionDto _self;
  final $Res Function(_HomeSectionDto) _then;

/// Create a copy of HomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? title = null,Object? items = null,}) {
  return _then(_HomeSectionDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AnimeCardDto>,
  ));
}


}


/// @nodoc
mixin _$HomeResponseDto {

@JsonKey(name: 'generated_at') DateTime get generatedAt;@JsonKey(name: 'season_year') int get seasonYear;@JsonKey(name: 'season_name') String get seasonName; List<HomeSectionDto> get sections;
/// Create a copy of HomeResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeResponseDtoCopyWith<HomeResponseDto> get copyWith => _$HomeResponseDtoCopyWithImpl<HomeResponseDto>(this as HomeResponseDto, _$identity);

  /// Serializes this HomeResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeResponseDto&&(identical(other.generatedAt, _this.generatedAt) || other.generatedAt == _this.generatedAt)&&(identical(other.seasonYear, _this.seasonYear) || other.seasonYear == _this.seasonYear)&&(identical(other.seasonName, _this.seasonName) || other.seasonName == _this.seasonName)&&const DeepCollectionEquality().equals(other.sections, _this.sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeResponseDto;
  return Object.hash(runtimeType,_this.generatedAt,_this.seasonYear,_this.seasonName,const DeepCollectionEquality().hash(_this.sections));
}

@override
String toString() {
  final _this = this as HomeResponseDto;
  return 'HomeResponseDto(generatedAt: ${_this.generatedAt}, seasonYear: ${_this.seasonYear}, seasonName: ${_this.seasonName}, sections: ${_this.sections})';
}


}

/// @nodoc
abstract mixin class $HomeResponseDtoCopyWith<$Res>  {
  factory $HomeResponseDtoCopyWith(HomeResponseDto value, $Res Function(HomeResponseDto) _then) = _$HomeResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'generated_at') DateTime generatedAt,@JsonKey(name: 'season_year') int seasonYear,@JsonKey(name: 'season_name') String seasonName, List<HomeSectionDto> sections
});




}
/// @nodoc
class _$HomeResponseDtoCopyWithImpl<$Res>
    implements $HomeResponseDtoCopyWith<$Res> {
  _$HomeResponseDtoCopyWithImpl(this._self, this._then);

  final HomeResponseDto _self;
  final $Res Function(HomeResponseDto) _then;

/// Create a copy of HomeResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? generatedAt = null,Object? seasonYear = null,Object? seasonName = null,Object? sections = null,}) {
  return _then(HomeResponseDto(
generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,seasonYear: null == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int,seasonName: null == seasonName ? _self.seasonName : seasonName // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<HomeSectionDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeResponseDto].
extension HomeResponseDtoPatterns on HomeResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _HomeResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _HomeResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'generated_at')  DateTime generatedAt, @JsonKey(name: 'season_year')  int seasonYear, @JsonKey(name: 'season_name')  String seasonName,  List<HomeSectionDto> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeResponseDto() when $default != null:
return $default(_that.generatedAt,_that.seasonYear,_that.seasonName,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'generated_at')  DateTime generatedAt, @JsonKey(name: 'season_year')  int seasonYear, @JsonKey(name: 'season_name')  String seasonName,  List<HomeSectionDto> sections)  $default,) {final _that = this;
switch (_that) {
case _HomeResponseDto():
return $default(_that.generatedAt,_that.seasonYear,_that.seasonName,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'generated_at')  DateTime generatedAt, @JsonKey(name: 'season_year')  int seasonYear, @JsonKey(name: 'season_name')  String seasonName,  List<HomeSectionDto> sections)?  $default,) {final _that = this;
switch (_that) {
case _HomeResponseDto() when $default != null:
return $default(_that.generatedAt,_that.seasonYear,_that.seasonName,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeResponseDto implements HomeResponseDto {
  const _HomeResponseDto({@JsonKey(name: 'generated_at') required this.generatedAt, @JsonKey(name: 'season_year') required this.seasonYear, @JsonKey(name: 'season_name') required this.seasonName,  List<HomeSectionDto> sections = const []}): _sections = sections;
  factory _HomeResponseDto.fromJson(Map<String, dynamic> json) => _$HomeResponseDtoFromJson(json);

@override@JsonKey(name: 'generated_at') final  DateTime generatedAt;
@override@JsonKey(name: 'season_year') final  int seasonYear;
@override@JsonKey(name: 'season_name') final  String seasonName;
 final  List<HomeSectionDto> _sections;
@override@JsonKey() List<HomeSectionDto> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of HomeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeResponseDtoCopyWith<_HomeResponseDto> get copyWith => __$HomeResponseDtoCopyWithImpl<_HomeResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeResponseDto&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&(identical(other.seasonYear, seasonYear) || other.seasonYear == seasonYear)&&(identical(other.seasonName, seasonName) || other.seasonName == seasonName)&&const DeepCollectionEquality().equals(other.sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,generatedAt,seasonYear,seasonName,const DeepCollectionEquality().hash(_sections));
}

@override
String toString() {
    return 'HomeResponseDto(generatedAt: $generatedAt, seasonYear: $seasonYear, seasonName: $seasonName, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$HomeResponseDtoCopyWith<$Res> implements $HomeResponseDtoCopyWith<$Res> {
  factory _$HomeResponseDtoCopyWith(_HomeResponseDto value, $Res Function(_HomeResponseDto) _then) = __$HomeResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'generated_at') DateTime generatedAt,@JsonKey(name: 'season_year') int seasonYear,@JsonKey(name: 'season_name') String seasonName, List<HomeSectionDto> sections
});




}
/// @nodoc
class __$HomeResponseDtoCopyWithImpl<$Res>
    implements _$HomeResponseDtoCopyWith<$Res> {
  __$HomeResponseDtoCopyWithImpl(this._self, this._then);

  final _HomeResponseDto _self;
  final $Res Function(_HomeResponseDto) _then;

/// Create a copy of HomeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? generatedAt = null,Object? seasonYear = null,Object? seasonName = null,Object? sections = null,}) {
  return _then(_HomeResponseDto(
generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,seasonYear: null == seasonYear ? _self.seasonYear : seasonYear // ignore: cast_nullable_to_non_nullable
as int,seasonName: null == seasonName ? _self.seasonName : seasonName // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<HomeSectionDto>,
  ));
}


}

// dart format on
