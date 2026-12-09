import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/core/errors/failures.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_action_feedback.dart';

part 'notices_state.freezed.dart';

enum NoticesStatus { initialLoading, loaded, failure }

@freezed
abstract class NoticesState with _$NoticesState {
  const factory NoticesState({
    @Default(NoticesStatus.initialLoading) NoticesStatus status,
    @Default(<Notice>[]) List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> pendingReadIds,
    @Default(false) bool isMarkingAllRead,
    @Default(false) bool isRefreshing,
    Failure? loadFailure,
    NoticeActionFeedback? feedback,
  }) = _NoticesState;
}
