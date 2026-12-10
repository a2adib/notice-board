import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';

abstract interface class NoticeRepository {
  Future<Result<NoticesFeed>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  });

  Future<Result<void>> markNoticeAsRead(String noticeId);

  Future<Result<int>> markAllNoticesAsRead();
}
