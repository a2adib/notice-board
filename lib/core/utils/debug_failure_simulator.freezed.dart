// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_failure_simulator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugFailureConfig {

 bool get failNextLoad; bool get failNextIndividualSave; bool get failNextMarkAllSave;
/// Create a copy of DebugFailureConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugFailureConfigCopyWith<DebugFailureConfig> get copyWith => _$DebugFailureConfigCopyWithImpl<DebugFailureConfig>(this as DebugFailureConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DebugFailureConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugFailureConfig&&(identical(other.failNextLoad, _this.failNextLoad) || other.failNextLoad == _this.failNextLoad)&&(identical(other.failNextIndividualSave, _this.failNextIndividualSave) || other.failNextIndividualSave == _this.failNextIndividualSave)&&(identical(other.failNextMarkAllSave, _this.failNextMarkAllSave) || other.failNextMarkAllSave == _this.failNextMarkAllSave));
}


@override
int get hashCode {
  final _this = this as DebugFailureConfig;
  return Object.hash(runtimeType,_this.failNextLoad,_this.failNextIndividualSave,_this.failNextMarkAllSave);
}

@override
String toString() {
  final _this = this as DebugFailureConfig;
  return 'DebugFailureConfig(failNextLoad: ${_this.failNextLoad}, failNextIndividualSave: ${_this.failNextIndividualSave}, failNextMarkAllSave: ${_this.failNextMarkAllSave})';
}


}

/// @nodoc
abstract mixin class $DebugFailureConfigCopyWith<$Res>  {
  factory $DebugFailureConfigCopyWith(DebugFailureConfig value, $Res Function(DebugFailureConfig) _then) = _$DebugFailureConfigCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextIndividualSave, bool failNextMarkAllSave
});




}
/// @nodoc
class _$DebugFailureConfigCopyWithImpl<$Res>
    implements $DebugFailureConfigCopyWith<$Res> {
  _$DebugFailureConfigCopyWithImpl(this._self, this._then);

  final DebugFailureConfig _self;
  final $Res Function(DebugFailureConfig) _then;

/// Create a copy of DebugFailureConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextIndividualSave = null,Object? failNextMarkAllSave = null,}) {
  return _then(DebugFailureConfig(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextIndividualSave: null == failNextIndividualSave ? _self.failNextIndividualSave : failNextIndividualSave // ignore: cast_nullable_to_non_nullable
as bool,failNextMarkAllSave: null == failNextMarkAllSave ? _self.failNextMarkAllSave : failNextMarkAllSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugFailureConfig].
extension DebugFailureConfigPatterns on DebugFailureConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugFailureConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugFailureConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugFailureConfig value)  $default,){
final _that = this;
switch (_that) {
case _DebugFailureConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugFailureConfig value)?  $default,){
final _that = this;
switch (_that) {
case _DebugFailureConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextIndividualSave,  bool failNextMarkAllSave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugFailureConfig() when $default != null:
return $default(_that.failNextLoad,_that.failNextIndividualSave,_that.failNextMarkAllSave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextIndividualSave,  bool failNextMarkAllSave)  $default,) {final _that = this;
switch (_that) {
case _DebugFailureConfig():
return $default(_that.failNextLoad,_that.failNextIndividualSave,_that.failNextMarkAllSave);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextIndividualSave,  bool failNextMarkAllSave)?  $default,) {final _that = this;
switch (_that) {
case _DebugFailureConfig() when $default != null:
return $default(_that.failNextLoad,_that.failNextIndividualSave,_that.failNextMarkAllSave);case _:
  return null;

}
}

}

/// @nodoc


class _DebugFailureConfig implements DebugFailureConfig {
  const _DebugFailureConfig({this.failNextLoad = false, this.failNextIndividualSave = false, this.failNextMarkAllSave = false});
  

@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextIndividualSave;
@override@JsonKey() final  bool failNextMarkAllSave;

/// Create a copy of DebugFailureConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugFailureConfigCopyWith<_DebugFailureConfig> get copyWith => __$DebugFailureConfigCopyWithImpl<_DebugFailureConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugFailureConfig&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextIndividualSave, failNextIndividualSave) || other.failNextIndividualSave == failNextIndividualSave)&&(identical(other.failNextMarkAllSave, failNextMarkAllSave) || other.failNextMarkAllSave == failNextMarkAllSave));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoad,failNextIndividualSave,failNextMarkAllSave);
}

@override
String toString() {
    return 'DebugFailureConfig(failNextLoad: $failNextLoad, failNextIndividualSave: $failNextIndividualSave, failNextMarkAllSave: $failNextMarkAllSave)';
}


}

/// @nodoc
abstract mixin class _$DebugFailureConfigCopyWith<$Res> implements $DebugFailureConfigCopyWith<$Res> {
  factory _$DebugFailureConfigCopyWith(_DebugFailureConfig value, $Res Function(_DebugFailureConfig) _then) = __$DebugFailureConfigCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextIndividualSave, bool failNextMarkAllSave
});




}
/// @nodoc
class __$DebugFailureConfigCopyWithImpl<$Res>
    implements _$DebugFailureConfigCopyWith<$Res> {
  __$DebugFailureConfigCopyWithImpl(this._self, this._then);

  final _DebugFailureConfig _self;
  final $Res Function(_DebugFailureConfig) _then;

/// Create a copy of DebugFailureConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextIndividualSave = null,Object? failNextMarkAllSave = null,}) {
  return _then(_DebugFailureConfig(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextIndividualSave: null == failNextIndividualSave ? _self.failNextIndividualSave : failNextIndividualSave // ignore: cast_nullable_to_non_nullable
as bool,failNextMarkAllSave: null == failNextMarkAllSave ? _self.failNextMarkAllSave : failNextMarkAllSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
