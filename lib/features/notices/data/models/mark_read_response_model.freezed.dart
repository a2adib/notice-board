// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_read_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkReadResponseModel {

 String get id;@JsonKey(name: 'is_read') bool get isRead;
/// Create a copy of MarkReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkReadResponseModelCopyWith<MarkReadResponseModel> get copyWith => _$MarkReadResponseModelCopyWithImpl<MarkReadResponseModel>(this as MarkReadResponseModel, _$identity);

  /// Serializes this MarkReadResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkReadResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkReadResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkReadResponseModel;
  return Object.hash(runtimeType,_this.id,_this.isRead);
}

@override
String toString() {
  final _this = this as MarkReadResponseModel;
  return 'MarkReadResponseModel(id: ${_this.id}, isRead: ${_this.isRead})';
}


}

/// @nodoc
abstract mixin class $MarkReadResponseModelCopyWith<$Res>  {
  factory $MarkReadResponseModelCopyWith(MarkReadResponseModel value, $Res Function(MarkReadResponseModel) _then) = _$MarkReadResponseModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'is_read') bool isRead
});




}
/// @nodoc
class _$MarkReadResponseModelCopyWithImpl<$Res>
    implements $MarkReadResponseModelCopyWith<$Res> {
  _$MarkReadResponseModelCopyWithImpl(this._self, this._then);

  final MarkReadResponseModel _self;
  final $Res Function(MarkReadResponseModel) _then;

/// Create a copy of MarkReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(MarkReadResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkReadResponseModel].
extension MarkReadResponseModelPatterns on MarkReadResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkReadResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkReadResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkReadResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MarkReadResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkReadResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MarkReadResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'is_read')  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkReadResponseModel() when $default != null:
return $default(_that.id,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'is_read')  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _MarkReadResponseModel():
return $default(_that.id,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'is_read')  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _MarkReadResponseModel() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkReadResponseModel implements MarkReadResponseModel {
  const _MarkReadResponseModel({required this.id, @JsonKey(name: 'is_read') required this.isRead});
  factory _MarkReadResponseModel.fromJson(Map<String, dynamic> json) => _$MarkReadResponseModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'is_read') final  bool isRead;

/// Create a copy of MarkReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkReadResponseModelCopyWith<_MarkReadResponseModel> get copyWith => __$MarkReadResponseModelCopyWithImpl<_MarkReadResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkReadResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkReadResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isRead);
}

@override
String toString() {
    return 'MarkReadResponseModel(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$MarkReadResponseModelCopyWith<$Res> implements $MarkReadResponseModelCopyWith<$Res> {
  factory _$MarkReadResponseModelCopyWith(_MarkReadResponseModel value, $Res Function(_MarkReadResponseModel) _then) = __$MarkReadResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'is_read') bool isRead
});




}
/// @nodoc
class __$MarkReadResponseModelCopyWithImpl<$Res>
    implements _$MarkReadResponseModelCopyWith<$Res> {
  __$MarkReadResponseModelCopyWithImpl(this._self, this._then);

  final _MarkReadResponseModel _self;
  final $Res Function(_MarkReadResponseModel) _then;

/// Create a copy of MarkReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(_MarkReadResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
