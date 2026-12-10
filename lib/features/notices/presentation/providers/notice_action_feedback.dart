import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/core/errors/failures.dart';

part 'notice_action_feedback.freezed.dart';

/// Transient presentation event emitted when an optimistic mutation fails and
/// rolls back, allowing the screen to display a localized snackbar with Retry.
@freezed
sealed class NoticeActionFeedback with _$NoticeActionFeedback {
  const factory NoticeActionFeedback.markSingleReadFailed({
    required int eventId,
    required String noticeId,
    required Failure failure,
  }) = MarkSingleReadFailedFeedback;

  const factory NoticeActionFeedback.markAllReadFailed({
    required int eventId,
    required Failure failure,
  }) = MarkAllReadFailedFeedback;
}
