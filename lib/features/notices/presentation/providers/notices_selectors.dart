import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_selectors.g.dart';

/// Reactive count of unread notices across the entire notice board.
@riverpod
int unreadNoticesCount(Ref ref) {
  return ref.watch(
    noticesControllerProvider.select(
      (state) => state.notices.where((notice) => !notice.isRead).length,
    ),
  );
}

/// Currently selected filter (`All` or `Unread`).
@riverpod
NoticeFilter activeNoticeFilter(Ref ref) {
  return ref.watch(
    noticesControllerProvider.select((state) => state.activeFilter),
  );
}

/// Whether the "Mark all read" action should be enabled.
@riverpod
bool canMarkAllRead(Ref ref) {
  final status = ref.watch(
    noticesControllerProvider.select((state) => state.status),
  );
  final isMarkingAll = ref.watch(
    noticesControllerProvider.select((state) => state.isMarkingAllRead),
  );
  final unreadCount = ref.watch(unreadNoticesCountProvider);

  return status == NoticesStatus.loaded && !isMarkingAll && unreadCount > 0;
}

/// Filtered list of notices for display.
///
/// When `NoticeFilter.unread` is active and the student taps an unread notice,
/// that currently expanded notice remains visible in place until collapsed,
/// replaced by another expanded notice, refreshed, or filter-switched so the
/// card does not vanish while the student is reading its body.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final notices = ref.watch(
    noticesControllerProvider.select((state) => state.notices),
  );
  final filter = ref.watch(activeNoticeFilterProvider);
  final expandedId = ref.watch(
    noticesControllerProvider.select((state) => state.expandedNoticeId),
  );

  if (filter == NoticeFilter.all) {
    return notices;
  }

  return notices
      .where((notice) => !notice.isRead || notice.id == expandedId)
      .toList(growable: false);
}
