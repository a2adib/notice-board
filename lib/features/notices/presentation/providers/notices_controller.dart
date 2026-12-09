import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_action_feedback.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

/// Coordinates notice board loading, filtering, single-card expansion,
/// optimistic mark-as-read mutations, rollback on failure, and concurrency
/// safeguards without coupling widgets to business logic.
@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  Future<void>? _activeLoadFuture;
  bool _isDisposed = false;
  int _nextFeedbackEventId = 0;
  int _lastSucceededBulkEpoch = 0;

  Future<void> get initialLoadFuture =>
      _activeLoadFuture ?? Future<void>.value();

  @override
  NoticesState build() {
    _isDisposed = false;
    ref.onDispose(() {
      _isDisposed = true;
    });
    _activeLoadFuture = Future<void>.microtask(_executeSkeletonLoad);
    return const NoticesState();
  }

  /// Retries loading from the full-screen error state, displaying skeleton
  /// placeholders while the request is in flight.
  Future<void> retryLoad() {
    if (_activeLoadFuture != null) {
      return _activeLoadFuture!;
    }

    state = state.copyWith(
      status: NoticesStatus.initialLoading,
      loadFailure: null,
      isRefreshing: false,
    );

    return _activeLoadFuture = _executeSkeletonLoad();
  }

  /// Pull-to-refresh handler. Deduplicates concurrent load/refresh calls and
  /// preserves any in-flight optimistic read flags while reconciling server data.
  Future<void> refresh() {
    if (_activeLoadFuture != null) {
      return _activeLoadFuture!;
    }

    state = state.copyWith(isRefreshing: true, loadFailure: null);
    return _activeLoadFuture = _executeRefreshLoad();
  }

  /// Switches between `All` and `Unread` filters.
  /// If switching to `Unread` while an already-read notice is expanded,
  /// collapses it so previously read items do not linger in the unread view.
  void selectFilter(NoticeFilter filter) {
    if (state.activeFilter == filter) {
      return;
    }

    var nextExpandedId = state.expandedNoticeId;
    if (filter == NoticeFilter.unread && nextExpandedId != null) {
      final expandedNotice = _findNoticeById(nextExpandedId);
      if (expandedNotice == null || expandedNotice.isRead) {
        nextExpandedId = null;
      }
    }

    state = state.copyWith(
      activeFilter: filter,
      expandedNoticeId: nextExpandedId,
    );
  }

  /// Handles tapping a notice card:
  /// - Protects against rapid repeated taps while a save for [noticeId] is in flight.
  /// - Expands the tapped card and collapses any previously expanded card.
  /// - Tapping an already-expanded card collapses it.
  /// - If the notice was unread, optimistically marks it read and persists
  ///   asynchronously, rolling back cleanly with a Retry event on failure.
  Future<void> onNoticeTapped(String noticeId) async {
    if (state.status != NoticesStatus.loaded) {
      return;
    }

    // Ignore duplicate taps on a notice whose save request is already in flight.
    if (state.pendingReadIds.contains(noticeId)) {
      return;
    }

    final target = _findNoticeById(noticeId);
    if (target == null) {
      return;
    }

    final isCurrentlyExpanded = state.expandedNoticeId == noticeId;
    final nextExpandedId = isCurrentlyExpanded ? null : noticeId;

    // Already-read notices simply toggle expansion without triggering API calls.
    if (target.isRead) {
      state = state.copyWith(expandedNoticeId: nextExpandedId);
      return;
    }

    // If a bulk mark-all-read operation is currently running, expand only.
    if (state.isMarkingAllRead) {
      state = state.copyWith(expandedNoticeId: nextExpandedId);
      return;
    }

    await _optimisticallyMarkSingleRead(
      noticeId: noticeId,
      previousIsRead: target.isRead,
      nextExpandedId: nextExpandedId,
      updateExpansion: true,
    );
  }

  /// Retries marking a single notice as read from the rollback snackbar action.
  Future<void> retryMarkNoticeAsRead(String noticeId) async {
    if (state.status != NoticesStatus.loaded ||
        state.pendingReadIds.contains(noticeId) ||
        state.isMarkingAllRead) {
      return;
    }

    final target = _findNoticeById(noticeId);
    if (target == null || target.isRead) {
      return;
    }

    await _optimisticallyMarkSingleRead(
      noticeId: noticeId,
      previousIsRead: target.isRead,
      nextExpandedId: state.expandedNoticeId,
      updateExpansion: false,
    );
  }

  /// Optimistically marks every unread notice as read and sends the bulk save
  /// request, rolling back all affected notices if the save fails.
  Future<void> markAllAsRead() async {
    if (state.status != NoticesStatus.loaded || state.isMarkingAllRead) {
      return;
    }

    final previouslyUnreadIds = state.notices
        .where((notice) => !notice.isRead)
        .map((notice) => notice.id)
        .toSet();

    if (previouslyUnreadIds.isEmpty) {
      return;
    }

    final nextExpandedId = state.activeFilter == NoticeFilter.unread
        ? null
        : state.expandedNoticeId;

    state = state.copyWith(
      isMarkingAllRead: true,
      expandedNoticeId: nextExpandedId,
      feedback: null,
      notices: state.notices
          .map(
            (notice) => notice.isRead ? notice : notice.copyWith(isRead: true),
          )
          .toList(growable: false),
    );

    final result = await ref.read(markAllNoticesReadUseCaseProvider)();
    if (_isDisposed) {
      return;
    }

    switch (result) {
      case Success<int>():
        _lastSucceededBulkEpoch++;
        state = state.copyWith(isMarkingAllRead: false);
      case FailureResult<int>(:final failure):
        final rolledBackNotices = state.notices
            .map((notice) {
              if (previouslyUnreadIds.contains(notice.id) &&
                  !state.pendingReadIds.contains(notice.id)) {
                return notice.copyWith(isRead: false);
              }
              return notice;
            })
            .toList(growable: false);

        state = state.copyWith(
          isMarkingAllRead: false,
          notices: rolledBackNotices,
          feedback: NoticeActionFeedback.markAllReadFailed(
            eventId: ++_nextFeedbackEventId,
            failure: failure,
          ),
        );
    }
  }

  /// Clears a displayed transient feedback event by [eventId] so snackbars are
  /// not re-triggered on subsequent widget rebuilds.
  void clearFeedback(int eventId) {
    final current = state.feedback;
    if (current != null && current.eventId == eventId) {
      state = state.copyWith(feedback: null);
    }
  }

  Future<void> _optimisticallyMarkSingleRead({
    required String noticeId,
    required bool previousIsRead,
    required String? nextExpandedId,
    required bool updateExpansion,
  }) async {
    final startedAtBulkEpoch = _lastSucceededBulkEpoch;
    final updatedPending = <String>{...state.pendingReadIds, noticeId};

    state = state.copyWith(
      expandedNoticeId: updateExpansion
          ? nextExpandedId
          : state.expandedNoticeId,
      pendingReadIds: updatedPending,
      feedback: null,
      notices: _replaceNoticeReadFlag(noticeId: noticeId, isRead: true),
    );

    final result = await ref.read(markNoticeReadUseCaseProvider)(noticeId);
    if (_isDisposed) {
      return;
    }

    final remainingPending = <String>{...state.pendingReadIds}
      ..remove(noticeId);

    switch (result) {
      case Success<void>():
        state = state.copyWith(pendingReadIds: remainingPending);
      case FailureResult<void>(:final failure):
        // Do not roll back to unread if a subsequent mark-all-read succeeded.
        if (startedAtBulkEpoch < _lastSucceededBulkEpoch) {
          state = state.copyWith(pendingReadIds: remainingPending);
          return;
        }

        state = state.copyWith(
          pendingReadIds: remainingPending,
          notices: _replaceNoticeReadFlag(
            noticeId: noticeId,
            isRead: previousIsRead,
          ),
          feedback: NoticeActionFeedback.markSingleReadFailed(
            eventId: ++_nextFeedbackEventId,
            noticeId: noticeId,
            failure: failure,
          ),
        );
    }
  }

  Future<void> _executeSkeletonLoad() async {
    try {
      final result = await ref.read(getNoticesUseCaseProvider)();
      if (_isDisposed) {
        return;
      }
      _applyLoadResult(result);
    } finally {
      _activeLoadFuture = null;
    }
  }

  Future<void> _executeRefreshLoad() async {
    try {
      final result = await ref.read(getNoticesUseCaseProvider)();
      if (_isDisposed) {
        return;
      }
      _applyLoadResult(result);
    } finally {
      _activeLoadFuture = null;
    }
  }

  void _applyLoadResult(Result<NoticesFeed> result) {
    switch (result) {
      case Success<NoticesFeed>(:final data):
        final mergedNotices = data.notices
            .map((notice) {
              if (state.isMarkingAllRead ||
                  state.pendingReadIds.contains(notice.id)) {
                return notice.copyWith(isRead: true);
              }
              return notice;
            })
            .toList(growable: false);

        var nextExpandedId = state.expandedNoticeId;
        if (nextExpandedId != null) {
          Notice? matching;
          for (final notice in mergedNotices) {
            if (notice.id == nextExpandedId) {
              matching = notice;
              break;
            }
          }
          if (matching == null ||
              (state.activeFilter == NoticeFilter.unread && matching.isRead)) {
            nextExpandedId = null;
          }
        }

        state = state.copyWith(
          status: NoticesStatus.loaded,
          notices: mergedNotices,
          expandedNoticeId: nextExpandedId,
          isRefreshing: false,
          loadFailure: null,
        );
      case FailureResult<NoticesFeed>(:final failure):
        state = state.copyWith(
          status: NoticesStatus.failure,
          isRefreshing: false,
          loadFailure: failure,
        );
    }
  }

  Notice? _findNoticeById(String noticeId) {
    for (final notice in state.notices) {
      if (notice.id == noticeId) {
        return notice;
      }
    }
    return null;
  }

  List<Notice> _replaceNoticeReadFlag({
    required String noticeId,
    required bool isRead,
  }) {
    return state.notices
        .map(
          (notice) =>
              notice.id == noticeId ? notice.copyWith(isRead: isRead) : notice,
        )
        .toList(growable: false);
  }
}
