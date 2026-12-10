// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_all_read_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkAllReadResponseModel {

 int get updated;
/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllReadResponseModelCopyWith<MarkAllReadResponseModel> get copyWith => _$MarkAllReadResponseModelCopyWithImpl<MarkAllReadResponseModel>(this as MarkAllReadResponseModel, _$identity);

  /// Serializes this MarkAllReadResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkAllReadResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllReadResponseModel&&(identical(other.updated, _this.updated) || other.updated == _this.updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkAllReadResponseModel;
  return Object.hash(runtimeType,_this.updated);
}

@override
String toString() {
  final _this = this as MarkAllReadResponseModel;
  return 'MarkAllReadResponseModel(updated: ${_this.updated})';
}


}

/// @nodoc
abstract mixin class $MarkAllReadResponseModelCopyWith<$Res>  {
  factory $MarkAllReadResponseModelCopyWith(MarkAllReadResponseModel value, $Res Function(MarkAllReadResponseModel) _then) = _$MarkAllReadResponseModelCopyWithImpl;
@useResult
$Res call({
 int updated
});




}
/// @nodoc
class _$MarkAllReadResponseModelCopyWithImpl<$Res>
    implements $MarkAllReadResponseModelCopyWith<$Res> {
  _$MarkAllReadResponseModelCopyWithImpl(this._self, this._then);

  final MarkAllReadResponseModel _self;
  final $Res Function(MarkAllReadResponseModel) _then;

/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updated = null,}) {
  return _then(MarkAllReadResponseModel(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkAllReadResponseModel].
extension MarkAllReadResponseModelPatterns on MarkAllReadResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkAllReadResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkAllReadResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MarkAllReadResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkAllReadResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int updated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
return $default(_that.updated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int updated)  $default,) {final _that = this;
switch (_that) {
case _MarkAllReadResponseModel():
return $default(_that.updated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int updated)?  $default,) {final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
return $default(_that.updated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkAllReadResponseModel implements MarkAllReadResponseModel {
  const _MarkAllReadResponseModel({required this.updated});
  factory _MarkAllReadResponseModel.fromJson(Map<String, dynamic> json) => _$MarkAllReadResponseModelFromJson(json);

@override final  int updated;

/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkAllReadResponseModelCopyWith<_MarkAllReadResponseModel> get copyWith => __$MarkAllReadResponseModelCopyWithImpl<_MarkAllReadResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkAllReadResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllReadResponseModel&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,updated);
}

@override
String toString() {
    return 'MarkAllReadResponseModel(updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$MarkAllReadResponseModelCopyWith<$Res> implements $MarkAllReadResponseModelCopyWith<$Res> {
  factory _$MarkAllReadResponseModelCopyWith(_MarkAllReadResponseModel value, $Res Function(_MarkAllReadResponseModel) _then) = __$MarkAllReadResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int updated
});




}
/// @nodoc
class __$MarkAllReadResponseModelCopyWithImpl<$Res>
    implements _$MarkAllReadResponseModelCopyWith<$Res> {
  __$MarkAllReadResponseModelCopyWithImpl(this._self, this._then);

  final _MarkAllReadResponseModel _self;
  final $Res Function(_MarkAllReadResponseModel) _then;

/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updated = null,}) {
  return _then(_MarkAllReadResponseModel(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
