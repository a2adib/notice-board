// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesState {

 NoticesStatus get status; List<Notice> get notices; NoticeFilter get activeFilter; String? get expandedNoticeId; Set<String> get pendingReadIds; bool get isMarkingAllRead; bool get isRefreshing; Failure? get loadFailure; NoticeActionFeedback? get feedback;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.activeFilter, _this.activeFilter) || other.activeFilter == _this.activeFilter)&&(identical(other.expandedNoticeId, _this.expandedNoticeId) || other.expandedNoticeId == _this.expandedNoticeId)&&const DeepCollectionEquality().equals(other.pendingReadIds, _this.pendingReadIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.loadFailure, _this.loadFailure) || other.loadFailure == _this.loadFailure)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}


@override
int get hashCode {
  final _this = this as NoticesState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.notices),_this.activeFilter,_this.expandedNoticeId,const DeepCollectionEquality().hash(_this.pendingReadIds),_this.isMarkingAllRead,_this.isRefreshing,_this.loadFailure,_this.feedback);
}

@override
String toString() {
  final _this = this as NoticesState;
  return 'NoticesState(status: ${_this.status}, notices: ${_this.notices}, activeFilter: ${_this.activeFilter}, expandedNoticeId: ${_this.expandedNoticeId}, pendingReadIds: ${_this.pendingReadIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, isRefreshing: ${_this.isRefreshing}, loadFailure: ${_this.loadFailure}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 NoticesStatus status, List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> pendingReadIds, bool isMarkingAllRead, bool isRefreshing, Failure? loadFailure, NoticeActionFeedback? feedback
});


$FailureCopyWith<$Res>? get loadFailure;$NoticeActionFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? pendingReadIds = null,Object? isMarkingAllRead = null,Object? isRefreshing = null,Object? loadFailure = freezed,Object? feedback = freezed,}) {
  return _then(NoticesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoticesStatus,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingReadIds: null == pendingReadIds ? _self.pendingReadIds : pendingReadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeActionFeedback?,
  ));
}
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeActionFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeActionFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoticesStatus status,  List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> pendingReadIds,  bool isMarkingAllRead,  bool isRefreshing,  Failure? loadFailure,  NoticeActionFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.status,_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.pendingReadIds,_that.isMarkingAllRead,_that.isRefreshing,_that.loadFailure,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoticesStatus status,  List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> pendingReadIds,  bool isMarkingAllRead,  bool isRefreshing,  Failure? loadFailure,  NoticeActionFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.status,_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.pendingReadIds,_that.isMarkingAllRead,_that.isRefreshing,_that.loadFailure,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoticesStatus status,  List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> pendingReadIds,  bool isMarkingAllRead,  bool isRefreshing,  Failure? loadFailure,  NoticeActionFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.status,_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.pendingReadIds,_that.isMarkingAllRead,_that.isRefreshing,_that.loadFailure,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState implements NoticesState {
  const _NoticesState({this.status = NoticesStatus.initialLoading,  List<Notice> notices = const <Notice>[], this.activeFilter = NoticeFilter.all, this.expandedNoticeId,  Set<String> pendingReadIds = const <String>{}, this.isMarkingAllRead = false, this.isRefreshing = false, this.loadFailure, this.feedback}): _notices = notices,_pendingReadIds = pendingReadIds;
  

@override@JsonKey() final  NoticesStatus status;
 final  List<Notice> _notices;
@override@JsonKey() List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter activeFilter;
@override final  String? expandedNoticeId;
 final  Set<String> _pendingReadIds;
@override@JsonKey() Set<String> get pendingReadIds {
  if (_pendingReadIds is EqualUnmodifiableSetView) return _pendingReadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingReadIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override@JsonKey() final  bool isRefreshing;
@override final  Failure? loadFailure;
@override final  NoticeActionFeedback? feedback;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.pendingReadIds, _pendingReadIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_notices),activeFilter,expandedNoticeId,const DeepCollectionEquality().hash(_pendingReadIds),isMarkingAllRead,isRefreshing,loadFailure,feedback);
}

@override
String toString() {
    return 'NoticesState(status: $status, notices: $notices, activeFilter: $activeFilter, expandedNoticeId: $expandedNoticeId, pendingReadIds: $pendingReadIds, isMarkingAllRead: $isMarkingAllRead, isRefreshing: $isRefreshing, loadFailure: $loadFailure, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 NoticesStatus status, List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> pendingReadIds, bool isMarkingAllRead, bool isRefreshing, Failure? loadFailure, NoticeActionFeedback? feedback
});


@override $FailureCopyWith<$Res>? get loadFailure;@override $NoticeActionFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? pendingReadIds = null,Object? isMarkingAllRead = null,Object? isRefreshing = null,Object? loadFailure = freezed,Object? feedback = freezed,}) {
  return _then(_NoticesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoticesStatus,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingReadIds: null == pendingReadIds ? _self._pendingReadIds : pendingReadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeActionFeedback?,
  ));
}

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeActionFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeActionFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
