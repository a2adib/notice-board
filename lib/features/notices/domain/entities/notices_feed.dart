import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

part 'notices_feed.freezed.dart';

@freezed
abstract class NoticesFeed with _$NoticesFeed {
  const factory NoticesFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticesFeed;
}
