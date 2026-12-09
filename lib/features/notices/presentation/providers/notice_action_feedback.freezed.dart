// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_action_feedback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeActionFeedback {

 int get eventId; Failure get failure;
/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeActionFeedbackCopyWith<NoticeActionFeedback> get copyWith => _$NoticeActionFeedbackCopyWithImpl<NoticeActionFeedback>(this as NoticeActionFeedback, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeActionFeedback;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeActionFeedback&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as NoticeActionFeedback;
  return Object.hash(runtimeType,_this.eventId,_this.failure);
}

@override
String toString() {
  final _this = this as NoticeActionFeedback;
  return 'NoticeActionFeedback(eventId: ${_this.eventId}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $NoticeActionFeedbackCopyWith<$Res>  {
  factory $NoticeActionFeedbackCopyWith(NoticeActionFeedback value, $Res Function(NoticeActionFeedback) _then) = _$NoticeActionFeedbackCopyWithImpl;
@useResult
$Res call({
 int eventId, Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$NoticeActionFeedbackCopyWithImpl<$Res>
    implements $NoticeActionFeedbackCopyWith<$Res> {
  _$NoticeActionFeedbackCopyWithImpl(this._self, this._then);

  final NoticeActionFeedback _self;
  final $Res Function(NoticeActionFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? failure = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}
/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeActionFeedback].
extension NoticeActionFeedbackPatterns on NoticeActionFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkSingleReadFailedFeedback value)?  markSingleReadFailed,TResult Function( MarkAllReadFailedFeedback value)?  markAllReadFailed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkSingleReadFailedFeedback() when markSingleReadFailed != null:
return markSingleReadFailed(_that);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkSingleReadFailedFeedback value)  markSingleReadFailed,required TResult Function( MarkAllReadFailedFeedback value)  markAllReadFailed,}){
final _that = this;
switch (_that) {
case MarkSingleReadFailedFeedback():
return markSingleReadFailed(_that);case MarkAllReadFailedFeedback():
return markAllReadFailed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkSingleReadFailedFeedback value)?  markSingleReadFailed,TResult? Function( MarkAllReadFailedFeedback value)?  markAllReadFailed,}){
final _that = this;
switch (_that) {
case MarkSingleReadFailedFeedback() when markSingleReadFailed != null:
return markSingleReadFailed(_that);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int eventId,  String noticeId,  Failure failure)?  markSingleReadFailed,TResult Function( int eventId,  Failure failure)?  markAllReadFailed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkSingleReadFailedFeedback() when markSingleReadFailed != null:
return markSingleReadFailed(_that.eventId,_that.noticeId,_that.failure);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that.eventId,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int eventId,  String noticeId,  Failure failure)  markSingleReadFailed,required TResult Function( int eventId,  Failure failure)  markAllReadFailed,}) {final _that = this;
switch (_that) {
case MarkSingleReadFailedFeedback():
return markSingleReadFailed(_that.eventId,_that.noticeId,_that.failure);case MarkAllReadFailedFeedback():
return markAllReadFailed(_that.eventId,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int eventId,  String noticeId,  Failure failure)?  markSingleReadFailed,TResult? Function( int eventId,  Failure failure)?  markAllReadFailed,}) {final _that = this;
switch (_that) {
case MarkSingleReadFailedFeedback() when markSingleReadFailed != null:
return markSingleReadFailed(_that.eventId,_that.noticeId,_that.failure);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that.eventId,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class MarkSingleReadFailedFeedback implements NoticeActionFeedback {
  const MarkSingleReadFailedFeedback({required this.eventId, required this.noticeId, required this.failure});
  

@override final  int eventId;
 final  String noticeId;
@override final  Failure failure;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkSingleReadFailedFeedbackCopyWith<MarkSingleReadFailedFeedback> get copyWith => _$MarkSingleReadFailedFeedbackCopyWithImpl<MarkSingleReadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkSingleReadFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,noticeId,failure);
}

@override
String toString() {
    return 'NoticeActionFeedback.markSingleReadFailed(eventId: $eventId, noticeId: $noticeId, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MarkSingleReadFailedFeedbackCopyWith<$Res> implements $NoticeActionFeedbackCopyWith<$Res> {
  factory $MarkSingleReadFailedFeedbackCopyWith(MarkSingleReadFailedFeedback value, $Res Function(MarkSingleReadFailedFeedback) _then) = _$MarkSingleReadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId, Failure failure
});


@override $FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MarkSingleReadFailedFeedbackCopyWithImpl<$Res>
    implements $MarkSingleReadFailedFeedbackCopyWith<$Res> {
  _$MarkSingleReadFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkSingleReadFailedFeedback _self;
  final $Res Function(MarkSingleReadFailedFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,Object? failure = null,}) {
  return _then(MarkSingleReadFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class MarkAllReadFailedFeedback implements NoticeActionFeedback {
  const MarkAllReadFailedFeedback({required this.eventId, required this.failure});
  

@override final  int eventId;
@override final  Failure failure;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllReadFailedFeedbackCopyWith<MarkAllReadFailedFeedback> get copyWith => _$MarkAllReadFailedFeedbackCopyWithImpl<MarkAllReadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllReadFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,failure);
}

@override
String toString() {
    return 'NoticeActionFeedback.markAllReadFailed(eventId: $eventId, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MarkAllReadFailedFeedbackCopyWith<$Res> implements $NoticeActionFeedbackCopyWith<$Res> {
  factory $MarkAllReadFailedFeedbackCopyWith(MarkAllReadFailedFeedback value, $Res Function(MarkAllReadFailedFeedback) _then) = _$MarkAllReadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, Failure failure
});


@override $FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MarkAllReadFailedFeedbackCopyWithImpl<$Res>
    implements $MarkAllReadFailedFeedbackCopyWith<$Res> {
  _$MarkAllReadFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkAllReadFailedFeedback _self;
  final $Res Function(MarkAllReadFailedFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? failure = null,}) {
  return _then(MarkAllReadFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
