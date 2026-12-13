// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OnboardingRequestDto {

@JsonKey(name: 'preferred_langs') List<String> get preferredLangs;@JsonKey(name: 'preferred_resolutions') List<String> get preferredResolutions;@JsonKey(name: 'data_saver') bool get dataSaver;
/// Create a copy of OnboardingRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingRequestDtoCopyWith<OnboardingRequestDto> get copyWith => _$OnboardingRequestDtoCopyWithImpl<OnboardingRequestDto>(this as OnboardingRequestDto, _$identity);

  /// Serializes this OnboardingRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OnboardingRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingRequestDto&&const DeepCollectionEquality().equals(other.preferredLangs, _this.preferredLangs)&&const DeepCollectionEquality().equals(other.preferredResolutions, _this.preferredResolutions)&&(identical(other.dataSaver, _this.dataSaver) || other.dataSaver == _this.dataSaver));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OnboardingRequestDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.preferredLangs),const DeepCollectionEquality().hash(_this.preferredResolutions),_this.dataSaver);
}

@override
String toString() {
  final _this = this as OnboardingRequestDto;
  return 'OnboardingRequestDto(preferredLangs: ${_this.preferredLangs}, preferredResolutions: ${_this.preferredResolutions}, dataSaver: ${_this.dataSaver})';
}


}

/// @nodoc
abstract mixin class $OnboardingRequestDtoCopyWith<$Res>  {
  factory $OnboardingRequestDtoCopyWith(OnboardingRequestDto value, $Res Function(OnboardingRequestDto) _then) = _$OnboardingRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'preferred_langs') List<String> preferredLangs,@JsonKey(name: 'preferred_resolutions') List<String> preferredResolutions,@JsonKey(name: 'data_saver') bool dataSaver
});




}
/// @nodoc
class _$OnboardingRequestDtoCopyWithImpl<$Res>
    implements $OnboardingRequestDtoCopyWith<$Res> {
  _$OnboardingRequestDtoCopyWithImpl(this._self, this._then);

  final OnboardingRequestDto _self;
  final $Res Function(OnboardingRequestDto) _then;

/// Create a copy of OnboardingRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preferredLangs = null,Object? preferredResolutions = null,Object? dataSaver = null,}) {
  return _then(OnboardingRequestDto(
preferredLangs: null == preferredLangs ? _self.preferredLangs : preferredLangs // ignore: cast_nullable_to_non_nullable
as List<String>,preferredResolutions: null == preferredResolutions ? _self.preferredResolutions : preferredResolutions // ignore: cast_nullable_to_non_nullable
as List<String>,dataSaver: null == dataSaver ? _self.dataSaver : dataSaver // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingRequestDto].
extension OnboardingRequestDtoPatterns on OnboardingRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'preferred_langs')  List<String> preferredLangs, @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions, @JsonKey(name: 'data_saver')  bool dataSaver)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingRequestDto() when $default != null:
return $default(_that.preferredLangs,_that.preferredResolutions,_that.dataSaver);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'preferred_langs')  List<String> preferredLangs, @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions, @JsonKey(name: 'data_saver')  bool dataSaver)  $default,) {final _that = this;
switch (_that) {
case _OnboardingRequestDto():
return $default(_that.preferredLangs,_that.preferredResolutions,_that.dataSaver);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'preferred_langs')  List<String> preferredLangs, @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions, @JsonKey(name: 'data_saver')  bool dataSaver)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingRequestDto() when $default != null:
return $default(_that.preferredLangs,_that.preferredResolutions,_that.dataSaver);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OnboardingRequestDto implements OnboardingRequestDto {
  const _OnboardingRequestDto({@JsonKey(name: 'preferred_langs')  List<String> preferredLangs = const ['vostfr', 'vf'], @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions = const ['1080p', '720p'], @JsonKey(name: 'data_saver') this.dataSaver = false}): _preferredLangs = preferredLangs,_preferredResolutions = preferredResolutions;
  factory _OnboardingRequestDto.fromJson(Map<String, dynamic> json) => _$OnboardingRequestDtoFromJson(json);

 final  List<String> _preferredLangs;
@override@JsonKey(name: 'preferred_langs') List<String> get preferredLangs {
  if (_preferredLangs is EqualUnmodifiableListView) return _preferredLangs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preferredLangs);
}

 final  List<String> _preferredResolutions;
@override@JsonKey(name: 'preferred_resolutions') List<String> get preferredResolutions {
  if (_preferredResolutions is EqualUnmodifiableListView) return _preferredResolutions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preferredResolutions);
}

@override@JsonKey(name: 'data_saver') final  bool dataSaver;

/// Create a copy of OnboardingRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingRequestDtoCopyWith<_OnboardingRequestDto> get copyWith => __$OnboardingRequestDtoCopyWithImpl<_OnboardingRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OnboardingRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingRequestDto&&const DeepCollectionEquality().equals(other.preferredLangs, _preferredLangs)&&const DeepCollectionEquality().equals(other.preferredResolutions, _preferredResolutions)&&(identical(other.dataSaver, dataSaver) || other.dataSaver == dataSaver));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_preferredLangs),const DeepCollectionEquality().hash(_preferredResolutions),dataSaver);
}

@override
String toString() {
    return 'OnboardingRequestDto(preferredLangs: $preferredLangs, preferredResolutions: $preferredResolutions, dataSaver: $dataSaver)';
}


}

/// @nodoc
abstract mixin class _$OnboardingRequestDtoCopyWith<$Res> implements $OnboardingRequestDtoCopyWith<$Res> {
  factory _$OnboardingRequestDtoCopyWith(_OnboardingRequestDto value, $Res Function(_OnboardingRequestDto) _then) = __$OnboardingRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'preferred_langs') List<String> preferredLangs,@JsonKey(name: 'preferred_resolutions') List<String> preferredResolutions,@JsonKey(name: 'data_saver') bool dataSaver
});




}
/// @nodoc
class __$OnboardingRequestDtoCopyWithImpl<$Res>
    implements _$OnboardingRequestDtoCopyWith<$Res> {
  __$OnboardingRequestDtoCopyWithImpl(this._self, this._then);

  final _OnboardingRequestDto _self;
  final $Res Function(_OnboardingRequestDto) _then;

/// Create a copy of OnboardingRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preferredLangs = null,Object? preferredResolutions = null,Object? dataSaver = null,}) {
  return _then(_OnboardingRequestDto(
preferredLangs: null == preferredLangs ? _self._preferredLangs : preferredLangs // ignore: cast_nullable_to_non_nullable
as List<String>,preferredResolutions: null == preferredResolutions ? _self._preferredResolutions : preferredResolutions // ignore: cast_nullable_to_non_nullable
as List<String>,dataSaver: null == dataSaver ? _self.dataSaver : dataSaver // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PreferencesDto {

@JsonKey(name: 'preferred_langs') List<String> get preferredLangs;@JsonKey(name: 'preferred_resolutions') List<String> get preferredResolutions;@JsonKey(name: 'preferred_codecs') List<String> get preferredCodecs;@JsonKey(name: 'max_file_size_mb') int? get maxFileSizeMb;@JsonKey(name: 'min_seeders') int get minSeeders;@JsonKey(name: 'data_saver') bool get dataSaver;@JsonKey(name: 'prefer_multi_audio') bool get preferMultiAudio;@JsonKey(name: 'onboarding_completed') bool get onboardingCompleted;
/// Create a copy of PreferencesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreferencesDtoCopyWith<PreferencesDto> get copyWith => _$PreferencesDtoCopyWithImpl<PreferencesDto>(this as PreferencesDto, _$identity);

  /// Serializes this PreferencesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PreferencesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreferencesDto&&const DeepCollectionEquality().equals(other.preferredLangs, _this.preferredLangs)&&const DeepCollectionEquality().equals(other.preferredResolutions, _this.preferredResolutions)&&const DeepCollectionEquality().equals(other.preferredCodecs, _this.preferredCodecs)&&(identical(other.maxFileSizeMb, _this.maxFileSizeMb) || other.maxFileSizeMb == _this.maxFileSizeMb)&&(identical(other.minSeeders, _this.minSeeders) || other.minSeeders == _this.minSeeders)&&(identical(other.dataSaver, _this.dataSaver) || other.dataSaver == _this.dataSaver)&&(identical(other.preferMultiAudio, _this.preferMultiAudio) || other.preferMultiAudio == _this.preferMultiAudio)&&(identical(other.onboardingCompleted, _this.onboardingCompleted) || other.onboardingCompleted == _this.onboardingCompleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PreferencesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.preferredLangs),const DeepCollectionEquality().hash(_this.preferredResolutions),const DeepCollectionEquality().hash(_this.preferredCodecs),_this.maxFileSizeMb,_this.minSeeders,_this.dataSaver,_this.preferMultiAudio,_this.onboardingCompleted);
}

@override
String toString() {
  final _this = this as PreferencesDto;
  return 'PreferencesDto(preferredLangs: ${_this.preferredLangs}, preferredResolutions: ${_this.preferredResolutions}, preferredCodecs: ${_this.preferredCodecs}, maxFileSizeMb: ${_this.maxFileSizeMb}, minSeeders: ${_this.minSeeders}, dataSaver: ${_this.dataSaver}, preferMultiAudio: ${_this.preferMultiAudio}, onboardingCompleted: ${_this.onboardingCompleted})';
}


}

/// @nodoc
abstract mixin class $PreferencesDtoCopyWith<$Res>  {
  factory $PreferencesDtoCopyWith(PreferencesDto value, $Res Function(PreferencesDto) _then) = _$PreferencesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'preferred_langs') List<String> preferredLangs,@JsonKey(name: 'preferred_resolutions') List<String> preferredResolutions,@JsonKey(name: 'preferred_codecs') List<String> preferredCodecs,@JsonKey(name: 'max_file_size_mb') int? maxFileSizeMb,@JsonKey(name: 'min_seeders') int minSeeders,@JsonKey(name: 'data_saver') bool dataSaver,@JsonKey(name: 'prefer_multi_audio') bool preferMultiAudio,@JsonKey(name: 'onboarding_completed') bool onboardingCompleted
});




}
/// @nodoc
class _$PreferencesDtoCopyWithImpl<$Res>
    implements $PreferencesDtoCopyWith<$Res> {
  _$PreferencesDtoCopyWithImpl(this._self, this._then);

  final PreferencesDto _self;
  final $Res Function(PreferencesDto) _then;

/// Create a copy of PreferencesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preferredLangs = null,Object? preferredResolutions = null,Object? preferredCodecs = null,Object? maxFileSizeMb = freezed,Object? minSeeders = null,Object? dataSaver = null,Object? preferMultiAudio = null,Object? onboardingCompleted = null,}) {
  return _then(PreferencesDto(
preferredLangs: null == preferredLangs ? _self.preferredLangs : preferredLangs // ignore: cast_nullable_to_non_nullable
as List<String>,preferredResolutions: null == preferredResolutions ? _self.preferredResolutions : preferredResolutions // ignore: cast_nullable_to_non_nullable
as List<String>,preferredCodecs: null == preferredCodecs ? _self.preferredCodecs : preferredCodecs // ignore: cast_nullable_to_non_nullable
as List<String>,maxFileSizeMb: freezed == maxFileSizeMb ? _self.maxFileSizeMb : maxFileSizeMb // ignore: cast_nullable_to_non_nullable
as int?,minSeeders: null == minSeeders ? _self.minSeeders : minSeeders // ignore: cast_nullable_to_non_nullable
as int,dataSaver: null == dataSaver ? _self.dataSaver : dataSaver // ignore: cast_nullable_to_non_nullable
as bool,preferMultiAudio: null == preferMultiAudio ? _self.preferMultiAudio : preferMultiAudio // ignore: cast_nullable_to_non_nullable
as bool,onboardingCompleted: null == onboardingCompleted ? _self.onboardingCompleted : onboardingCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PreferencesDto].
extension PreferencesDtoPatterns on PreferencesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreferencesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreferencesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreferencesDto value)  $default,){
final _that = this;
switch (_that) {
case _PreferencesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreferencesDto value)?  $default,){
final _that = this;
switch (_that) {
case _PreferencesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'preferred_langs')  List<String> preferredLangs, @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions, @JsonKey(name: 'preferred_codecs')  List<String> preferredCodecs, @JsonKey(name: 'max_file_size_mb')  int? maxFileSizeMb, @JsonKey(name: 'min_seeders')  int minSeeders, @JsonKey(name: 'data_saver')  bool dataSaver, @JsonKey(name: 'prefer_multi_audio')  bool preferMultiAudio, @JsonKey(name: 'onboarding_completed')  bool onboardingCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreferencesDto() when $default != null:
return $default(_that.preferredLangs,_that.preferredResolutions,_that.preferredCodecs,_that.maxFileSizeMb,_that.minSeeders,_that.dataSaver,_that.preferMultiAudio,_that.onboardingCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'preferred_langs')  List<String> preferredLangs, @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions, @JsonKey(name: 'preferred_codecs')  List<String> preferredCodecs, @JsonKey(name: 'max_file_size_mb')  int? maxFileSizeMb, @JsonKey(name: 'min_seeders')  int minSeeders, @JsonKey(name: 'data_saver')  bool dataSaver, @JsonKey(name: 'prefer_multi_audio')  bool preferMultiAudio, @JsonKey(name: 'onboarding_completed')  bool onboardingCompleted)  $default,) {final _that = this;
switch (_that) {
case _PreferencesDto():
return $default(_that.preferredLangs,_that.preferredResolutions,_that.preferredCodecs,_that.maxFileSizeMb,_that.minSeeders,_that.dataSaver,_that.preferMultiAudio,_that.onboardingCompleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'preferred_langs')  List<String> preferredLangs, @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions, @JsonKey(name: 'preferred_codecs')  List<String> preferredCodecs, @JsonKey(name: 'max_file_size_mb')  int? maxFileSizeMb, @JsonKey(name: 'min_seeders')  int minSeeders, @JsonKey(name: 'data_saver')  bool dataSaver, @JsonKey(name: 'prefer_multi_audio')  bool preferMultiAudio, @JsonKey(name: 'onboarding_completed')  bool onboardingCompleted)?  $default,) {final _that = this;
switch (_that) {
case _PreferencesDto() when $default != null:
return $default(_that.preferredLangs,_that.preferredResolutions,_that.preferredCodecs,_that.maxFileSizeMb,_that.minSeeders,_that.dataSaver,_that.preferMultiAudio,_that.onboardingCompleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PreferencesDto implements PreferencesDto {
  const _PreferencesDto({@JsonKey(name: 'preferred_langs')  List<String> preferredLangs = const [], @JsonKey(name: 'preferred_resolutions')  List<String> preferredResolutions = const [], @JsonKey(name: 'preferred_codecs')  List<String> preferredCodecs = const [], @JsonKey(name: 'max_file_size_mb') this.maxFileSizeMb, @JsonKey(name: 'min_seeders') this.minSeeders = 0, @JsonKey(name: 'data_saver') this.dataSaver = false, @JsonKey(name: 'prefer_multi_audio') this.preferMultiAudio = false, @JsonKey(name: 'onboarding_completed') this.onboardingCompleted = false}): _preferredLangs = preferredLangs,_preferredResolutions = preferredResolutions,_preferredCodecs = preferredCodecs;
  factory _PreferencesDto.fromJson(Map<String, dynamic> json) => _$PreferencesDtoFromJson(json);

 final  List<String> _preferredLangs;
@override@JsonKey(name: 'preferred_langs') List<String> get preferredLangs {
  if (_preferredLangs is EqualUnmodifiableListView) return _preferredLangs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preferredLangs);
}

 final  List<String> _preferredResolutions;
@override@JsonKey(name: 'preferred_resolutions') List<String> get preferredResolutions {
  if (_preferredResolutions is EqualUnmodifiableListView) return _preferredResolutions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preferredResolutions);
}

 final  List<String> _preferredCodecs;
@override@JsonKey(name: 'preferred_codecs') List<String> get preferredCodecs {
  if (_preferredCodecs is EqualUnmodifiableListView) return _preferredCodecs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preferredCodecs);
}

@override@JsonKey(name: 'max_file_size_mb') final  int? maxFileSizeMb;
@override@JsonKey(name: 'min_seeders') final  int minSeeders;
@override@JsonKey(name: 'data_saver') final  bool dataSaver;
@override@JsonKey(name: 'prefer_multi_audio') final  bool preferMultiAudio;
@override@JsonKey(name: 'onboarding_completed') final  bool onboardingCompleted;

/// Create a copy of PreferencesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreferencesDtoCopyWith<_PreferencesDto> get copyWith => __$PreferencesDtoCopyWithImpl<_PreferencesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreferencesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreferencesDto&&const DeepCollectionEquality().equals(other.preferredLangs, _preferredLangs)&&const DeepCollectionEquality().equals(other.preferredResolutions, _preferredResolutions)&&const DeepCollectionEquality().equals(other.preferredCodecs, _preferredCodecs)&&(identical(other.maxFileSizeMb, maxFileSizeMb) || other.maxFileSizeMb == maxFileSizeMb)&&(identical(other.minSeeders, minSeeders) || other.minSeeders == minSeeders)&&(identical(other.dataSaver, dataSaver) || other.dataSaver == dataSaver)&&(identical(other.preferMultiAudio, preferMultiAudio) || other.preferMultiAudio == preferMultiAudio)&&(identical(other.onboardingCompleted, onboardingCompleted) || other.onboardingCompleted == onboardingCompleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_preferredLangs),const DeepCollectionEquality().hash(_preferredResolutions),const DeepCollectionEquality().hash(_preferredCodecs),maxFileSizeMb,minSeeders,dataSaver,preferMultiAudio,onboardingCompleted);
}

@override
String toString() {
    return 'PreferencesDto(preferredLangs: $preferredLangs, preferredResolutions: $preferredResolutions, preferredCodecs: $preferredCodecs, maxFileSizeMb: $maxFileSizeMb, minSeeders: $minSeeders, dataSaver: $dataSaver, preferMultiAudio: $preferMultiAudio, onboardingCompleted: $onboardingCompleted)';
}


}

/// @nodoc
abstract mixin class _$PreferencesDtoCopyWith<$Res> implements $PreferencesDtoCopyWith<$Res> {
  factory _$PreferencesDtoCopyWith(_PreferencesDto value, $Res Function(_PreferencesDto) _then) = __$PreferencesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'preferred_langs') List<String> preferredLangs,@JsonKey(name: 'preferred_resolutions') List<String> preferredResolutions,@JsonKey(name: 'preferred_codecs') List<String> preferredCodecs,@JsonKey(name: 'max_file_size_mb') int? maxFileSizeMb,@JsonKey(name: 'min_seeders') int minSeeders,@JsonKey(name: 'data_saver') bool dataSaver,@JsonKey(name: 'prefer_multi_audio') bool preferMultiAudio,@JsonKey(name: 'onboarding_completed') bool onboardingCompleted
});




}
/// @nodoc
class __$PreferencesDtoCopyWithImpl<$Res>
    implements _$PreferencesDtoCopyWith<$Res> {
  __$PreferencesDtoCopyWithImpl(this._self, this._then);

  final _PreferencesDto _self;
  final $Res Function(_PreferencesDto) _then;

/// Create a copy of PreferencesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preferredLangs = null,Object? preferredResolutions = null,Object? preferredCodecs = null,Object? maxFileSizeMb = freezed,Object? minSeeders = null,Object? dataSaver = null,Object? preferMultiAudio = null,Object? onboardingCompleted = null,}) {
  return _then(_PreferencesDto(
preferredLangs: null == preferredLangs ? _self._preferredLangs : preferredLangs // ignore: cast_nullable_to_non_nullable
as List<String>,preferredResolutions: null == preferredResolutions ? _self._preferredResolutions : preferredResolutions // ignore: cast_nullable_to_non_nullable
as List<String>,preferredCodecs: null == preferredCodecs ? _self._preferredCodecs : preferredCodecs // ignore: cast_nullable_to_non_nullable
as List<String>,maxFileSizeMb: freezed == maxFileSizeMb ? _self.maxFileSizeMb : maxFileSizeMb // ignore: cast_nullable_to_non_nullable
as int?,minSeeders: null == minSeeders ? _self.minSeeders : minSeeders // ignore: cast_nullable_to_non_nullable
as int,dataSaver: null == dataSaver ? _self.dataSaver : dataSaver // ignore: cast_nullable_to_non_nullable
as bool,preferMultiAudio: null == preferMultiAudio ? _self.preferMultiAudio : preferMultiAudio // ignore: cast_nullable_to_non_nullable
as bool,onboardingCompleted: null == onboardingCompleted ? _self.onboardingCompleted : onboardingCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$FeedPreviewRequestDto {

 String get url; int get limit;
/// Create a copy of FeedPreviewRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedPreviewRequestDtoCopyWith<FeedPreviewRequestDto> get copyWith => _$FeedPreviewRequestDtoCopyWithImpl<FeedPreviewRequestDto>(this as FeedPreviewRequestDto, _$identity);

  /// Serializes this FeedPreviewRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeedPreviewRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedPreviewRequestDto&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeedPreviewRequestDto;
  return Object.hash(runtimeType,_this.url,_this.limit);
}

@override
String toString() {
  final _this = this as FeedPreviewRequestDto;
  return 'FeedPreviewRequestDto(url: ${_this.url}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $FeedPreviewRequestDtoCopyWith<$Res>  {
  factory $FeedPreviewRequestDtoCopyWith(FeedPreviewRequestDto value, $Res Function(FeedPreviewRequestDto) _then) = _$FeedPreviewRequestDtoCopyWithImpl;
@useResult
$Res call({
 String url, int limit
});




}
/// @nodoc
class _$FeedPreviewRequestDtoCopyWithImpl<$Res>
    implements $FeedPreviewRequestDtoCopyWith<$Res> {
  _$FeedPreviewRequestDtoCopyWithImpl(this._self, this._then);

  final FeedPreviewRequestDto _self;
  final $Res Function(FeedPreviewRequestDto) _then;

/// Create a copy of FeedPreviewRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? limit = null,}) {
  return _then(FeedPreviewRequestDto(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedPreviewRequestDto].
extension FeedPreviewRequestDtoPatterns on FeedPreviewRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedPreviewRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedPreviewRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedPreviewRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _FeedPreviewRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedPreviewRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _FeedPreviewRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedPreviewRequestDto() when $default != null:
return $default(_that.url,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  int limit)  $default,) {final _that = this;
switch (_that) {
case _FeedPreviewRequestDto():
return $default(_that.url,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _FeedPreviewRequestDto() when $default != null:
return $default(_that.url,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedPreviewRequestDto implements FeedPreviewRequestDto {
  const _FeedPreviewRequestDto({required this.url, this.limit = 10});
  factory _FeedPreviewRequestDto.fromJson(Map<String, dynamic> json) => _$FeedPreviewRequestDtoFromJson(json);

@override final  String url;
@override@JsonKey() final  int limit;

/// Create a copy of FeedPreviewRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedPreviewRequestDtoCopyWith<_FeedPreviewRequestDto> get copyWith => __$FeedPreviewRequestDtoCopyWithImpl<_FeedPreviewRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedPreviewRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedPreviewRequestDto&&(identical(other.url, url) || other.url == url)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,limit);
}

@override
String toString() {
    return 'FeedPreviewRequestDto(url: $url, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$FeedPreviewRequestDtoCopyWith<$Res> implements $FeedPreviewRequestDtoCopyWith<$Res> {
  factory _$FeedPreviewRequestDtoCopyWith(_FeedPreviewRequestDto value, $Res Function(_FeedPreviewRequestDto) _then) = __$FeedPreviewRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String url, int limit
});




}
/// @nodoc
class __$FeedPreviewRequestDtoCopyWithImpl<$Res>
    implements _$FeedPreviewRequestDtoCopyWith<$Res> {
  __$FeedPreviewRequestDtoCopyWithImpl(this._self, this._then);

  final _FeedPreviewRequestDto _self;
  final $Res Function(_FeedPreviewRequestDto) _then;

/// Create a copy of FeedPreviewRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? limit = null,}) {
  return _then(_FeedPreviewRequestDto(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FeedPreviewRowDto {

@JsonKey(name: 'raw_title') String get rawTitle;@JsonKey(name: 'work_title') String get workTitle; int get season; int get episode; String get language; String get resolution; String get codec; bool get recognized; String get note;
/// Create a copy of FeedPreviewRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedPreviewRowDtoCopyWith<FeedPreviewRowDto> get copyWith => _$FeedPreviewRowDtoCopyWithImpl<FeedPreviewRowDto>(this as FeedPreviewRowDto, _$identity);

  /// Serializes this FeedPreviewRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeedPreviewRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedPreviewRowDto&&(identical(other.rawTitle, _this.rawTitle) || other.rawTitle == _this.rawTitle)&&(identical(other.workTitle, _this.workTitle) || other.workTitle == _this.workTitle)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.episode, _this.episode) || other.episode == _this.episode)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.resolution, _this.resolution) || other.resolution == _this.resolution)&&(identical(other.codec, _this.codec) || other.codec == _this.codec)&&(identical(other.recognized, _this.recognized) || other.recognized == _this.recognized)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeedPreviewRowDto;
  return Object.hash(runtimeType,_this.rawTitle,_this.workTitle,_this.season,_this.episode,_this.language,_this.resolution,_this.codec,_this.recognized,_this.note);
}

@override
String toString() {
  final _this = this as FeedPreviewRowDto;
  return 'FeedPreviewRowDto(rawTitle: ${_this.rawTitle}, workTitle: ${_this.workTitle}, season: ${_this.season}, episode: ${_this.episode}, language: ${_this.language}, resolution: ${_this.resolution}, codec: ${_this.codec}, recognized: ${_this.recognized}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $FeedPreviewRowDtoCopyWith<$Res>  {
  factory $FeedPreviewRowDtoCopyWith(FeedPreviewRowDto value, $Res Function(FeedPreviewRowDto) _then) = _$FeedPreviewRowDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'raw_title') String rawTitle,@JsonKey(name: 'work_title') String workTitle, int season, int episode, String language, String resolution, String codec, bool recognized, String note
});




}
/// @nodoc
class _$FeedPreviewRowDtoCopyWithImpl<$Res>
    implements $FeedPreviewRowDtoCopyWith<$Res> {
  _$FeedPreviewRowDtoCopyWithImpl(this._self, this._then);

  final FeedPreviewRowDto _self;
  final $Res Function(FeedPreviewRowDto) _then;

/// Create a copy of FeedPreviewRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rawTitle = null,Object? workTitle = null,Object? season = null,Object? episode = null,Object? language = null,Object? resolution = null,Object? codec = null,Object? recognized = null,Object? note = null,}) {
  return _then(FeedPreviewRowDto(
rawTitle: null == rawTitle ? _self.rawTitle : rawTitle // ignore: cast_nullable_to_non_nullable
as String,workTitle: null == workTitle ? _self.workTitle : workTitle // ignore: cast_nullable_to_non_nullable
as String,season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as int,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,resolution: null == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String,codec: null == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String,recognized: null == recognized ? _self.recognized : recognized // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedPreviewRowDto].
extension FeedPreviewRowDtoPatterns on FeedPreviewRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedPreviewRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedPreviewRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedPreviewRowDto value)  $default,){
final _that = this;
switch (_that) {
case _FeedPreviewRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedPreviewRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _FeedPreviewRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'raw_title')  String rawTitle, @JsonKey(name: 'work_title')  String workTitle,  int season,  int episode,  String language,  String resolution,  String codec,  bool recognized,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedPreviewRowDto() when $default != null:
return $default(_that.rawTitle,_that.workTitle,_that.season,_that.episode,_that.language,_that.resolution,_that.codec,_that.recognized,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'raw_title')  String rawTitle, @JsonKey(name: 'work_title')  String workTitle,  int season,  int episode,  String language,  String resolution,  String codec,  bool recognized,  String note)  $default,) {final _that = this;
switch (_that) {
case _FeedPreviewRowDto():
return $default(_that.rawTitle,_that.workTitle,_that.season,_that.episode,_that.language,_that.resolution,_that.codec,_that.recognized,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'raw_title')  String rawTitle, @JsonKey(name: 'work_title')  String workTitle,  int season,  int episode,  String language,  String resolution,  String codec,  bool recognized,  String note)?  $default,) {final _that = this;
switch (_that) {
case _FeedPreviewRowDto() when $default != null:
return $default(_that.rawTitle,_that.workTitle,_that.season,_that.episode,_that.language,_that.resolution,_that.codec,_that.recognized,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedPreviewRowDto implements FeedPreviewRowDto {
  const _FeedPreviewRowDto({@JsonKey(name: 'raw_title') required this.rawTitle, @JsonKey(name: 'work_title') required this.workTitle, required this.season, required this.episode, required this.language, required this.resolution, required this.codec, required this.recognized, this.note = ''});
  factory _FeedPreviewRowDto.fromJson(Map<String, dynamic> json) => _$FeedPreviewRowDtoFromJson(json);

@override@JsonKey(name: 'raw_title') final  String rawTitle;
@override@JsonKey(name: 'work_title') final  String workTitle;
@override final  int season;
@override final  int episode;
@override final  String language;
@override final  String resolution;
@override final  String codec;
@override final  bool recognized;
@override@JsonKey() final  String note;

/// Create a copy of FeedPreviewRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedPreviewRowDtoCopyWith<_FeedPreviewRowDto> get copyWith => __$FeedPreviewRowDtoCopyWithImpl<_FeedPreviewRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedPreviewRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedPreviewRowDto&&(identical(other.rawTitle, rawTitle) || other.rawTitle == rawTitle)&&(identical(other.workTitle, workTitle) || other.workTitle == workTitle)&&(identical(other.season, season) || other.season == season)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.language, language) || other.language == language)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.codec, codec) || other.codec == codec)&&(identical(other.recognized, recognized) || other.recognized == recognized)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rawTitle,workTitle,season,episode,language,resolution,codec,recognized,note);
}

@override
String toString() {
    return 'FeedPreviewRowDto(rawTitle: $rawTitle, workTitle: $workTitle, season: $season, episode: $episode, language: $language, resolution: $resolution, codec: $codec, recognized: $recognized, note: $note)';
}


}

/// @nodoc
abstract mixin class _$FeedPreviewRowDtoCopyWith<$Res> implements $FeedPreviewRowDtoCopyWith<$Res> {
  factory _$FeedPreviewRowDtoCopyWith(_FeedPreviewRowDto value, $Res Function(_FeedPreviewRowDto) _then) = __$FeedPreviewRowDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'raw_title') String rawTitle,@JsonKey(name: 'work_title') String workTitle, int season, int episode, String language, String resolution, String codec, bool recognized, String note
});




}
/// @nodoc
class __$FeedPreviewRowDtoCopyWithImpl<$Res>
    implements _$FeedPreviewRowDtoCopyWith<$Res> {
  __$FeedPreviewRowDtoCopyWithImpl(this._self, this._then);

  final _FeedPreviewRowDto _self;
  final $Res Function(_FeedPreviewRowDto) _then;

/// Create a copy of FeedPreviewRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rawTitle = null,Object? workTitle = null,Object? season = null,Object? episode = null,Object? language = null,Object? resolution = null,Object? codec = null,Object? recognized = null,Object? note = null,}) {
  return _then(_FeedPreviewRowDto(
rawTitle: null == rawTitle ? _self.rawTitle : rawTitle // ignore: cast_nullable_to_non_nullable
as String,workTitle: null == workTitle ? _self.workTitle : workTitle // ignore: cast_nullable_to_non_nullable
as String,season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as int,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,resolution: null == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String,codec: null == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String,recognized: null == recognized ? _self.recognized : recognized // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FeedPreviewResponseDto {

 List<FeedPreviewRowDto> get rows;@JsonKey(name: 'items_seen') int get itemsSeen;@JsonKey(name: 'works_detected') int get worksDetected;@JsonKey(name: 'needs_review') int get needsReview; String get summary;
/// Create a copy of FeedPreviewResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedPreviewResponseDtoCopyWith<FeedPreviewResponseDto> get copyWith => _$FeedPreviewResponseDtoCopyWithImpl<FeedPreviewResponseDto>(this as FeedPreviewResponseDto, _$identity);

  /// Serializes this FeedPreviewResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeedPreviewResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedPreviewResponseDto&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&(identical(other.itemsSeen, _this.itemsSeen) || other.itemsSeen == _this.itemsSeen)&&(identical(other.worksDetected, _this.worksDetected) || other.worksDetected == _this.worksDetected)&&(identical(other.needsReview, _this.needsReview) || other.needsReview == _this.needsReview)&&(identical(other.summary, _this.summary) || other.summary == _this.summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeedPreviewResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.rows),_this.itemsSeen,_this.worksDetected,_this.needsReview,_this.summary);
}

@override
String toString() {
  final _this = this as FeedPreviewResponseDto;
  return 'FeedPreviewResponseDto(rows: ${_this.rows}, itemsSeen: ${_this.itemsSeen}, worksDetected: ${_this.worksDetected}, needsReview: ${_this.needsReview}, summary: ${_this.summary})';
}


}

/// @nodoc
abstract mixin class $FeedPreviewResponseDtoCopyWith<$Res>  {
  factory $FeedPreviewResponseDtoCopyWith(FeedPreviewResponseDto value, $Res Function(FeedPreviewResponseDto) _then) = _$FeedPreviewResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<FeedPreviewRowDto> rows,@JsonKey(name: 'items_seen') int itemsSeen,@JsonKey(name: 'works_detected') int worksDetected,@JsonKey(name: 'needs_review') int needsReview, String summary
});




}
/// @nodoc
class _$FeedPreviewResponseDtoCopyWithImpl<$Res>
    implements $FeedPreviewResponseDtoCopyWith<$Res> {
  _$FeedPreviewResponseDtoCopyWithImpl(this._self, this._then);

  final FeedPreviewResponseDto _self;
  final $Res Function(FeedPreviewResponseDto) _then;

/// Create a copy of FeedPreviewResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = null,Object? itemsSeen = null,Object? worksDetected = null,Object? needsReview = null,Object? summary = null,}) {
  return _then(FeedPreviewResponseDto(
rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<FeedPreviewRowDto>,itemsSeen: null == itemsSeen ? _self.itemsSeen : itemsSeen // ignore: cast_nullable_to_non_nullable
as int,worksDetected: null == worksDetected ? _self.worksDetected : worksDetected // ignore: cast_nullable_to_non_nullable
as int,needsReview: null == needsReview ? _self.needsReview : needsReview // ignore: cast_nullable_to_non_nullable
as int,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedPreviewResponseDto].
extension FeedPreviewResponseDtoPatterns on FeedPreviewResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedPreviewResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedPreviewResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedPreviewResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _FeedPreviewResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedPreviewResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _FeedPreviewResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FeedPreviewRowDto> rows, @JsonKey(name: 'items_seen')  int itemsSeen, @JsonKey(name: 'works_detected')  int worksDetected, @JsonKey(name: 'needs_review')  int needsReview,  String summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedPreviewResponseDto() when $default != null:
return $default(_that.rows,_that.itemsSeen,_that.worksDetected,_that.needsReview,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FeedPreviewRowDto> rows, @JsonKey(name: 'items_seen')  int itemsSeen, @JsonKey(name: 'works_detected')  int worksDetected, @JsonKey(name: 'needs_review')  int needsReview,  String summary)  $default,) {final _that = this;
switch (_that) {
case _FeedPreviewResponseDto():
return $default(_that.rows,_that.itemsSeen,_that.worksDetected,_that.needsReview,_that.summary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FeedPreviewRowDto> rows, @JsonKey(name: 'items_seen')  int itemsSeen, @JsonKey(name: 'works_detected')  int worksDetected, @JsonKey(name: 'needs_review')  int needsReview,  String summary)?  $default,) {final _that = this;
switch (_that) {
case _FeedPreviewResponseDto() when $default != null:
return $default(_that.rows,_that.itemsSeen,_that.worksDetected,_that.needsReview,_that.summary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedPreviewResponseDto implements FeedPreviewResponseDto {
  const _FeedPreviewResponseDto({ List<FeedPreviewRowDto> rows = const [], @JsonKey(name: 'items_seen') this.itemsSeen = 0, @JsonKey(name: 'works_detected') this.worksDetected = 0, @JsonKey(name: 'needs_review') this.needsReview = 0, this.summary = ''}): _rows = rows;
  factory _FeedPreviewResponseDto.fromJson(Map<String, dynamic> json) => _$FeedPreviewResponseDtoFromJson(json);

 final  List<FeedPreviewRowDto> _rows;
@override@JsonKey() List<FeedPreviewRowDto> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

@override@JsonKey(name: 'items_seen') final  int itemsSeen;
@override@JsonKey(name: 'works_detected') final  int worksDetected;
@override@JsonKey(name: 'needs_review') final  int needsReview;
@override@JsonKey() final  String summary;

/// Create a copy of FeedPreviewResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedPreviewResponseDtoCopyWith<_FeedPreviewResponseDto> get copyWith => __$FeedPreviewResponseDtoCopyWithImpl<_FeedPreviewResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedPreviewResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedPreviewResponseDto&&const DeepCollectionEquality().equals(other.rows, _rows)&&(identical(other.itemsSeen, itemsSeen) || other.itemsSeen == itemsSeen)&&(identical(other.worksDetected, worksDetected) || other.worksDetected == worksDetected)&&(identical(other.needsReview, needsReview) || other.needsReview == needsReview)&&(identical(other.summary, summary) || other.summary == summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),itemsSeen,worksDetected,needsReview,summary);
}

@override
String toString() {
    return 'FeedPreviewResponseDto(rows: $rows, itemsSeen: $itemsSeen, worksDetected: $worksDetected, needsReview: $needsReview, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$FeedPreviewResponseDtoCopyWith<$Res> implements $FeedPreviewResponseDtoCopyWith<$Res> {
  factory _$FeedPreviewResponseDtoCopyWith(_FeedPreviewResponseDto value, $Res Function(_FeedPreviewResponseDto) _then) = __$FeedPreviewResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<FeedPreviewRowDto> rows,@JsonKey(name: 'items_seen') int itemsSeen,@JsonKey(name: 'works_detected') int worksDetected,@JsonKey(name: 'needs_review') int needsReview, String summary
});




}
/// @nodoc
class __$FeedPreviewResponseDtoCopyWithImpl<$Res>
    implements _$FeedPreviewResponseDtoCopyWith<$Res> {
  __$FeedPreviewResponseDtoCopyWithImpl(this._self, this._then);

  final _FeedPreviewResponseDto _self;
  final $Res Function(_FeedPreviewResponseDto) _then;

/// Create a copy of FeedPreviewResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = null,Object? itemsSeen = null,Object? worksDetected = null,Object? needsReview = null,Object? summary = null,}) {
  return _then(_FeedPreviewResponseDto(
rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<FeedPreviewRowDto>,itemsSeen: null == itemsSeen ? _self.itemsSeen : itemsSeen // ignore: cast_nullable_to_non_nullable
as int,worksDetected: null == worksDetected ? _self.worksDetected : worksDetected // ignore: cast_nullable_to_non_nullable
as int,needsReview: null == needsReview ? _self.needsReview : needsReview // ignore: cast_nullable_to_non_nullable
as int,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
